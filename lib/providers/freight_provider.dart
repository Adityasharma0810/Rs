import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/api/api_providers.dart';
import '../data/repositories/profile_api_repository.dart';
import '../data/repositories/bookings_api_repository.dart';
import '../data/repositories/optimization_api_repository.dart';
import '../data/repositories/shipments_api_repository.dart';
import '../data/repositories/trips_api_repository.dart';
import '../data/repositories/vehicles_api_repository.dart';
import '../models/freight_state.dart';
import '../models/freight_request_model.dart';
import '../models/app_location.dart';
import '../models/user_model.dart';
import '../models/journey_plan.dart';
import '../models/trip_model.dart';
import '../models/vehicle_model.dart';
import 'auth_provider.dart';

/// API-backed freight notifier. All data is fetched from and persisted through
/// the FastAPI backend. No mock repositories are used.
///
/// Extends [AsyncNotifier] so that [build] can safely perform async work
/// (HTTP calls) before the first state is available.
class FreightNotifier extends AsyncNotifier<FreightState> {
  late ShipmentsApiRepository _shipmentsRepo;
  late VehiclesApiRepository _vehiclesRepo;
  late TripsApiRepository _tripsRepo;
  late BookingsApiRepository _bookingsRepo;
  late OptimizationApiRepository _optimizationRepo;

  /// The currently running initial load/refresh. Shared so that a mutation
  /// never starts on top of a half-finished load (and so two refreshes do not
  /// issue duplicate requests).
  Future<FreightState>? _loadInFlight;

  @override
  Future<FreightState> build() async {
    _shipmentsRepo = ShipmentsApiRepository(
      apiClient: ref.read(apiClientProvider),
    );
    _vehiclesRepo = VehiclesApiRepository(
      apiClient: ref.read(apiClientProvider),
    );
    _tripsRepo = TripsApiRepository(apiClient: ref.read(apiClientProvider));
    _bookingsRepo = BookingsApiRepository(
      apiClient: ref.read(apiClientProvider),
    );
    _optimizationRepo = OptimizationApiRepository(
      apiClient: ref.read(apiClientProvider),
    );

    return _startLoad();
  }

  /// Starts one load and records it in [_loadInFlight] until it settles.
  Future<FreightState> _startLoad() {
    final Future<FreightState> load = _loadInitialState();
    _loadInFlight = load;
    load.then(
      (_) {
        if (identical(_loadInFlight, load)) _loadInFlight = null;
      },
      onError: (Object error, StackTrace stack) {
        if (identical(_loadInFlight, load)) _loadInFlight = null;
      },
    );
    return load;
  }

  // ---------------------------------------------------------------------------
  // Internal helpers
  // ---------------------------------------------------------------------------

  Future<FreightState> _loadInitialState() async {
    final profile = await ref.read(authControllerProvider.future);
    if (profile == null) return const FreightState();
    final String currentUserId = profile.id;
    final bool isTransporter = profile.role == UserRole.porter;

    final (shipmentDtos, vehicleDtos, tripDtos) = await (
      _shipmentsRepo.listShipments(),
      isTransporter
          ? _vehiclesRepo.listVehicles()
          : Future.value(<VehicleDto>[]),
      _tripsRepo.listTrips(),
    ).wait;

    final List<ShipmentModel> shipments = shipmentDtos
        .map((dto) => ShipmentModel.fromJson(_shipmentDtoToMap(dto)))
        .toList();

    final List<ApiVehicleModel> vehicles = vehicleDtos
        .map((dto) => ApiVehicleModel.fromJson(_vehicleDtoToMap(dto)))
        .toList();

    final List<TripModel> trips = tripDtos
        .map((dto) => TripModel.fromJson(_tripDtoToMap(dto)))
        .toList();

    return FreightState(
      shipments: shipments,
      vehicles: vehicles,
      trips: trips,
      currentRequesterId: isTransporter ? null : currentUserId,
      currentPorterId: isTransporter ? currentUserId : null,
    );
  }

  // ---------------------------------------------------------------------------
  // DTO -> Map helpers (avoid re-serialising by calling fromJson with a map)
  // ---------------------------------------------------------------------------

