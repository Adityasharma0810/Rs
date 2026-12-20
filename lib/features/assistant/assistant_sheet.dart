import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../app/navigator_keys.dart';
import '../../core/constants/app_colors.dart';
import '../../l10n/l10n.dart';
import '../../widgets/trip_handoff.dart';
import '../../models/user_model.dart';
import '../../providers/auth_provider.dart';
import 'assistant_actions.dart';
import 'assistant_controller.dart';
import 'assistant_models.dart';
import 'assistant_voice.dart';

/// Opens the assistant as a draggable bottom sheet above the current screen.
Future<void> showAssistantSheet(GoRouter router) async {
  final BuildContext? context = rootNavigatorKey.currentContext;
  if (context == null) return;
  await showModalBottomSheet<void>(
    context: context,
    isScrollControlled: true,
    useSafeArea: true,
    backgroundColor: Colors.transparent,
    barrierColor: Colors.black26,
    builder: (BuildContext sheetContext) => AssistantSheet(router: router),
  );
}

class AssistantSheet extends ConsumerStatefulWidget {
  const AssistantSheet({required this.router, this.voice, super.key});

  final GoRouter router;
  final AssistantVoice? voice;

  @override
  ConsumerState<AssistantSheet> createState() => _AssistantSheetState();
}

class _AssistantSheetState extends ConsumerState<AssistantSheet> {
  final TextEditingController _input = TextEditingController();
  late final AssistantVoice _voice = widget.voice ?? AssistantVoice();
  ScrollController? _list;
  bool _listening = false;
  bool _micReady = false;
  String? _voiceHint;
  bool _canRetry = false;

  @override
  void initState() {
    super.initState();
    // Open the session and show the greeting once; never auto-speaks.
    Future<void>.microtask(() => ref.read(assistantControllerProvider.notifier).start());
  }

  @override
  void dispose() {
    _micTimer?.cancel();
    _input.dispose();
    unawaited(_voice.dispose());
    super.dispose();
  }

  UserRole get _role =>
      ref.read(authControllerProvider).valueOrNull?.role ?? UserRole.requester;

