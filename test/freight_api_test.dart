// API-backed provider tests. A fake [ApiClient] records the HTTP calls made by
// the real repositories/notifier; no mock data layer is involved.

import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:material_ui/material_ui.dart';

import 'package:raahsetu/core/api/api_client.dart';
import 'package:raahsetu/core/api/api_providers.dart';
import 'package:raahsetu/models/app_location.dart';
import 'package:raahsetu/models/freight_request_model.dart';
import 'package:raahsetu/models/freight_state.dart';
import 'package:raahsetu/models/journey_plan.dart';
import 'package:raahsetu/models/notification_model.dart';
import 'package:raahsetu/models/trip_model.dart';
import 'package:raahsetu/models/user_model.dart';
import 'package:raahsetu/models/vehicle_model.dart';
import 'package:raahsetu/providers/auth_provider.dart';
import 'package:raahsetu/providers/freight_provider.dart';
import 'package:raahsetu/providers/porter_provider.dart';
import 'package:raahsetu/providers/requester_provider.dart';

class FakeApiClient extends ApiClient {
  final List<String> calls = <String>[];
  final List<Map<String, dynamic>> shipments = <Map<String, dynamic>>[];
  final List<Map<String, dynamic>> vehicles = <Map<String, dynamic>>[];

  static http.Response _json(Object body, [int statusCode = 200]) =>
      http.Response(
        jsonEncode(body),
        statusCode,
        headers: <String, String>{'content-type': 'application/json'},
      );

  static Map<String, dynamic> _shipment(String id, String status) =>
      <String, dynamic>{
        'id': id,
        'shipper_id': 'user-1',
        'pickup_location': 'Tumakuru',
        'pickup_latitude': 13.2,
        'pickup_longitude': 77.1,
        'destination': 'Nelamangala',
        'destination_latitude': 13.0,
        'destination_longitude': 77.0,
        'goods_type': 'Rice',
        'quantity_kg': 1200,
        'is_perishable': false,
        'urgency': 'standard',
        'pickup_time': '2026-12-01T09:00:00Z',
        'delivery_deadline': '2026-12-02T09:00:00Z',
        'vehicle_preference': 'mini_truck',
        'additional_notes': '',
        'status': status,
        'created_at': '2026-11-30T09:00:00Z',
        'updated_at': '2026-11-30T09:00:00Z',
      };

  @override
  Future<http.Response> get(String path, {Map<String, String>? query}) async {
    calls.add('GET $path');
    switch (path) {
      case '/api/shipments':
        return _json(shipments);
      case '/api/trips':
        return _json(<dynamic>[]);
      case '/api/vehicles':
        return _json(vehicles);
      default:
        throw StateError('Unexpected GET $path');
    }
  }

  @override
  Future<http.Response> post(String path, {Object? body}) async {
    calls.add('POST $path');
    final Map<String, dynamic> payload = body is String
        ? jsonDecode(body) as Map<String, dynamic>
        : Map<String, dynamic>.from(body! as Map);
    if (path == '/api/vehicles') {
      final Map<String, dynamic> created = <String, dynamic>{
        ...payload,
        'id': 'vehicle-${vehicles.length + 1}',
        'transporter_id': 'user-1',
        'status': 'available',
      };
      vehicles.add(created);
      return _json(created, 201);
    }
    if (path != '/api/shipments') throw StateError('Unexpected POST $path');
    final Map<String, dynamic> created = _shipment('SH-1', 'pending')
      ..addAll(payload);
    created['id'] = 'SH-1';
    created['status'] = 'pending';
    shipments.add(created);
    return _json(created, 201);
  }

  @override
  Future<http.Response> patch(String path, {Object? body}) async {
    calls.add('PATCH $path');
    if (path.startsWith('/api/vehicles/')) {
      final String id = path.split('/').last;
      final Map<String, dynamic> vehicle = vehicles.firstWhere(
        (Map<String, dynamic> item) => item['id'] == id,
      );
      final Map<String, dynamic> payload = body is String
          ? jsonDecode(body) as Map<String, dynamic>
          : Map<String, dynamic>.from(body! as Map);
      vehicle.addAll(payload);
      return _json(vehicle);
    }
    if (path != '/api/shipments/SH-1/cancel') {
      throw StateError('Unexpected PATCH $path');
    }
    shipments.first['status'] = 'cancelled';
    return _json(shipments.first);
  }
}

class FakeAuthController extends AuthController {
  @override
  Future<AppProfile?> build() async => AppProfile(
    id: 'user-1',
    fullName: 'Test Shipper',
    role: UserRole.requester,
  );
}