  Map<String, dynamic> _shipmentDtoToMap(ShipmentDto dto) => {
    'id': dto.id,
    'shipper_id': dto.shipperId,
    'pickup_location': dto.pickupLocation,
    'pickup_latitude': dto.pickupLatitude,
    'pickup_longitude': dto.pickupLongitude,
    'destination': dto.destination,
    'destination_latitude': dto.destinationLatitude,
    'destination_longitude': dto.destinationLongitude,
    'goods_type': dto.goodsType,
    'quantity_kg': dto.quantityKg,
    'is_perishable': dto.isPerishable,
    'urgency': dto.urgency,
    'pickup_time': dto.pickupTime,
    'delivery_deadline': dto.deliveryDeadline,
    'vehicle_preference': dto.vehiclePreference,
    'additional_notes': dto.additionalNotes,
    'status': dto.status,
    'created_at': dto.createdAt,
    'updated_at': dto.updatedAt,
  };

  Map<String, dynamic> _vehicleDtoToMap(VehicleDto dto) => {
    'id': dto.id,
    'transporter_id': dto.transporterId,
    'vehicle_name': dto.vehicleName,
    'vehicle_type': dto.vehicleType,
    'capacity_kg': dto.capacityKg,
    'capacity_m3': dto.capacityM3,
    'fuel_type': dto.fuelType,
    'dimensions': dto.dimensions,
    'status': dto.status,
    'current_location_name': dto.currentLocationName,
    'current_latitude': dto.currentLatitude,
    'current_longitude': dto.currentLongitude,
    'available_from': dto.availableFrom,
    'available_until': dto.availableUntil,
    'max_trip_duration_hours': dto.maxTripDurationHours,
    'return_available_from': dto.returnAvailableFrom,
    'cargo_restrictions': dto.cargoRestrictions,
    'created_at': dto.createdAt,
    'updated_at': dto.updatedAt,
  };

  Map<String, dynamic> _tripDtoToMap(TripDto dto) => {
    'id': dto.id,
    'vehicle_id': dto.vehicleId,
    'optimization_run_id': null,
    'status': dto.status,
    'description': null,
    'distance_km': dto.totalDistanceKm,
    'estimated_duration_hours': dto.estimatedDurationHours,
    'estimated_total_cost': dto.estimatedTotalCost,
    'actual_total_cost': dto.actualTotalCost,
    'total_cargo_kg': dto.totalCargoKg,
    'proposed_at': dto.proposedAt,
    'accepted_at': dto.acceptedAt,
    'started_at': dto.startedAt,
    'completed_at': dto.completedAt,
    'created_at': dto.createdAt,
    'updated_at': dto.updatedAt,
    'trip_stops': dto.stops,
    'trip_orders': dto.orders,
    'vehicle': dto.vehicle,
  };

  // ---------------------------------------------------------------------------
  // Public API
  // ---------------------------------------------------------------------------

  /// Reload all data from the backend and update state.
  ///
  /// Concurrent callers share a single in-flight load; callers arriving while
  /// a load is running wait for it instead of being silently dropped.
  Future<void> refresh() async {
    final Future<FreightState>? pending = _loadInFlight;
    if (pending != null) {
      await pending;
      return;
    }

    final AsyncValue<FreightState> previous = state;
    final Future<FreightState> load = _startLoad();
    state = const AsyncLoading<FreightState>().copyWithPrevious(previous);
    try {
      state = AsyncData<FreightState>(await load);
    } catch (error, stack) {
      state = AsyncError<FreightState>(error, stack).copyWithPrevious(previous);
      rethrow;
    }
  }

  /// Wait for an in-flight load and refuse to mutate on a failed state.
  Future<void> _ensureReady() async {
    final Future<FreightState>? pending = _loadInFlight;
    if (pending != null) {
      try {
        await pending;
      } on Object {
        // The failure is already reflected in [state]; surface it there.
      }
    }
    if (state.hasError && !state.hasValue) {
      throw StateError('Freight data is unavailable; refresh before retrying.');
    }
  }

  // ---- Shipment operations -------------------------------------------------

  Future<String> createShipment(Map<String, dynamic> payload) async {
    await _ensureReady();
    final dto = await _shipmentsRepo.createShipment(payload);
    await refresh();
    return dto.id;
  }

  Future<void> updateShipment(String id, Map<String, dynamic> payload) async {
    await _ensureReady();
    await _shipmentsRepo.updateShipment(id, payload);
    await refresh();
  }

  Future<void> deleteShipment(String id) async {
    await _ensureReady();
    await _shipmentsRepo.deleteShipment(id);
    await refresh();
  }

  Future<void> cancelShipment(String id) async {
    await _ensureReady();
    // The API only allows cancellation when there is no active trip assignment.
    await _shipmentsRepo.cancelShipment(id);
    await refresh();
  }

  // ---- Vehicle operations --------------------------------------------------

  Future<String> createVehicle(Map<String, dynamic> payload) async {
    await _ensureReady();
    final dto = await _vehiclesRepo.createVehicle(payload);
    await refresh();
    return dto.id;
  }