  void _scrollToEnd() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      final ScrollController? c = _list;
      if (c != null && c.hasClients) {
        c.animateTo(
          c.position.maxScrollExtent,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
        );
      }
    });
  }

  Future<void> _submit(String text) async {
    final String message = text.trim();
    if (message.isEmpty) return;
    if (_listening) {
      _endAttempt();
      unawaited(_voice.cancel());
    }
    _input.clear();
    setState(() {
      _voiceHint = null;
      _canRetry = false;
    });
    _scrollToEnd();
    final AssistantController controller = ref.read(assistantControllerProvider.notifier);
    final AssistantState current = ref.read(assistantControllerProvider);
    if (current.writesEnabled && !current.busy &&
        AssistantLanguage.byCode(current.language).isConfirmation(message)) {
      final ChatMessage? latest = current.messages.reversed.where((item) => item.isReply).firstOrNull;
      if (latest != null && latest.pending != null && latest.pendingStatus == PendingStatus.waiting &&
          (latest.pending!.expiresAt?.isAfter(DateTime.now()) ?? true)) {
        await _confirm(latest);
        return;
      }
    }
    final AssistantReply? reply = await controller.send(
      message,
      screen: AssistantActionRunner.currentPath(widget.router),
    );
    if (!mounted) return;
    if (reply != null) {
      AssistantActionRunner.apply(ref: ref, router: widget.router, role: _role, reply: reply);
      final AssistantState state = ref.read(assistantControllerProvider);
      if (state.speakReplies && reply.reply.isNotEmpty) {
        unawaited(_voice.speak(reply.reply, _ttsLocale(reply.language, state.language)));
      }
    }
    _scrollToEnd();
  }

  String _ttsLocale(String? replyLanguage, String selected) {
    if (replyLanguage != null && replyLanguage.isNotEmpty) {
      if (replyLanguage.contains('-')) return replyLanguage;
      final String prefix = replyLanguage.split('-').first.toLowerCase();
      for (final AssistantLanguage l in AssistantLanguage.all) {
        if (l.code.startsWith('$prefix-')) return l.code;
      }
    }
    return selected;
  }

  int _attempt = 0;
  Timer? _micTimer;
  VoidCallback? _stopCapture;

  void _endAttempt([String? hint, bool canRetry = false]) {
    ++_attempt;
    _stopCapture = null;
    _micTimer?.cancel();
    setState(() {
      _listening = false;
      _micReady = false;
      _voiceHint = hint;
      _canRetry = canRetry;
    });
  }

  Future<void> _toggleMic() async {
    if (_listening) {
      final stop = _stopCapture;
      if (stop != null) {
        stop();
        return;
      }
      _endAttempt();
      await _voice.cancel();
      return;
    }
    setState(() {
      _listening = true;
      _voiceHint = null;
      _canRetry = false;
    });
    await _listen(retry: true);
  }

  Future<void> _listen({required bool retry}) async {
    final attempt = ++_attempt;
    bool active() => mounted && attempt == _attempt;
    final l = context.l10n;
    final language = AssistantLanguage.byCode(ref.read(assistantControllerProvider).language);
    final draft = _input.text.trim();
    String words = '';

    void finish({bool reliableFinal = false}) {
      if (!active()) return;
      if (words.isEmpty) {
        _endAttempt(l.micUnavailable, true);
        unawaited(_voice.cancel());
        return;
      }
      // A draft can contain unsent private text. An uncertain "confirm"
      // can approve a pending write. Keep both available for manual review.
      final selected = AssistantLanguage.byCode(ref.read(assistantControllerProvider).language);
      if (draft.isNotEmpty || (!reliableFinal && selected.isConfirmation(words))) {
        _endAttempt('Please check the text, then tap send.');
        return;
      }
      _endAttempt();
      unawaited(_submit(words));
    }

    // Android can stop before returning the corrected final phrase, or
    // return only partial results. Give the final one chance to replace them.
    void awaitFinal({bool stop = false}) {
      if (!active() || _stopCapture == null) return;
      _stopCapture = null;
      _micTimer?.cancel();
      _micTimer = Timer(const Duration(milliseconds: 1500), () => finish());
      if (stop) unawaited(_voice.stopListening());
    }

    void failed(String error) {
      if (!active()) return;
      if (words.isNotEmpty && (error == 'error_no_match' || error == 'error_speech_timeout')) {
        awaitFinal();
        return;
      }
      _micTimer?.cancel();
      final busy = const {'error_recognizer_busy', 'error_audio', 'error_audio_error', 'error_busy'}.contains(error);
      if (retry && busy && words.isEmpty) {
        _stopCapture = null;
        setState(() => _micReady = false);
        final waiting = ++_attempt;
        unawaited(_voice.cancel());
        _micTimer = Timer(const Duration(milliseconds: 850), () {
          if (mounted && waiting == _attempt) unawaited(_listen(retry: false));
        });
        return;
      }
      final hint = switch (error) {
        'error_permission' || 'permission' => l.micPermission,
        'error_network' || 'error_network_timeout' || 'error_server' ||
        'error_server_disconnected' || 'error_language_unavailable' ||
        'error_language_not_supported' => l.speechUnavailable,
        _ => l.micUnavailable,
      };
      _endAttempt(hint, true);
      unawaited(_voice.cancel());
    }

    final ready = await _voice.init(
      onError: failed,
      onStatus: (status) {
        if (!active()) return;
        if (status == 'listening' && _stopCapture != null) {
          setState(() => _micReady = true);
        }
        if (status == 'done' || status == 'notListening') awaitFinal();
      },
    );
    if (!active()) return;
    if (!ready) return failed('permission');
    final locale = await _voice.recognitionLocale(language.speechLocale);
    if (!active()) return;
    if (locale == null) {
      _endAttempt(l.speechUnavailable, true);
      return;
    }
    _micTimer = Timer(const Duration(seconds: 32), () => failed('timeout'));
    try {
      _stopCapture = () => awaitFinal(stop: true);
      await _voice.listen(
        speechLocale: locale,
        onResult: (text, isFinal, confidence) {
          if (!active()) return;
          final next = text.trim();
          if (next.isEmpty) {
            if (isFinal) awaitFinal();
            return;
          }
          if (!isFinal && next == words) return;
          words = next;
          final transcript = draft.isEmpty ? words : '$draft $words';
          _input.value = TextEditingValue(text: transcript, selection: TextSelection.collapsed(offset: transcript.length));
          if (isFinal) {
            finish(reliableFinal: confidence >= 0.6);
          } else if (_stopCapture != null) {
            // Some recognizers stop updating the phrase without reporting
            // end-of-speech. Ask for a final only after the words settle.
            _micTimer?.cancel();
            _micTimer = Timer(const Duration(milliseconds: 2500), _stopCapture!);
          }
        },
      );
    } on Object {
      failed('error_audio');
    }
  }

  Future<void> _confirm(ChatMessage message) async {
    final pending = message.pending;
    if (pending?.kind == 'trip_progress') {
      // TripTask summaries are generated by the API, not by the LLM.
      final match = RegExp(r'^(Start|Complete) trip \S+ for ').firstMatch(pending!.summary);
      if (match == null) {
        setState(() => _voiceHint = 'Open the trip details to verify the OTP.');
        return;
      }
      if (!await confirmDemoCode(context, delivery: match[1] == 'Complete') || !mounted) return;
    }
    final ConfirmResult? result =
        await ref.read(assistantControllerProvider.notifier).confirm(message.id);
    if (!mounted || result == null) return;
    AssistantActionRunner.afterConfirm(
      ref: ref,
      router: widget.router,
      role: _role,
      result: result,
    );
    final String? route = result.navigate;
    if (result.ok && route != null) _openCreated(route);
  }

  void _openCreated(String route) {
    if (!AssistantActionRunner.routeAllowed(_role, route)) return;
    Navigator.of(context).pop(); // close the sheet, then go to the record
    if (AssistantActionRunner.currentPath(widget.router) != route) widget.router.push(route);
  }

  @override
  Widget build(BuildContext context) {
    final AssistantState state = ref.watch(assistantControllerProvider);
    ref.listen<AssistantState>(assistantControllerProvider, (AssistantState? a, AssistantState b) {
      if (a == null || a.messages.length != b.messages.length || a.busy != b.busy) _scrollToEnd();
    });
    final double keyboard = MediaQuery.of(context).viewInsets.bottom;
    final TextTheme text = Theme.of(context).textTheme;
    final AssistantLanguage language = AssistantLanguage.byCode(state.language);

    return Padding(
      padding: EdgeInsets.only(bottom: keyboard),
      child: DraggableScrollableSheet(
        initialChildSize: 0.78,
        minChildSize: 0.4,
        maxChildSize: 0.96,
        expand: false,
        builder: (BuildContext context, ScrollController scroll) {
          _list = scroll;
          return Material(
            color: AppColors.surface,
            elevation: 8,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(22)),
            clipBehavior: Clip.antiAlias,
            child: Column(
              children: <Widget>[
                _Header(
                  language: language,
                  speak: state.speakReplies,
                  onLanguage: (String code) =>
                      ref.read(assistantControllerProvider.notifier).setLanguage(code),
                  onSpeak: (bool v) =>
                      ref.read(assistantControllerProvider.notifier).setSpeakReplies(v),
                  onClose: () => Navigator.of(context).pop(),
                ),
                Expanded(
                  child: ListView(
                    controller: scroll,
                    padding: const EdgeInsets.fromLTRB(14, 8, 14, 8),
                    children: <Widget>[
                      for (final ChatMessage m in state.messages)
                        _Bubble(
                          message: m,
                          writesEnabled: state.writesEnabled,
                          confirmWord: language.confirmWord,
                          onConfirm: () => _confirm(m),
                          onCancel: () =>
                              ref.read(assistantControllerProvider.notifier).cancel(m.id),
                          onOpen: _openCreated,
                        ),
                      if (state.busy) const _Typing(),
                      if (state.messages.length <= 1 && state.suggestions.isNotEmpty && !state.busy)
                        Padding(
                          padding: const EdgeInsets.only(top: 8),
                          child: Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: <Widget>[
                              for (final String s in state.suggestions)
                                _Chip(label: s, onTap: () => _submit(s)),
                            ],
                          ),
                        ),
                    ],
                  ),
                ),
                if (_voiceHint != null)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 4),
                    child: Row(children: [
                      Expanded(child: Text(_voiceHint!, style: text.bodySmall?.copyWith(color: AppColors.warning))),
                      if (_canRetry)
                        TextButton(onPressed: state.busy ? null : _toggleMic, child: Text(context.l10n.retry)),
                    ]),
                  ),
                _InputBar(
                  controller: _input,
                  listening: _listening,
                  micReady: _micReady,
                  busy: state.busy,
                  onMic: _toggleMic,
                  onSend: () => _submit(_input.text),
                ),
                Padding(
                  padding: const EdgeInsets.only(bottom: 6),
                  child: Text(
                    'AI can make mistakes. Prices are estimates.',
                    style: text.labelSmall?.copyWith(color: AppColors.textMuted, fontSize: 10),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({
    required this.language,
    required this.speak,
    required this.onLanguage,
    required this.onSpeak,
    required this.onClose,
  });

  final AssistantLanguage language;
  final bool speak;
  final ValueChanged<String> onLanguage;
  final ValueChanged<bool> onSpeak;
  final VoidCallback onClose;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 10, 6, 8),
      decoration: const BoxDecoration(
        color: AppColors.primaryLight,
        border: Border(bottom: BorderSide(color: AppColors.border)),
      ),
      child: Row(
        children: <Widget>[
          const Icon(Icons.support_agent_rounded, color: AppColors.primary),
          const SizedBox(width: 8),
          Expanded(child: Text('Saathi · साथी', style: text.titleSmall)),
          PopupMenuButton<String>(
            tooltip: 'Language',
            initialValue: language.code,
            onSelected: onLanguage,
            itemBuilder: (BuildContext context) => <PopupMenuEntry<String>>[
              for (final AssistantLanguage l in AssistantLanguage.all)
                PopupMenuItem<String>(value: l.code, child: Text(l.label)),
            ],
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 6),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: <Widget>[
                  const Icon(Icons.translate_rounded, size: 18, color: AppColors.primary),
                  const SizedBox(width: 4),
                  Text(language.label, style: text.labelMedium),
                ],
              ),
            ),
          ),
          IconButton(
            tooltip: speak ? 'Voice replies on' : 'Voice replies off',
            onPressed: () => onSpeak(!speak),
            icon: Icon(
              speak ? Icons.volume_up_rounded : Icons.volume_off_rounded,
              color: speak ? AppColors.primary : AppColors.textMuted,
            ),
          ),
          IconButton(
            tooltip: 'Close',
            onPressed: onClose,
            icon: const Icon(Icons.close_rounded),
          ),
        ],
      ),
    );
  }
}

