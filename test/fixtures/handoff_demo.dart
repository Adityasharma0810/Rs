// Local Android smoke entry point. All trip updates stay in memory.
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:raahsetu/app/theme.dart';
import 'package:raahsetu/data/repositories/optimization_api_repository.dart';
import 'package:raahsetu/features/assistant/assistant_controller.dart';
import 'package:raahsetu/features/assistant/assistant_models.dart';
import 'package:raahsetu/features/assistant/assistant_sheet.dart';
import 'package:raahsetu/l10n/l10n.dart';
import 'package:raahsetu/models/freight_state.dart';
import 'package:raahsetu/models/user_model.dart';
import 'package:raahsetu/providers/auth_provider.dart';
import 'package:raahsetu/providers/freight_provider.dart';
import 'package:raahsetu/screens/porter/porter_trip_detail_screen.dart';
import 'package:raahsetu/screens/requester/request_detail_screen.dart';
import 'package:raahsetu/screens/requester/tracking_screen.dart';

class LocalDriver extends AuthController {
  @override
  Future<AppProfile> build() async => AppProfile(
    id: 'driver',
    fullName: 'Demo Driver',
    phone: '+91 00000 00000',
    role: UserRole.porter,
  );
}

class LocalTrips extends FreightNotifier {
  static FreightState fixture(String status) {
    final shipmentStatus = switch (status) {
      'accepted' => ShipmentStatus.booked,
      'completed' => ShipmentStatus.delivered,
      _ => ShipmentStatus.in_transit,
    };
    return FreightState(
      trips: [
        TripModel(
          id: 'trip-1',
          vehicleId: 'v',
          status: status,
          vehicle: const {
            'vehicle_type': 'Mini truck',
            'vehicle_name': 'KA-DEMO',
          },
          orders: const [
            {'shipment_id': 's1'},
          ],
          stops: const [
            {
              'stop_sequence': 1,
              'stop_type': 'pickup',
              'latitude': 13.33,
              'longitude': 77.10,
              'location_name': 'Tumakuru',
              'shipment_id': 's1',
            },
            {
              'stop_sequence': 2,
              'stop_type': 'delivery',
              'latitude': 13.07,
              'longitude': 77.80,
              'location_name': 'Hoskote',
              'shipment_id': 's1',
            },
          ],
        ),
      ],
      shipments: [
        ShipmentModel(
          id: 's1',
          shipperId: 's',
          pickupLocation: 'Tumakuru',
          pickupLatitude: 13.33,
          pickupLongitude: 77.10,
          destination: 'Hoskote',
          destinationLatitude: 13.07,
          destinationLongitude: 77.8,
          goodsType: 'Flowers & fruit',
          quantityKg: 100.5,
          pickupTime: '2026-12-19T05:00:00Z',
          deliveryDeadline: '2026-12-19T10:00:00Z',
          status: shipmentStatus.name,
          statusEnum: shipmentStatus,
        ),
      ],
    );
  }

  @override
  Future<FreightState> build() async => fixture('accepted');
  @override
  Future<void> refresh() async {}
  @override
  Future<void> startTrip(String id) async =>
      state = AsyncData(fixture('in_transit'));
  @override
  Future<void> completeTrip(String id) async =>
      state = AsyncData(fixture('completed'));
  @override
  Future<ReturnJourneyProposal?> getReturnJourney(String tripId) async => null;
  @override
  Future<TripProposalDetail> getProposalDetail(String tripId) async =>
      TripProposalDetail(
        tripId: tripId,
        vehicleId: 'v',
        status: state.requireValue.trips.first.status,
        shipmentIds: const ['s1'],
        shipments: const [
          ProposalShipment(
            shipmentId: 's1',
            goodsType: 'Flowers & fruit',
            quantityKg: 100.5,
            pickupLocation: 'Tumakuru',
            destination: 'Hoskote',
          ),
        ],
        stops: const [],
        allocations: const [],
        requiresAcceptance: false,
      );
}

class LocalAssistant extends AssistantController {
  @override
  AssistantState build() =>
      const AssistantState(language: 'en-IN', sessionId: 'local');
  @override
  Future<AssistantReply?> send(String text, {String? screen}) async {
    addNote('Received $text');
    return null;
  }
}

void main() {
  final router = GoRouter(
    routes: [
      GoRoute(
        path: '/',
        builder: (context, state) => Scaffold(
          body: SafeArea(
            child: Column(
              children: [
                for (final route in ['driver', 'sender', 'tracking', 'voice'])
                  FilledButton(
                    onPressed: () => context.push('/$route'),
                    child: Text(route),
                  ),
              ],
            ),
          ),
        ),
      ),
      GoRoute(
        path: '/driver',
        builder: (_, _) => const PorterTripDetailScreen(tripId: 'trip-1'),
      ),
      GoRoute(
        path: '/sender',
        builder: (_, _) => const RequestDetailScreen(requestId: 's1'),
      ),
      GoRoute(
        path: '/tracking',
        builder: (_, _) => const TrackingScreen(requestId: 's1'),
      ),
      GoRoute(
        path: '/voice',
        builder: (context, _) =>
            Scaffold(body: AssistantSheet(router: GoRouter.of(context))),
      ),
    ],
  );
  runApp(
    ProviderScope(
      overrides: [
        authControllerProvider.overrideWith(LocalDriver.new),
        freightProvider.overrideWith(LocalTrips.new),
        assistantControllerProvider.overrideWith(LocalAssistant.new),
      ],
      child: MaterialApp.router(
        routerConfig: router,
        theme: AppTheme.light,
        localizationsDelegates: appLocalizationsDelegates,
        supportedLocales: AppLocalizations.supportedLocales,
      ),
    ),
  );
}