  Future<void> updateVehicle(String id, Map<String, dynamic> payload) async {
    await _ensureReady();
    await _vehiclesRepo.updateVehicle(id, payload);
    await refresh();
  }

  Future<void> deleteVehicle(String id) async {
    await _ensureReady();
    await _vehiclesRepo.deleteVehicle(id);
    await refresh();
  }

  // ---- Trip operations -----------------------------------------------------

  Future<void> acceptTrip(String id) async {
    await _ensureReady();
    await _tripsRepo.acceptTrip(id);
    await refresh();
  }

  Future<void> rejectTrip(String id) async {
    await _ensureReady();
    await _tripsRepo.rejectTrip(id);
    await refresh();
  }

  Future<void> startTrip(String id) async {
    await _ensureReady();
    await _tripsRepo.startTrip(id);
    await refresh();
  }

  Future<void> completeTrip(String id) async {
    await _ensureReady();
    await _tripsRepo.completeTrip(id);
    await refresh();
  }

  // ---- Booking operations --------------------------------------------------

  Future<void> createBooking(String tripId) async {
    await _ensureReady();
    await _bookingsRepo.createBooking(tripId);
    await refresh();
  }

  Future<void> cancelBooking(String id) async {
    await _ensureReady();
    await _bookingsRepo.cancelBooking(id);
    await refresh();
  }

  // ---- Legacy/compatibility operations -------------------------------------
  // Operations without a backend endpoint throw explicitly instead of
  // returning a placeholder success value.

  /// Run self-healing re-optimisation for a trip.
  ///
  /// The backend has no re-optimisation endpoint; failing loudly is preferable
  /// to rendering a success banner for an operation that never happened.
  Future<Trip?> selfHealTrip(String tripId) async {
    throw UnsupportedError(
      'Trip re-optimisation is not available on this server.',
    );
  }

  /// Cancel an active trip.
  Future<void> cancelTrip(String tripId) async {
    await _ensureReady();
    await _tripsRepo.cancelTrip(tripId);
    await refresh();
  }

  /// Join a cargo pool.
  Future<void> joinPool(String poolId) async {
    throw UnsupportedError('Pooling is not enabled on this server.');
  }

  /// Assign a porter to a shipment (requester flow).
  ///
  /// The backend only allows a transporter to claim a shipment through
  /// `POST /api/trips` with one of their own vehicles; there is no endpoint a
  /// requester can call to assign a user by ID.
  Future<void> assignPorter(String shipmentId, String porterId) async {
    await _ensureReady();
    throw UnsupportedError(
      'Direct porter assignment is not available on this server.',
    );
  }

  /// Update the requester's profile.
  Future<void> updateRequesterProfile({
    String? name,
    String? businessName,
    String? phone,
    UserCategory? category,
    AppLocation? location,
  }) async {
    await _ensureReady();
    final repo = ProfileApi(apiClient: ref.read(apiClientProvider));
    await repo.updateProfile({
      'full_name': ?name,
      'business_name': ?businessName,
      'phone': ?phone,
      if (category != null) 'category': category.name,
      if (location != null) 'base_location_name': location.shortLabel,
      if (location != null) 'base_latitude': location.latitude,
      if (location != null) 'base_longitude': location.longitude,
    });
    await ref.read(authControllerProvider.notifier).refreshProfile();
  }

  /// Update the porter's profile.
  Future<void> updatePorterProfile({
    String? name,
    String? phone,
    VehicleType? vehicleType,
    String? registrationNumber,
    double? capacityKg,
    double? capacityM3,
    String? fuelType,
    String? dimensions,
  }) async {
    await _ensureReady();
    final repo = ProfileApi(apiClient: ref.read(apiClientProvider));
    await repo.updateProfile({'full_name': ?name, 'phone': ?phone});
    await ref.read(authControllerProvider.notifier).refreshProfile();
    final vehicles = state.valueOrNull?.vehicles ?? const <ApiVehicleModel>[];
    if (vehicleType != null &&
        registrationNumber != null &&
        capacityKg != null) {
      final payload = <String, dynamic>{
        'vehicle_name': registrationNumber,
        'vehicle_type': vehicleType.name,
        'capacity_kg': capacityKg,
        'capacity_m3': ?capacityM3,
        'fuel_type': ?fuelType,
        'dimensions': ?dimensions,
      };
      if (vehicles.isEmpty) {
        await createVehicle(payload);
      } else {
        await updateVehicle(vehicles.first.id, payload);
      }
    }
  }