class _Bubble extends StatelessWidget {
  const _Bubble({
    required this.message,
    required this.writesEnabled,
    required this.confirmWord,
    required this.onConfirm,
    required this.onCancel,
    required this.onOpen,
  });

  final ChatMessage message;
  final bool writesEnabled;
  final String confirmWord;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    final bool mine = message.role == ChatRole.user;
    final Color bg = mine
        ? AppColors.primary
        : (message.isError ? AppColors.errorLight : AppColors.softGrey);
    final Color fg = mine ? Colors.white : AppColors.textPrimary;
    return Align(
      alignment: mine ? Alignment.centerRight : Alignment.centerLeft,
      child: Container(
        margin: const EdgeInsets.symmetric(vertical: 4),
        constraints: BoxConstraints(maxWidth: MediaQuery.of(context).size.width * 0.82),
        padding: const EdgeInsets.symmetric(horizontal: 13, vertical: 10),
        decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(16)),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            SelectableText(message.text, style: text.bodyMedium?.copyWith(color: fg, height: 1.35)),
            if (message.formFilled > 0)
              Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  '${message.formFilled} fields filled in the form. Please check them.',
                  style: text.labelSmall?.copyWith(color: AppColors.primaryDark),
                ),
              ),
            if (message.pending != null)
              _PendingCard(
                message: message,
                writesEnabled: writesEnabled,
                confirmWord: confirmWord,
                onConfirm: onConfirm,
                onCancel: onCancel,
                onOpen: onOpen,
              ),
          ],
        ),
      ),
    );
  }
}