class FakeTransporterAuthController extends AuthController {
  @override
  Future<AppProfile?> build() async =>
      AppProfile(id: 'user-1', fullName: 'Test Driver', role: UserRole.porter);
}

FreightRequestDraft _draft() {
  final AppLocation pickup = AppLocation.fromCoordinates(
    name: 'Tumakuru',
    lat: 13.2,
    lng: 77.1,
  );
  final AppLocation delivery = AppLocation.fromCoordinates(
    name: 'Nelamangala',
    lat: 13.0,
    lng: 77.0,
  );
  return FreightRequestDraft(
    cargoName: 'Rice',
    category: CargoCategory.agricultural,
    quantity: 1200,
    unit: WeightUnit.kilograms,
    weightKg: 1200,
    volumeM3: 2,
    specialHandling: '',
    isPerishable: false,
    urgency: Urgency.standard,
    pickup: pickup,
    delivery: delivery,
    distanceKm: 48,
    pickupDate: DateTime.utc(2026, 12, 1, 9),
    pickupWindow: 'Morning',
    deliveryDeadline: DateTime.utc(2026, 12, 2, 9),
    flexiblePickup: false,
    maxWaitingHours: 2,
    vehiclePreference: 'mini_truck',
    instructions: '',
    allowPooling: false,
    expectedDiscountPercent: 0,
    multipleStopsAllowed: false,
  );
}