  /// Mark a single notification as read in local state.
  ///
  /// Notifications are derived locally; there is no backend endpoint to
  /// persist read state, so this updates the visible state directly.
  void markNotificationRead(String notificationId) {
    final FreightState? current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData<FreightState>(
      current.copyWith(
        notifications: current.notifications
            .map(
              (notification) => notification.id == notificationId
                  ? notification.copyWith(isRead: true)
                  : notification,
            )
            .toList(),
      ),
    );
  }

  /// Mark all notifications for a role as read in local state.
  void markAllNotificationsRead(UserRole role) {
    final FreightState? current = state.valueOrNull;
    if (current == null) return;
    state = AsyncData<FreightState>(
      current.copyWith(
        notifications: current.notifications
            .map(
              (notification) => notification.role == role
                  ? notification.copyWith(isRead: true)
                  : notification,
            )
            .toList(),
      ),
    );
  }

  /// Update the porter's journey plan.
  Future<String> updateJourney(JourneyPlan plan) async {
    await _ensureReady();
    final vehicles = state.valueOrNull?.vehicles ?? const <ApiVehicleModel>[];
    final DateTime availableFrom = plan.departure.toUtc();
    final payload = <String, dynamic>{
      'vehicle_name': plan.registrationNumber,
      'vehicle_type': plan.vehicleType.name,
      'capacity_kg': plan.capacityKg,
      'capacity_m3': plan.capacityM3,
      'fuel_type': plan.fuelType,
      'current_location_name': plan.from.shortLabel,
      'current_latitude': plan.from.latitude,
      'current_longitude': plan.from.longitude,
      'route_destination_name': plan.to.shortLabel,
      'route_destination_latitude': plan.to.latitude,
      'route_destination_longitude': plan.to.longitude,
      'available_from': availableFrom.toIso8601String(),
      'available_until': availableFrom
          .add(Duration(minutes: plan.maxAvailabilityDurationMin))
          .toIso8601String(),
      'max_trip_duration_hours': plan.maxDurationMin / 60,
      'cargo_restrictions': <String>[],
    };
    if (vehicles.isEmpty) {
      return createVehicle(payload);
    }
    final List<ApiVehicleModel> registeredVehicles = vehicles
        .where(
          (ApiVehicleModel vehicle) =>
              vehicle.vehicleName?.trim().toUpperCase() ==
              plan.registrationNumber.trim().toUpperCase(),
        )
        .toList();
    final List<ApiVehicleModel> availableMatches = registeredVehicles
        .where((ApiVehicleModel vehicle) => vehicle.status == 'available')
        .toList();
    if (registeredVehicles.isNotEmpty && availableMatches.isEmpty) {
      throw StateError('The registered vehicle is not available.');
    }
    final ApiVehicleModel? registered = availableMatches.firstOrNull;
    if (registered == null) {
      return createVehicle(payload);
    }
    await updateVehicle(registered.id, payload);
    return registered.id;
  }

  /// Confirm a route change/reroute for a trip.
  Future<TripDto> confirmReroute(
    String tripId, {
    double? additionalKm,
    int? additionalMinutes,
    String? reason,
    Object? newRoute,
  }) async {
    await _ensureReady();
    final TripDto updated = await _tripsRepo.rerouteTrip(
      tripId,
      additionalKm: additionalKm ?? 0,
      additionalMinutes: additionalMinutes ?? 0,
      reason: reason,
    );
    await refresh();
    return updated;
  }

  /// Post a new freight request (legacy compatibility).
  /// Returns a generated request ID string.
  Future<String> postRequest(FreightRequestDraft draft) async {
    // Validate here as well as in the UI so a bad payload never reaches the
    // database check constraints (which would surface as an opaque 500).
    if (draft.weightKg <= 0) {
      throw const FormatException('Weight must be above 0 kg.');
    }
    if (!draft.deliveryDeadline.isAfter(draft.pickupDate)) {
      throw const FormatException(
        'Delivery deadline must be after the pickup date.',
      );
    }
    if (draft.pickup.shortLabel.trim().isEmpty ||
        draft.delivery.shortLabel.trim().isEmpty) {
      throw const FormatException(
        'Choose both a pickup and a delivery location.',
      );
    }

    await _ensureReady();
    final created = await createShipment({
      'pickup_location': draft.pickup.shortLabel,
      'pickup_latitude': draft.pickup.latitude,
      'pickup_longitude': draft.pickup.longitude,
      'destination': draft.delivery.shortLabel,
      'destination_latitude': draft.delivery.latitude,
      'destination_longitude': draft.delivery.longitude,
      'goods_type': draft.cargoName,
      'quantity_kg': draft.weightKg,
      'is_perishable': draft.isPerishable,
      'urgency': draft.urgency.apiValue,
      'pickup_time': draft.pickupDate.toIso8601String(),
      'delivery_deadline': draft.deliveryDeadline.toIso8601String(),
      'vehicle_preference': draft.vehiclePreference,
      'additional_notes': draft.instructions,
    });
    return created;
  }