class _PendingCard extends StatelessWidget {
  const _PendingCard({
    required this.message,
    required this.writesEnabled,
    required this.confirmWord,
    required this.onConfirm,
    required this.onCancel,
    required this.onOpen,
  });

  final ChatMessage message;
  final bool writesEnabled;
  final String confirmWord;
  final VoidCallback onConfirm;
  final VoidCallback onCancel;
  final ValueChanged<String> onOpen;

  @override
  Widget build(BuildContext context) {
    final TextTheme text = Theme.of(context).textTheme;
    final PendingAction pending = message.pending!;
    final PendingStatus status = message.pendingStatus;
    final bool waiting = status == PendingStatus.waiting;
    return Container(
      margin: const EdgeInsets.only(top: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: <Widget>[
          Text(pending.title, style: text.titleSmall),
          const SizedBox(height: 6),
          if (pending.details.isNotEmpty)
            for (final MapEntry<String, String> e in pending.details.entries)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 2),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: <Widget>[
                    SizedBox(
                      width: 92,
                      child: Text(e.key, style: text.labelSmall?.copyWith(color: AppColors.textSecondary)),
                    ),
                    Expanded(child: Text(e.value, style: text.bodySmall)),
                  ],
                ),
              )
          else
            Text(pending.summary, style: text.bodySmall),
          const SizedBox(height: 8),
          if (waiting && writesEnabled)
            Text('Say “$confirmWord” or tap Confirm.', style: text.bodySmall),
          if (waiting && writesEnabled)
            Row(
              children: <Widget>[
                Expanded(
                  child: FilledButton(
                    onPressed: onConfirm,
                    style: FilledButton.styleFrom(minimumSize: const Size(0, 44)),
                    child: const Text('Confirm'),
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: OutlinedButton(
                    onPressed: onCancel,
                    style: OutlinedButton.styleFrom(minimumSize: const Size(0, 44)),
                    child: const Text('Cancel'),
                  ),
                ),
              ],
            )
          else if (waiting)
            Text('Actions are paused right now. Please use the app screens.', style: text.bodySmall)
          else if (status == PendingStatus.working)
            const Row(
              children: <Widget>[
                SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)),
                SizedBox(width: 10),
                Text('Working…'),
              ],
            )
          else ...<Widget>[
            Text(
              message.pendingNote ?? '',
              style: text.bodySmall?.copyWith(
                color: status == PendingStatus.confirmed ? AppColors.success : AppColors.error,
                fontWeight: FontWeight.w700,
              ),
            ),
            if (status == PendingStatus.confirmed && message.openRoute != null)
              TextButton(
                onPressed: () => onOpen(message.openRoute!),
                child: const Text('View'),
              ),
          ],
        ],
      ),
    );
  }
}