void main() {
  test('API retries an unavailable read without replaying writes', () async {
    var reads = 0;
    var writes = 0;
    final transport = MockClient((request) async {
      if (request.method == 'GET') {
        reads++;
        return http.Response('', reads == 1 ? 503 : 200);
      }
      writes++;
      return http.Response('', 503);
    });
    await http.runWithClient(() async {
      final api = ApiClient();
      expect((await api.get('/api/trips')).statusCode, 200);
      expect((await api.post('/api/trips')).statusCode, 503);
    }, () => transport);
    expect(reads, 2);
    expect(writes, 1);
  });

  test('coordinate locations remove repeated city labels', () {
    final AppLocation location = AppLocation.fromCoordinates(
      name: 'Hoskote, Hoskote',
      lat: 13.07,
      lng: 77.8,
    );

    expect(location.name, 'Hoskote');
    expect(location.town, 'Hoskote');
    expect(location.shortLabel, 'Hoskote');
  });

  testWidgets('requester views refresh when a shipment is accepted', (
    WidgetTester tester,
  ) async {
    final FakeApiClient api = FakeApiClient()
      ..shipments.add(FakeApiClient._shipment('SH-ACCEPTED', 'pending'));

    await tester.pumpWidget(
      ProviderScope(
        overrides: <Override>[
          apiClientProvider.overrideWithValue(api),
          authControllerProvider.overrideWith(FakeAuthController.new),
        ],
        child: MaterialApp(
          home: Consumer(
            builder: (context, ref, _) {
              ref.watch(requesterShipmentStatusSyncProvider);
              final List<ShipmentModel>? shipments = ref
                  .watch(freightProvider)
                  .valueOrNull
                  ?.shipments;
              final String status = shipments == null || shipments.isEmpty
                  ? 'loading'
                  : shipments.first.status ?? 'unknown';
              return Scaffold(body: Text(status));
            },
          ),
        ),
      ),
    );
    await tester.pumpAndSettle();
    expect(find.text('pending'), findsOneWidget);

    api.shipments.single['status'] = 'booked';
    await tester.pump(const Duration(seconds: 10));
    await tester.pumpAndSettle();

    expect(find.text('booked'), findsOneWidget);
    expect(
      api.calls.where((String call) => call == 'GET /api/shipments').length,
      greaterThan(1),
    );
  });

  test('a published request reaches the API and can be cancelled', () async {
    final FakeApiClient api = FakeApiClient();
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        apiClientProvider.overrideWithValue(api),
        authControllerProvider.overrideWith(FakeAuthController.new),
      ],
    );
    addTearDown(container.dispose);

    await container.read(freightProvider.future);
    final FreightNotifier notifier = container.read(freightProvider.notifier);

    final String id = await notifier.postRequest(_draft());
    expect(id, 'SH-1');
    expect(api.calls, contains('POST /api/shipments'));
    expect(
      container.read(freightProvider).value!.shipments.single.status,
      'pending',
    );

    await notifier.cancelRequest(id);
    expect(api.calls, contains('PATCH /api/shipments/SH-1/cancel'));
    expect(api.calls, isNot(contains('POST /api/optimization/reoptimize')));
    expect(
      container.read(freightProvider).value!.shipments.single.status,
      'cancelled',
    );
  });

  test('a trip without vehicle_id fails instead of using a fake ID', () {
    expect(
      () => TripModel.fromJson(<String, dynamic>{
        'id': 'T-1',
        'status': 'proposed',
      }),
      throwsA(isA<TypeError>()),
    );
  });

  test('journey save reuses an available vehicle when duplicate records share its registration', () async {
    final FakeApiClient api = FakeApiClient()
      ..vehicles.addAll(<Map<String, dynamic>>[
        <String, dynamic>{
          'id': 'vehicle-1',
          'transporter_id': 'user-1',
          'vehicle_name': 'KA-01-1234',
          'vehicle_type': 'miniTruck',
          'capacity_kg': 2000,
          'status': 'available',
        },
        <String, dynamic>{
          'id': 'vehicle-2',
          'transporter_id': 'user-1',
          'vehicle_name': 'KA-01-1234',
          'vehicle_type': 'miniTruck',
          'capacity_kg': 2000,
          'status': 'available',
        },
      ]);
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        apiClientProvider.overrideWithValue(api),
        authControllerProvider.overrideWith(FakeTransporterAuthController.new),
      ],
    );
    addTearDown(container.dispose);

    await container.read(freightProvider.future);
    final FreightNotifier notifier = container.read(freightProvider.notifier);
    final JourneyPlan plan = JourneyPlan(
      from: AppLocation.fromCoordinates(name: 'Hosakote', lat: 12.9, lng: 77.7),
      to: AppLocation.fromCoordinates(
        name: 'Devanahalli',
        lat: 13.2,
        lng: 77.7,
      ),
      departure: DateTime.utc(2026, 12, 10, 2, 30),
      vehicleType: VehicleType.miniTruck,
      registrationNumber: 'KA-01-1234',
      capacityKg: 2000,
      capacityM3: 8,
      fuelType: 'Diesel',
      cargoCompatibility: 'Any',
      directDistanceKm: 38,
      directDurationMin: 71,
    );

    final String vehicleId = await notifier.updateJourney(plan);

    expect(vehicleId, 'vehicle-1');
    expect(api.calls, contains('PATCH /api/vehicles/vehicle-1'));
    expect(
      api.calls.where((String call) => call.startsWith('POST /api/vehicles')),
      isEmpty,
    );
    final Map<String, dynamic> savedVehicle = api.vehicles.first;
    expect(
      DateTime.parse(savedVehicle['available_until'] as String),
      plan.departure.toUtc().add(
        Duration(minutes: plan.maxAvailabilityDurationMin),
      ),
    );
    expect(savedVehicle['max_trip_duration_hours'], plan.maxDurationMin / 60);
    expect(savedVehicle['route_destination_name'], 'Devanahalli');
    expect(savedVehicle['route_destination_latitude'], plan.to.latitude);
    expect(savedVehicle['route_destination_longitude'], plan.to.longitude);
  });

  test(
    'journey save creates a vehicle for a new registration number',
    () async {
      final FakeApiClient api = FakeApiClient()
        ..vehicles.addAll(<Map<String, dynamic>>[
          <String, dynamic>{
            'id': 'vehicle-1',
            'transporter_id': 'user-1',
            'vehicle_name': 'KA-01-1111',
            'vehicle_type': 'miniTruck',
            'capacity_kg': 2000,
            'status': 'available',
          },
          <String, dynamic>{
            'id': 'vehicle-2',
            'transporter_id': 'user-1',
            'vehicle_name': 'KA-01-2222',
            'vehicle_type': 'miniTruck',
            'capacity_kg': 2000,
            'status': 'available',
          },
        ]);
      final ProviderContainer container = ProviderContainer(
        overrides: <Override>[
          apiClientProvider.overrideWithValue(api),
          authControllerProvider.overrideWith(
            FakeTransporterAuthController.new,
          ),
        ],
      );
      addTearDown(container.dispose);

      await container.read(freightProvider.future);
      final JourneyPlan plan = JourneyPlan(
        from: AppLocation.fromCoordinates(
          name: 'Hoskote',
          lat: 13.1,
          lng: 77.82,
        ),
        to: AppLocation.fromCoordinates(
          name: 'Doddaballapur',
          lat: 13.3,
          lng: 77.5,
        ),
        departure: DateTime.utc(2026, 12, 10, 2, 30),
        vehicleType: VehicleType.miniTruck,
        registrationNumber: 'KA-01-1232',
        capacityKg: 5000,
        capacityM3: 10,
        fuelType: 'Diesel',
        cargoCompatibility: 'Any',
        directDistanceKm: 49,
        directDurationMin: 81,
      );

      final String vehicleId = await container
          .read(freightProvider.notifier)
          .updateJourney(plan);

      expect(vehicleId, 'vehicle-3');
      expect(api.calls, contains('POST /api/vehicles'));
      expect(api.calls, isNot(contains('PATCH /api/vehicles/vehicle-1')));
      expect(api.calls, isNot(contains('PATCH /api/vehicles/vehicle-2')));
      expect(api.vehicles.last['vehicle_name'], 'KA-01-1232');
      expect(api.vehicles.last['route_destination_name'], 'Doddaballapur');
    },
  );

  test('porter trips use real stop locations returned by the API', () {
    final TripModel model = TripModel.fromJson(<String, dynamic>{
      'id': 'T-1',
      'vehicle_id': 'V-1',
      'status': 'in_transit',
      'trip_stops': <dynamic>[
        <String, dynamic>{
          'id': 'S-1',
          'stop_type': 'pickup',
          'stop_sequence': 1,
          'location_name': 'Real pickup',
          'latitude': 12.3,
          'longitude': 77.4,
          'shipment_id': 'SH-1',
        },
        <String, dynamic>{
          'id': 'S-2',
          'stop_type': 'delivery',
          'stop_sequence': 2,
          'location_name': 'Real drop',
          'latitude': 13.1,
          'longitude': 77.9,
          'shipment_id': 'SH-1',
        },
      ],
      'trip_orders': <dynamic>[
        <String, dynamic>{'shipment_id': 'SH-1'},
      ],
    });

    final Trip trip = tripFromApi(model);
    expect(
      trip.stops.map((TripStop stop) => stop.location.name).toList(),
      <String>['Real pickup', 'Real drop'],
    );
    expect(trip.start.name, 'Real pickup');
    expect(trip.end.name, 'Real drop');
  });

  test('concurrent refreshes share one in-flight load', () async {
    final FakeApiClient api = FakeApiClient();
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        apiClientProvider.overrideWithValue(api),
        authControllerProvider.overrideWith(FakeAuthController.new),
      ],
    );
    addTearDown(container.dispose);

    await container.read(freightProvider.future);
    api.calls.clear();
    final FreightNotifier notifier = container.read(freightProvider.notifier);
    await Future.wait<void>(<Future<void>>[
      notifier.refresh(),
      notifier.refresh(),
    ]);

    expect(
      api.calls.where((String call) => call == 'GET /api/trips').length,
      1,
    );
  });

  test('porter assignment fails loudly instead of claiming success', () async {
    final FakeApiClient api = FakeApiClient();
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        apiClientProvider.overrideWithValue(api),
        authControllerProvider.overrideWith(FakeAuthController.new),
      ],
    );
    addTearDown(container.dispose);

    await container.read(freightProvider.future);
    final FreightNotifier notifier = container.read(freightProvider.notifier);
    await expectLater(
      notifier.assignPorter('SH-1', 'P-1'),
      throwsA(isA<UnsupportedError>()),
    );
  });

  test('notification read state is updated locally', () async {
    final ProviderContainer container = ProviderContainer(
      overrides: <Override>[
        freightProvider.overrideWith(LocalNotificationsNotifier.new),
      ],
    );
    addTearDown(container.dispose);

    await container.read(freightProvider.future);
    final FreightNotifier notifier = container.read(freightProvider.notifier);
    notifier.markNotificationRead('N-1');
    expect(container.read(freightProvider).value!.unreadCount, 1);
    notifier.markAllNotificationsRead(UserRole.requester);
    expect(container.read(freightProvider).value!.unreadCount, 0);
  });
}

class LocalNotificationsNotifier extends FreightNotifier {
  @override
  Future<FreightState> build() async {
    return FreightState(
      notifications: <AppNotification>[
        AppNotification(
          id: 'N-1',
          role: UserRole.requester,
          kind: NotificationKind.system,
          title: 'First',
          message: 'First message',
          createdAt: DateTime.utc(2026, 11, 30, 9),
        ),
        AppNotification(
          id: 'N-2',
          role: UserRole.requester,
          kind: NotificationKind.system,
          title: 'Second',
          message: 'Second message',
          createdAt: DateTime.utc(2026, 11, 30, 10),
        ),
      ],
    );
  }
}