  /// Cancel a freight request by ID (legacy compatibility).
  Future<void> cancelRequest(String id) async {
    await _ensureReady();
    await cancelShipment(id);
  }

  /// Trigger the server-side QISA optimization run.
  ///
  /// The backend gathers all eligible pending shipments and available
  /// vehicles, runs the engine, and persists PROPOSED trips (never
  /// confirmed). Callers must refresh() to see the new proposals.
  Future<OptimizationRunResult> runOptimization({
    int? seed,
    List<String>? vehicleIds,
  }) async {
    await _ensureReady();
    final result = await _optimizationRepo.runOptimization(
      seed: seed,
      vehicleIds: vehicleIds,
    );
    await refresh();
    return result;
  }

  /// Fetch one proposal's detail (stops, per-farmer cost allocations).
  Future<TripProposalDetail> getProposalDetail(String tripId) {
    return _optimizationRepo.getProposalDetail(tripId);
  }

  Future<ReturnJourneyProposal?> getReturnJourney(String tripId) {
    return _optimizationRepo.getReturnJourney(tripId);
  }

  Future<void> acceptReturnJourney(
    String tripId,
    List<String> shipmentIds,
  ) async {
    await _optimizationRepo.acceptReturnJourney(tripId, shipmentIds);
    unawaited(_refreshAfterAcceptance());
  }

  /// Accept a proposed trip through the optimization endpoints, which
  /// revalidate feasibility and current state server-side before accepting.
  Future<void> acceptProposal(String tripId) async {
    final acceptedAt = await _optimizationRepo.acceptProposal(tripId);
    final current = state.valueOrNull;
    if (current != null) {
      state = AsyncData(
        current.copyWith(
          trips: [
            for (final trip in current.trips)
              if (trip.id == tripId) trip.accepted(acceptedAt) else trip,
          ],
        ),
      );
    }
    unawaited(_refreshAfterAcceptance());
  }

  Future<void> _refreshAfterAcceptance() async {
    try {
      await _loadInFlight;
    } catch (_) {
      // Retry with a load that starts after the acceptance.
    }
    try {
      await refresh();
    } catch (_) {
      // The server already accepted the trip. Keep the cached result visible.
    }
  }

  /// Reject a proposed trip: the backend releases the shipments to pending
  /// and runs the replacement search on other transporters' vehicles.
  Future<void> rejectProposal(String tripId, {String? reason}) async {
    await _ensureReady();
    await _optimizationRepo.rejectProposal(tripId, reason: reason);
    await refresh();
  }

  /// Trigger server-side re-optimization after a disruption.
  Future<ReoptimizeResult?> reoptimize(
    List<Map<String, dynamic>> disruptions,
  ) async {
    await _ensureReady();
    return _optimizationRepo.reoptimize(disruptions);
  }

  /// Fetch the transporter's return-load proposals (proposals only).
  Future<List<ReturnLoadProposal>> loadReturnLoads() {
    return _optimizationRepo.listReturnLoads();
  }

  /// Accept a return load. Requires explicit transporter action; the backend
  /// revalidates and extends the proposed trip. Returns the updated trip id.
  Future<String> acceptReturnLoad(String tripId, String shipmentId) async {
    await _ensureReady();
    final result = await _optimizationRepo.acceptReturnLoad(tripId, shipmentId);
    await refresh();
    return result['trip_id'] as String? ?? tripId;
  }

  /// Dismiss a return-load proposal (nothing was assigned).
  Future<void> dismissReturnLoad(String tripId, String shipmentId) async {
    await _optimizationRepo.rejectReturnLoad(tripId, shipmentId);
  }

  /// Legacy: update a request field (noop until backend edit endpoint exists).
  Future<void> updateRequest(
    String id, {
    String? cargoName,
    double? quantity,
    double? weightKg,
    double? volumeM3,
    DateTime? deadline,
    String? instructions,
    double? budget,
  }) async {
    await _ensureReady();
    await updateShipment(id, {
      'goods_type': ?cargoName,
      'quantity_kg': ?weightKg,
      'additional_notes': ?instructions,
    });
  }
}

final AsyncNotifierProvider<FreightNotifier, FreightState> freightProvider =
    AsyncNotifierProvider<FreightNotifier, FreightState>(FreightNotifier.new);