class _Typing extends StatelessWidget {
  const _Typing();

  @override
  Widget build(BuildContext context) {
    return const Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: <Widget>[
          SizedBox(width: 16, height: 16, child: CircularProgressIndicator(strokeWidth: 2)),
          SizedBox(width: 10),
          Text('सोच रहा हूँ… / Thinking…'),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label, required this.onTap});

  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primaryLight,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        borderRadius: BorderRadius.circular(18),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 9),
          child: Text(label, style: Theme.of(context).textTheme.bodySmall),
        ),
      ),
    );
  }
}

class _InputBar extends StatelessWidget {
  const _InputBar({
    required this.controller,
    required this.listening,
    required this.micReady,
    required this.busy,
    required this.onMic,
    required this.onSend,
  });

  final TextEditingController controller;
  final bool listening;
  final bool micReady;
  final bool busy;
  final VoidCallback onMic;
  final VoidCallback onSend;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 6, 8, 4),
      child: Row(
        children: <Widget>[
          Expanded(
            child: TextField(
              controller: controller,
              enabled: !busy,
              readOnly: listening,
              minLines: 1,
              maxLines: 4,
              maxLength: 1000,
              textInputAction: TextInputAction.send,
              onSubmitted: (_) => onSend(),
              decoration: InputDecoration(
                counterText: '',
                hintText: !listening
                    ? 'Type or tap the mic…'
                    : micReady ? 'Listening…' : context.l10n.loading,
                isDense: true,
              ),
            ),
          ),
          const SizedBox(width: 4),
          IconButton.filledTonal(
            tooltip: listening ? 'Stop' : 'Speak',
            onPressed: busy ? null : onMic,
            icon: Icon(listening ? Icons.stop_rounded : Icons.mic_rounded),
          ),
          IconButton.filled(
            tooltip: 'Send',
            onPressed: busy ? null : onSend,
            icon: const Icon(Icons.send_rounded),
          ),
        ],
      ),
    );
  }
}
