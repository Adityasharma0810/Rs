import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../core/constants/app_colors.dart';
import 'assistant_actions.dart';
import 'assistant_repository.dart';
import 'assistant_sheet.dart';

/// Floating "Saathi" button over every signed-in screen.
///
/// Sits in `MaterialApp.router`'s builder, so no individual screen has to
/// change. It renders nothing unless the user is signed in AND the backend
/// reports the assistant enabled for their role; if the assistant is off or
/// failing, the app is exactly as it was.
class AssistantOverlay extends ConsumerStatefulWidget {
  const AssistantOverlay({required this.router, required this.child, super.key});

  final GoRouter router;
  final Widget? child;

  @override
  ConsumerState<AssistantOverlay> createState() => _AssistantOverlayState();
}

class _AssistantOverlayState extends ConsumerState<AssistantOverlay> {
  // Screens where the button would be wrong: auth flow, and the post form,
  // which has its own "Ask Saathi" button in the app bar.
  static const Set<String> _hiddenOn = <String>{
    '/splash',
    '/welcome',
    '/login',
    '/signup',
    '/onboarding',
    postRequestRoute,
  };

  String _path = '';

  @override
  void initState() {
    super.initState();
    _path = AssistantActionRunner.currentPath(widget.router);
    widget.router.routerDelegate.addListener(_onRouteChanged);
  }

  @override
  void didUpdateWidget(AssistantOverlay oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.router != widget.router) {
      oldWidget.router.routerDelegate.removeListener(_onRouteChanged);
      widget.router.routerDelegate.addListener(_onRouteChanged);
      _path = AssistantActionRunner.currentPath(widget.router);
    }
  }

  @override
  void dispose() {
    widget.router.routerDelegate.removeListener(_onRouteChanged);
    super.dispose();
  }

  void _onRouteChanged() {
    final String path = AssistantActionRunner.currentPath(widget.router);
    if (!mounted || path == _path) return;
    _path = path;
    // GoRouter notifies listeners while the router itself is building, so a
    // synchronous setState here would fail with "setState() during build".
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) setState(() {});
    });
  }

  @override
  Widget build(BuildContext context) {
    final bool available = ref.watch(assistantAvailableProvider).valueOrNull ?? false;
    final String path = AssistantActionRunner.currentPath(widget.router);
    final bool show = available && !_hiddenOn.contains(path);
    return Stack(
      children: <Widget>[
        if (widget.child != null) Positioned.fill(child: widget.child!),
        if (show)
          Positioned(
            right: 16,
            bottom: 92 + MediaQuery.of(context).padding.bottom,
            child: Semantics(
              container: true,
              button: true,
              label: 'Ask Saathi, the AI assistant',
              child: Material(
                color: AppColors.primary,
                elevation: 6,
                shape: const CircleBorder(),
                child: InkWell(
                  customBorder: const CircleBorder(),
                  onTap: () => showAssistantSheet(widget.router),
                  child: const SizedBox(
                    width: 56,
                    height: 56,
                    child: Icon(Icons.mic_rounded, color: Colors.white, size: 26),
                  ),
                ),
              ),
            ),
          ),
      ],
    );
  }
}
