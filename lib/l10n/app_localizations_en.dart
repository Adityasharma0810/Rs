// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get authMobile => 'Mobile number';

  @override
  String get authGetOtp => 'Get OTP';

  @override
  String get authEnterOtp => 'Enter the OTP';

  @override
  String get authOtpMismatch => 'Enter the six digits shown above.';

  @override
  String get authInvalidMobile =>
      'Enter a 10-digit Indian mobile number starting with 6, 7, 8 or 9.';

  @override
  String get speechUnavailable =>
      'Speech recognition is unavailable. Check your connection or language pack, switch languages or type below.';

  @override
  String get handoffStart => 'Start trip';

  @override
  String get handoffFinish => 'Complete trip';

  @override
  String get pickupCode => 'Pickup OTP';

  @override
  String get deliveryCode => 'Final delivery OTP';

  @override
  String get demoCode => 'Demo only · No SMS sent';

  @override
  String get codeInvalid => 'Incorrect OTP. Enter the correct four digits.';

  @override
  String get tripAllLoads => 'This updates every shipment on the trip.';

  @override
  String get driverShare => 'Share driver details';

  @override
  String get driverNameLabel => 'Driver';

  @override
  String get driverContact => 'Driver phone';

  @override
  String get driverVehicle => 'Vehicle';

  @override
  String get senderNumber => 'Sender phone (optional)';

  @override
  String get senderHint =>
      'Leave blank to pick a contact. Check the recipient before sending.';

  @override
  String get shareSmsError =>
      'Could not open Messages. Copy the details instead.';

  @override
  String get copyDetails => 'Copy details';

  @override
  String get micUnavailable =>
      'No audio received. If another app is using the mic, release it or share your screen without mic audio. Retry or type below.';

  @override
  String get micPermission =>
      'Check microphone permission and speech recognition, then retry or type.';

  @override
  String get appName => 'RaahSetu';

  @override
  String get loading => 'Loading…';

  @override
  String get retry => 'Try again';

  @override
  String get cancel => 'Cancel';

  @override
  String get confirm => 'Confirm';

  @override
  String get close => 'Close';

  @override
  String get back => 'Back';

  @override
  String get next => 'Continue';

  @override
  String get edit => 'Edit';

  @override
  String get save => 'Save';

  @override
  String get done => 'Done';

  @override
  String get yes => 'Yes';

  @override
  String get no => 'No';

  @override
  String get search => 'Search';

  @override
  String get clearSearch => 'Clear search';

  @override
  String get viewDetails => 'See details';

  @override
  String get somethingWentWrong => 'Something went wrong';

  @override
  String get errorNoInternet =>
      'No internet. Check your connection and try again.';

  @override
  String get errorServerBusy =>
      'The server is busy. Please try again in a moment.';

  @override
  String get errorSessionExpired =>
      'Your session has expired. Please sign in again.';

  @override
  String get errorNotAllowed =>
      'You are not allowed to do this. Please sign in with the right account.';

  @override
  String get errorGeneric => 'Something went wrong. Please try again.';

  @override
  String get languageTitle => 'Choose your language';

  @override
  String get languageSubtitle => 'You can change this later in Profile.';

  @override
  String get languageKannada => 'ಕನ್ನಡ';

  @override
  String get languageHindi => 'हिन्दी';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageKannadaLabel => 'Kannada';

  @override
  String get languageHindiLabel => 'Hindi';

  @override
  String get languageEnglishLabel => 'English';

  @override
  String get profileLanguage => 'Language';

  @override
  String get changeLanguage => 'Change language';

  @override
  String get navHome => 'Home';

  @override
  String get navRequests => 'Requests';

  @override
  String get navExplore => 'Loads';

  @override
  String get navAlerts => 'Alerts';

  @override
  String get navProfile => 'Profile';

  @override
  String get navDashboard => 'Home';

  @override
  String get navFindLoads => 'Find loads';

  @override
  String get navMyTrips => 'Trips';

  @override
  String get navEarnings => 'Earnings';

  @override
  String get statusWaiting => 'Waiting for driver';

  @override
  String get statusPooling => 'Sharing truck';

  @override
  String get statusMatched => 'Driver assigned';

  @override
  String get statusInTransit => 'On the way';

  @override
  String get statusDelivered => 'Delivered';

  @override
  String get statusCancelled => 'Cancelled';

  @override
  String get urgencyStandard => 'Normal';

  @override
  String get urgencyPriority => 'Urgent';

  @override
  String get urgencyCritical => 'Very urgent';

  @override
  String get urgencyQuestion => 'How urgent is this load?';

  @override
  String get categoryVegetables => 'Vegetables';

  @override
  String get categoryFruits => 'Fruits';

  @override
  String get categoryGrain => 'Grain';

  @override
  String get categoryDairy => 'Milk & dairy';

  @override
  String get categoryFarm => 'Farm supplies';

  @override
  String get categoryBuilding => 'Building materials';

  @override
  String get categoryPackaged => 'Packaged goods';

  @override
  String get categoryOther => 'Other';

  @override
  String get unitKilograms => 'Kilograms';

  @override
  String get unitQuintals => 'Quintals';

  @override
  String get unitTonnes => 'Tonnes';

  @override
  String get unitPackages => 'Packages';

  @override
  String get unitCubicMetres => 'Cubic metres';

  @override
  String get unitKgShort => 'kg';

  @override
  String get unitQuintalShort => 'q';

  @override
  String get unitTonneShort => 't';

  @override
  String get unitPackageShort => 'pkg';

  @override
  String get unitCubicShort => 'm³';

  @override
  String get vehicleAny => 'Any vehicle';

  @override
  String get vehicleMiniTruck => 'Mini truck';

  @override
  String get vehiclePickup => 'Pickup';

  @override
  String get vehicleTempo => 'Tempo';

  @override
  String get vehicleFiveTonne => '5-tonne truck';

  @override
  String get vehicleContainer => 'Closed container';

  @override
  String get vehicleTractor => 'Tractor + trailer';

  @override
  String get welcomeTitle => 'Move anything.\nAnywhere. Smarter.';

  @override
  String get welcomeSubtitle =>
      'An intelligent freight platform connecting businesses, farmers and independent transporters — filling the empty space on every return trip.';

  @override
  String get welcomeAccountRequired => 'ACCOUNT REQUIRED';

  @override
  String get welcomeRolePrompt => 'How will you use RaahSetu?';

  @override
  String get welcomeRoleHelp =>
      'Choose a role to enter its dashboard. You can switch anytime from Profile.';

  @override
  String get welcomeRequesterTitle => 'I need to move goods';

  @override
  String get welcomeRequesterSubtitle =>
      'Businesses, farmers, traders and warehouses post loads and compare transparent prices.';

  @override
  String get welcomeRequesterTag1 => 'Post loads';

  @override
  String get welcomeRequesterTag2 => 'Track trips';

  @override
  String get welcomeRequesterTag3 => 'Share the truck and save money';

  @override
  String get welcomePorterTitle => 'I drive a goods vehicle';

  @override
  String get welcomePorterSubtitle =>
      'Drivers fill empty truck space, carry shared loads, and earn more per trip.';

  @override
  String get welcomePorterTag1 => 'Find loads';

  @override
  String get welcomePorterTag2 => 'Plan routes';

  @override
  String get welcomePorterTag3 => 'Return cargo';

  @override
  String get welcomeContinueRequester => 'Continue as Sender';

  @override
  String get welcomeContinuePorter => 'Continue as Driver';

  @override
  String get welcomeSignIn => 'Sign in to continue';

  @override
  String get welcomePrivacy => 'Easy sign-in with your phone or email';

  @override
  String get welcomeEmptyKm => '38 km saved';

  @override
  String get welcomeSharedRoute => 'Shared truck route';

  @override
  String get signIn => 'Sign in';

  @override
  String get signInSubtitle => 'Use your email and password.';

  @override
  String get email => 'Email';

  @override
  String get password => 'Password';

  @override
  String get signInButton => 'Sign in';

  @override
  String get createAccount => 'Create account';

  @override
  String get createAccountSubtitle => 'Sign up with email and password.';

  @override
  String get passwordMin => 'Password (min 6 chars)';

  @override
  String get signUp => 'Sign up';

  @override
  String get alreadyHaveAccount => 'Already have an account? Sign in';

  @override
  String get authInvalidEmail => 'Enter a valid email address.';

  @override
  String get authPasswordRequired => 'Enter your password.';

  @override
  String get authPasswordTooShort =>
      'Use at least 6 characters for your password.';

  @override
  String get authConnectionError =>
      'Could not reach the sign-in service. Check your internet connection and try again.';

  @override
  String get authInvalidCredentials => 'Email or password is incorrect.';

  @override
  String get authConfirmEmail =>
      'Check your inbox to confirm your email, then sign in.';

  @override
  String get authRateLimit => 'Too many attempts. Wait a moment and try again.';

  @override
  String get authUnavailable =>
      'Sign-in is unavailable right now. Try again in a moment.';

  @override
  String get accountCreated =>
      'Account created. If email confirmation is enabled, confirm your email then sign in. Otherwise, continue.';

  @override
  String get completeProfile => 'Complete your profile';

  @override
  String get completeProfileSubtitle =>
      'Choose your role and tell us a bit about you.';

  @override
  String get iAmA => 'I am a';

  @override
  String get shipperRequester => 'Sender';

  @override
  String get transporterDriver => 'Driver';

  @override
  String get fullNameRequired => 'Please enter your name.';

  @override
  String get fullName => 'Full name *';

  @override
  String get phoneOptional => 'Phone (optional)';

  @override
  String get configNotReady => 'RaahSetu is not ready';

  @override
  String get configHelp =>
      'Ask your technical team to check the app settings, then install the app again.';

  @override
  String get selectLocationTitle => 'Select a location';

  @override
  String get illustrativeLocations =>
      'Locations across the Bengaluru rural belt.';

  @override
  String get searchMandiTown => 'Search mandi, town or warehouse';

  @override
  String noLocationMatches(String query) {
    return 'No location matches “$query”.';
  }

  @override
  String get chooseLocationHint => 'Choose a location';

  @override
  String get selectDate => 'Select a date';

  @override
  String stepOf(int current, int total) {
    return 'Step $current of $total';
  }

  @override
  String get pickupLocation => 'From where?';

  @override
  String get deliveryLocation => 'To where?';

  @override
  String get selectPickupLocation => 'Choose pickup place';

  @override
  String get selectDeliveryLocation => 'Choose delivery place';

  @override
  String get standard => 'Standard';

  @override
  String get shared => 'Shared';

  @override
  String get perishable => 'Spoils quickly';

  @override
  String get loadingMessage => 'Loading…';

  @override
  String get noInternetTitle => 'No internet';

  @override
  String get serverBusyTitle => 'Server busy';

  @override
  String get sessionExpiredTitle => 'Session expired';

  @override
  String get notAllowedTitle => 'Not allowed';

  @override
  String get genericErrorTitle => 'Something went wrong';

  @override
  String get locationTumakuru => 'Tumakuru';

  @override
  String get locationHoskote => 'Hoskote';

  @override
  String get locationBengaluru => 'Bengaluru';

  @override
  String get locationDevanahalli => 'Devanahalli';

  @override
  String get locationDoddaballapur => 'Doddaballapur';

  @override
  String get locationNelamangala => 'Nelamangala';

  @override
  String get locationChikkaballapur => 'Chikkaballapur';

  @override
  String get locationRamanagara => 'Ramanagara';

  @override
  String get locationJigani => 'Jigani';

  @override
  String get locationWhitefield => 'Whitefield';

  @override
  String get locationPeenya => 'Peenya';

  @override
  String get locationBidadi => 'Bidadi';

  @override
  String get locationMagadi => 'Magadi';

  @override
  String get introSendLoad => 'Send a load';

  @override
  String get introDriverAccepts => 'Driver accepts';

  @override
  String get introTrack => 'Track the truck';

  @override
  String get introSkip => 'Skip';

  @override
  String get introNext => 'Next';

  @override
  String get introStart => 'Start';

  @override
  String get splashTagline =>
      'Connecting Every Load.\nCompleting Every Journey.';

  @override
  String get welcomeEmptyKmAvoided => '38 empty km avoided';

  @override
  String get authErrorGeneric =>
      'Could not sign in. Check your details and try again.';

  @override
  String get authErrorSignUp =>
      'Could not create the account. Check your details and try again.';

  @override
  String get routeNotFoundTitle => 'This road leads nowhere';

  @override
  String routeNotFoundMessage(String path) {
    return 'The app could not find “$path”.';
  }

  @override
  String get goHome => 'Go to app home';

  @override
  String get signOut => 'Sign out';

  @override
  String get notProvided => 'Not provided';

  @override
  String get notSet => 'Not set';

  @override
  String get personalInformation => 'Personal Information';

  @override
  String get trips => 'Trips';

  @override
  String get totalTrips => 'Total trips';

  @override
  String get active => 'Active';

  @override
  String get account => 'Account';

  @override
  String get security => 'Security';

  @override
  String get termsConditions => 'Terms & Conditions';

  @override
  String get securityComingSoon => 'Security settings coming soon.';

  @override
  String get termsComingSoon => 'Terms & Conditions coming soon.';

  @override
  String get appTagline => 'Freight that finds its way';

  @override
  String get configNotConfigured => 'RaahSetu is not configured';

  @override
  String get configSteps =>
      'Copy env.example.json to env.json, set SUPABASE_URL and SUPABASE_ANON_KEY, then rebuild with --dart-define-from-file=env.json. Use only the anon or publishable key; never a service_role key.';

  @override
  String get porterHome_dashboardRefreshed => 'Dashboard refreshed.';

  @override
  String porterHome_refreshFailed(String error) {
    return 'Refresh failed: $error';
  }

  @override
  String get porterHome_liveDataUnavailable => 'Live data unavailable';

  @override
  String get porterHome_helloPorter => 'Hello, Driver';

  @override
  String get porterHome_rolePorter => 'Driver';

  @override
  String get porterHome_readyForTrips => 'Ready for trips';

  @override
  String get porterHome_notifications => 'Notifications';

  @override
  String get porterHome_earningsToday => 'Earnings today';

  @override
  String get porterHome_completedTrips => 'Completed trips';

  @override
  String get porterHome_utilisation => 'Utilisation';

  @override
  String get porterHome_upcomingTrips => 'Upcoming trips';

  @override
  String get porterHome_upcomingTripsSubtitle =>
      'Trips assigned and in progress.';

  @override
  String get porterHome_viewAll => 'View all';

  @override
  String get porterHome_noUpcomingTrips => 'No upcoming trips';

  @override
  String get porterHome_noUpcomingTripsMessage =>
      'Trips will appear here once you accept assignments.';

  @override
  String get porterHome_availableLoads => 'Available loads';

  @override
  String get porterHome_availableLoadsSubtitle =>
      'Loads posted by senders looking for drivers.';

  @override
  String get porterHome_noAvailableLoads => 'No available loads';

  @override
  String get porterHome_noAvailableLoadsMessage =>
      'Loads matching your route will appear here.';

  @override
  String get porterHome_liveDataTitle => 'Live data';

  @override
  String get porterHome_liveDataMessage =>
      'Load and trip data is loaded from the backend API. Values are live.';

  @override
  String get porterHome_acceptShipment => 'Accept shipment';

  @override
  String porterHome_acceptShipmentMessage(
    String goodsType,
    String pickup,
    String destination,
  ) {
    return 'Accept this shipment: $goodsType from $pickup to $destination?';
  }

  @override
  String get porterHome_accept => 'Accept';

  @override
  String get porterHome_shipmentAccepted => 'Shipment accepted.';

  @override
  String porterHome_acceptShipmentFailed(Object error) {
    return 'Could not accept shipment: $error';
  }

  @override
  String porterHome_completedCount(int count) {
    return '$count completed';
  }

  @override
  String get porterHome_yourJourneyToday => 'Your journey today';

  @override
  String get porterHome_earnByMovingLoads =>
      'Earn by moving loads along your route.';

  @override
  String get porterHome_startNewTrip => 'Start New Trip';

  @override
  String get porterHome_viewAllTrips => 'View all trips';

  @override
  String porterHome_tripStatus(String status) {
    return 'Status: $status';
  }

  @override
  String porterHome_loadSummary(String goodsType, int quantity) {
    return 'Load: $goodsType ($quantity kg)';
  }

  @override
  String get porterHome_details => 'Details';

  @override
  String get porterHome_returnLoads => 'Return loads';

  @override
  String get porterHome_earnings => 'Earnings';

  @override
  String get porterHome_returnMatchingNotConnected =>
      'Return-load matching is not connected to live shipment data.';

  @override
  String get porterHome_scanningReverseCorridor =>
      'Checking loads for your return trip…';

  @override
  String get porterHome_findReturnCargo => 'Find Return Cargo';

  @override
  String get porterHome_noReturnLoadsFound => 'No return loads found.';

  @override
  String porterHome_returnMatchingUnavailable(Object error) {
    return 'Return-load matching is unavailable: $error';
  }

  @override
  String porterHome_returnLoadAttached(String cargoName, String earnings) {
    return '$cargoName added • +$earnings estimated.';
  }

  @override
  String get porterHome_capacityCheck => 'Capacity check';

  @override
  String porterHome_capacityCheckMessage(
    String cargoName,
    String weight,
    String volume,
    String compatibility,
  ) {
    return '$cargoName needs $weight and $volume. $compatibility. Attach a smaller return load or change the vehicle in Journey Setup.';
  }

  @override
  String get porterHome_understood => 'Understood';

  @override
  String get porterHome_fillTheHomeLeg => 'Fill the home leg';

  @override
  String porterHome_reverseCorridorScan(String from, String to) {
    return '$from → $to • return trip check';
  }

  @override
  String get porterHome_autopilot => 'Autopilot';

  @override
  String get porterHome_noActiveTrip => 'No active trip';

  @override
  String get porterHome_noActiveTripMessage =>
      'You can reserve return cargo now. Projected earnings use the return loads alone until a trip is created.';

  @override
  String get porterHome_planAJourney => 'Plan a journey';

  @override
  String get porterHome_markerDrop => 'Drop';

  @override
  String get porterHome_markerHome => 'Home';

  @override
  String get porterHome_projectedTourEarnings => 'Projected tour earnings';

  @override
  String porterHome_attachedCount(int count) {
    return '$count attached';
  }

  @override
  String porterHome_earningsBreakdown(
    String tripEarnings,
    String returnEarnings,
  ) {
    return '$tripEarnings trip + $returnEarnings return load';
  }

  @override
  String get porterHome_attachedReturnCargo => 'Attached return cargo';

  @override
  String porterHome_cargoRoute(String cargoName, String route) {
    return '$cargoName • $route';
  }

  @override
  String get porterHome_returnOpportunities => 'Return opportunities';

  @override
  String porterHome_returnOpportunitiesSubtitle(int openCount) {
    return '$openCount open • capacity checked against your vehicle';
  }

  @override
  String get porterHome_homeLegFull => 'Home leg is full';

  @override
  String get porterHome_homeLegFullMessage =>
      'All return loads are added. Check earnings or open route control.';

  @override
  String get porterHome_reviewRouteControl => 'Review route control';

  @override
  String get porterHome_viewEarnings => 'View earnings';

  @override
  String get porterHome_returnMatchesMock =>
      'Return-load matches are mock suggestions. Attaching cargo updates the shared trip earnings projection but does not create a real booking.';

  @override
  String porterHome_extraDistanceTime(int extraKm, int extraMin) {
    return '+$extraKm km • +$extraMin min';
  }

  @override
  String get porterHome_attachedToThisTour => 'Attached to this tour';

  @override
  String get porterHome_attachReturnLoad => 'Attach return load';

  @override
  String get porterHome_whyItDoesNotFit => 'Why it does not fit';

  @override
  String get porterHome_deviationAlert => 'Route alert';

  @override
  String get porterHome_tripNotFound => 'Trip not found';

  @override
  String get porterHome_tripNotFoundMessage =>
      'Route alerts need an active trip. Return to Trips to choose one.';

  @override
  String get porterHome_driverDeviationAlert =>
      'You went off the planned route';

  @override
  String get porterHome_tripDetails => 'Trip details';

  @override
  String get porterHome_driverOffRoute => 'You are off the planned route';

  @override
  String get porterHome_deviationDetectedMessage =>
      'Route change detected. Extra distance and time are estimates.';

  @override
  String get porterHome_assignedDriver => 'Your trip';

  @override
  String porterHome_tripStatusLine(String route, String status) {
    return '$route • $status';
  }

  @override
  String get porterHome_reportedReason => 'Reported reason';

  @override
  String get porterHome_reportedReasonSubtitle =>
      'Used in the trip route review';

  @override
  String get porterHome_reasonTraffic => 'Traffic';

  @override
  String get porterHome_reasonRoadClosure => 'Road closure';

  @override
  String get porterHome_reasonDriverError => 'Wrong turn';

  @override
  String get porterHome_reasonUnknown => 'Other';

  @override
  String get porterHome_deviationBannerMessage =>
      'You can get back to the planned route or take the new route. Taking the new route updates your trip distance and time estimate.';

  @override
  String get porterHome_instructDriverToReturn => 'Get back to the route';

  @override
  String get porterHome_recordingDetour => 'Saving new route...';

  @override
  String get porterHome_acceptDetour => 'Take the new route';

  @override
  String get porterHome_alertSentToDriver =>
      'Update ready to share with sender.';

  @override
  String get porterHome_sendAlertToDriver => 'Tell the sender about the delay';

  @override
  String get porterHome_deviationHandled => 'Route updated';

  @override
  String get porterHome_deviationHandledMessage =>
      'Your trip distance and time estimate have been updated. Open route view to check the new plan.';

  @override
  String get porterHome_openRouteControl => 'Open route view';

  @override
  String get porterHome_backToTrip => 'Back to trip';

  @override
  String get porterHome_noLiveTracking =>
      'Live GPS tracking is not connected yet.';

  @override
  String porterHome_updateRouteFailed(String error) {
    return 'Could not update route: $error';
  }

  @override
  String porterHome_detourAccepted(String route) {
    return 'New route saved for $route.';
  }

  @override
  String get porterHome_navigationNotConnected =>
      'Live GPS navigation is not connected yet. Follow road signs or the map.';

  @override
  String get porterHome_shipmentHidden => 'Shipment hidden for this session.';

  @override
  String get porterHome_undo => 'Undo';

  @override
  String get porterHome_loadBoardRefreshed => 'Load board refreshed.';

  @override
  String get porterHome_loadBoard => 'Load board';

  @override
  String get porterHome_findLoads => 'Find loads';

  @override
  String porterHome_availableLoadsCount(int count, int total) {
    return '$count of $total available loads';
  }

  @override
  String get porterHome_youArePaused => 'You are paused';

  @override
  String get porterHome_youArePausedMessage =>
      'Existing trips continue, but new requests will not be suggested. Turn availability back on from your profile or dashboard.';

  @override
  String get porterHome_searchCargoOrLocation => 'Search cargo or location';

  @override
  String get porterHome_feedEmpty => 'Your feed is empty';

  @override
  String get porterHome_noLoadsMatchFilters => 'No loads match these filters';

  @override
  String get porterHome_feedEmptyMessage =>
      'No available loads at this time. Check back later.';

  @override
  String get porterHome_clearSearchToWiden =>
      'Clear the search to widen the results.';

  @override
  String get porterHome_refreshLoadBoard => 'Refresh load board';

  @override
  String get porterHome_clearFilters => 'Clear filters';

  @override
  String porterHome_quantityKg(int quantity) {
    return '$quantity kg';
  }

  @override
  String get porterHome_notForMe => 'Not for me';

  @override
  String get porterHome_routeOptimizationNotConnected =>
      'Automatic route planning is not connected yet.';

  @override
  String get porterHome_tripsRefreshed => 'Trips refreshed.';

  @override
  String get porterHome_porterWorkspace => 'Driver workspace';

  @override
  String get porterHome_myTrips => 'My trips';

  @override
  String porterHome_tripsSummary(int active, int completed, int total) {
    return '$active active • $completed completed • $total total';
  }

  @override
  String get porterHome_filterAll => 'All';

  @override
  String get porterHome_filterActive => 'Active';

  @override
  String get porterHome_filterCompleted => 'Completed';

  @override
  String get porterHome_filterCancelled => 'Cancelled';

  @override
  String get porterHome_noTripsYet => 'No trips yet';

  @override
  String get porterHome_nothingInFilter => 'Nothing in this filter';

  @override
  String get porterHome_acceptLoadToCreateTrip =>
      'Accept a load to create your first trip.';

  @override
  String get porterHome_chooseAnotherFilter =>
      'Choose another filter to see trips.';

  @override
  String get porterHome_showAll => 'Show all';

  @override
  String get porterHome_corridorTip =>
      'Carry up to three loads on the same route to earn more on one trip.';

  @override
  String get porterHome_optimise => 'Plan route';

  @override
  String get porterHome_statusProposed => 'Proposed';

  @override
  String get porterHome_statusAccepted => 'Accepted';

  @override
  String get porterHome_statusInProgress => 'In progress';

  @override
  String get porterHome_statusCompleted => 'Completed';

  @override
  String get porterHome_statusCancelled => 'Cancelled';

  @override
  String porterHome_distanceKm(String distance) {
    return '$distance km';
  }

  @override
  String porterHome_weightKg(int weight) {
    return '$weight kg';
  }

  @override
  String get porterHome_routePlanning => 'Route planning';

  @override
  String get porterHome_routeOptimizationNotConnectedYet =>
      'Automatic route planning is not connected yet.';

  @override
  String get porterHome_browseLiveShipments => 'Browse live shipments';

  @override
  String get porterTrips_periodThisWeek => 'This week';

  @override
  String get porterTrips_periodThisMonth => 'This month';

  @override
  String get porterTrips_demoStatementMessage => 'Statement prepared.';

  @override
  String get porterTrips_payoutSettings => 'Payout settings';

  @override
  String get porterTrips_payoutSettingsDemoNote =>
      'Payouts are settled weekly. Bank and UPI details are kept safe.';

  @override
  String get porterTrips_bankAccountDemo => 'Bank account •••• 4821';

  @override
  String get porterTrips_weeklySettlementIllustrative => 'Weekly settlement';

  @override
  String get porterTrips_upiDemo => 'UPI • mohan@raahsetu';

  @override
  String get porterTrips_instantPayoutFuture =>
      'Instant payout in a future release';

  @override
  String get porterTrips_payoutSettingsReadOnly =>
      'Payout settings cannot be edited right now.';

  @override
  String get porterTrips_porterWorkspace => 'Driver workspace';

  @override
  String get porterTrips_earningsTitle => 'Earnings';

  @override
  String get porterTrips_earningsSubtitle =>
      'Your earnings, route savings, and return-load income.';

  @override
  String get porterTrips_thisWeekEarnings => 'This week’s earnings';

  @override
  String get porterTrips_thisMonthEarnings => 'This month’s earnings';

  @override
  String porterTrips_tripsCount(int count) {
    return '$count trips';
  }

  @override
  String porterTrips_grossPayoutSummary(String average) {
    return 'Estimated total • $average average per trip';
  }

  @override
  String porterTrips_vsPreviousPeriod(String period) {
    return '+12.4% vs previous $period';
  }

  @override
  String get porterTrips_demoCurrency => 'Currency ₹';

  @override
  String get porterTrips_today => 'Today';

  @override
  String get porterTrips_illustrativePayout => 'Estimated payout';

  @override
  String get porterTrips_totalTrips => 'Total trips';

  @override
  String get porterTrips_avgPerTrip => 'Avg / trip';

  @override
  String get porterTrips_returnLoads => 'Return loads';

  @override
  String get porterTrips_bonus => 'Bonus';

  @override
  String get porterTrips_dailyPayouts => 'Daily payouts';

  @override
  String get porterTrips_weeklyPayouts => 'Weekly payouts';

  @override
  String get porterTrips_tapBarHint => 'Tap a bar label to compare the period';

  @override
  String get porterTrips_earningsTrend => 'Earnings trend';

  @override
  String get porterTrips_whereItComesFrom => 'Where it comes from';

  @override
  String get porterTrips_demoSplitSubtitle => 'How your trip earnings add up';

  @override
  String get porterTrips_totalLabel => 'total';

  @override
  String get porterTrips_efficiencyTitle => 'Efficiency & return-load impact';

  @override
  String get porterTrips_efficiencySubtitle =>
      'Truck space used and empty kilometres saved';

  @override
  String get porterTrips_vehicleCapacityUtilisation =>
      'Vehicle capacity utilisation';

  @override
  String porterTrips_bookedOfCapacity(String booked, String capacity) {
    return '$booked booked of $capacity capacity';
  }

  @override
  String get porterTrips_loadedDistance => 'Loaded distance';

  @override
  String get porterTrips_loadedDistanceHelper =>
      '1,020 of 1,500 km carried cargo';

  @override
  String get porterTrips_emptyDistance => 'Empty distance';

  @override
  String get porterTrips_emptyDistanceHelper =>
      '480 km ran empty before return loads';

  @override
  String get porterTrips_withVsWithoutTitle => 'With vs without return loads';

  @override
  String get porterTrips_outboundOnly => 'Outbound only';

  @override
  String get porterTrips_withReturnCargo => 'With return cargo';

  @override
  String porterTrips_projectedGain(String gain, String period, int km) {
    return 'Projected gain $gain per $period • $km empty km avoided';
  }

  @override
  String get porterTrips_downloadStatementDemo => 'Download statement';

  @override
  String get porterTrips_preparing => 'Preparing…';

  @override
  String get porterTrips_recentCompletedTrips => 'Recent completed trips';

  @override
  String get porterTrips_recentCompletedSubtitle =>
      'From your real completed trip history';

  @override
  String get porterTrips_viewAll => 'View all';

  @override
  String get porterTrips_noCompletedTrips => 'No completed trips yet';

  @override
  String get porterTrips_noCompletedTripsMessage =>
      'Finish a trip to see settlement history, route earnings and return-load gains here.';

  @override
  String porterTrips_completedOn(String date) {
    return 'Completed $date';
  }

  @override
  String get porterTrips_demoDisclaimer =>
      'Earnings and distances are estimates based on your trips.';

  @override
  String get porterTrips_tripPayouts => 'Trip payouts';

  @override
  String get porterTrips_returnLoadsSegment => 'Return loads';

  @override
  String get porterTrips_bonuses => 'Bonuses';

  @override
  String get porterTrips_earningsRefreshed => 'Earnings refreshed.';

  @override
  String get porterTrips_week => 'week';

  @override
  String get porterTrips_month => 'month';

  @override
  String get porterTrips_tripDetailsTitle => 'Trip details';

  @override
  String porterTrips_selfHealingUnavailable(String error) {
    return 'Self-healing is unavailable: $error';
  }

  @override
  String get porterTrips_cannotReoptimise => 'This trip cannot be re-ordered.';

  @override
  String porterTrips_stopsResequenced(String duration) {
    return 'Remaining stops re-sequenced • $duration total.';
  }

  @override
  String porterTrips_cancelTripTitle(String tripId) {
    return 'Cancel $tripId?';
  }

  @override
  String get porterTrips_cancelTripMessage =>
      'The trip will stop and its shipments return to the open freight feed.';

  @override
  String get porterTrips_cancelTripConfirm => 'Cancel trip';

  @override
  String get porterTrips_keepTrip => 'Keep trip';

  @override
  String get porterTrips_tripCancelled => 'Trip cancelled.';

  @override
  String porterTrips_couldNotCancelTrip(String error) {
    return 'Could not cancel trip: $error';
  }

  @override
  String get porterTrips_tripNotFound => 'Trip not found';

  @override
  String get porterTrips_tripNotFoundMessage =>
      'This trip could not be found. Return to Trips to choose another.';

  @override
  String get porterTrips_copyTripId => 'Copy trip ID';

  @override
  String porterTrips_tripIdCopied(String tripId) {
    return '$tripId copied.';
  }

  @override
  String get porterTrips_tripActions => 'Trip actions';

  @override
  String get porterTrips_routeControl => 'Route control';

  @override
  String get porterTrips_simulateDeviation => 'Report route change';

  @override
  String porterTrips_vehicleCargoSummary(
    String vehicle,
    String vehicleNumber,
    int count,
  ) {
    return '$vehicle • $vehicleNumber • $count cargo';
  }

  @override
  String get porterTrips_routeNeedsSelfHealing => 'Route needs self-healing';

  @override
  String get porterTrips_routeNeedsSelfHealingMessage =>
      'Cargo changed after a cancellation. Re-sequence the remaining stops while keeping completed stops fixed.';

  @override
  String get porterTrips_reoptimiseNow => 'Update stops now';

  @override
  String get porterTrips_earningsLabel => 'Earnings';

  @override
  String get porterTrips_illustrative => 'Estimated';

  @override
  String get porterTrips_distanceLabel => 'Distance';

  @override
  String get porterTrips_cargoLabel => 'Cargo';

  @override
  String get porterTrips_vehicleFill => 'Vehicle fill';

  @override
  String get porterTrips_weightUtilisation => 'Weight utilisation';

  @override
  String porterTrips_weightUtilisationHelper(int percent) {
    return '$percent% of truck weight limit';
  }

  @override
  String get porterTrips_volumeUtilisation => 'Volume utilisation';

  @override
  String porterTrips_volumeUtilisationHelper(int percent) {
    return '$percent% of cargo body volume';
  }

  @override
  String porterTrips_departureSummary(String departure, String duration) {
    return 'Departure $departure • $duration';
  }

  @override
  String get porterTrips_stopSequence => 'Stop sequence';

  @override
  String get porterTrips_stopSequenceSubtitle => 'Pick-ups before drop-offs';

  @override
  String get porterTrips_illustrativeStop => 'Planned stop';

  @override
  String porterTrips_stopCode(int sequence) {
    return 'S$sequence';
  }

  @override
  String get porterTrips_cargoOnThisTrip => 'Cargo on this trip';

  @override
  String get porterTrips_cargoListComingSoon =>
      'Cargo list from API coming soon';

  @override
  String get porterTrips_noCargoAttached => 'No cargo attached';

  @override
  String get porterTrips_noCargoAttachedMessage =>
      'Cargo detail from the API backend is not yet available. Connect the backend to see shipments linked to this trip.';

  @override
  String get porterTrips_openDynamicRouteControl =>
      'Open dynamic route control';

  @override
  String get porterTrips_deviation => 'Route change';

  @override
  String get porterTrips_selfHealRemainingStops => 'Self-heal remaining stops';

  @override
  String get porterTrips_cancelThisTrip => 'Cancel this trip';

  @override
  String get porterTrips_viewReturnLoads => 'View return loads';

  @override
  String get porterTrips_journeySetupTitle => 'Journey setup';

  @override
  String porterTrips_enterField(String label) {
    return 'Enter $label';
  }

  @override
  String porterTrips_enterValidField(String label) {
    return 'Enter a valid $label';
  }

  @override
  String get porterTrips_chooseStartAndDestination =>
      'Choose both a start and destination.';

  @override
  String get porterTrips_startDestinationDifferent =>
      'Start and destination must be different towns.';

  @override
  String porterTrips_journeySaved(String distance) {
    return 'Journey saved • $distance km direct.';
  }

  @override
  String porterTrips_couldNotSaveVehicleDetails(String error) {
    return 'Could not save vehicle details: $error';
  }

  @override
  String get porterTrips_journeyReset => 'Journey form reset.';

  @override
  String get porterTrips_planDrivesOptimiser => 'This plan helps match loads';

  @override
  String get porterTrips_planDrivesOptimiserMessage =>
      'Your route, start time, truck size, and extra distance limit are used to find loads along your way.';

  @override
  String get porterTrips_corridor => 'Route';

  @override
  String get porterTrips_corridorSubtitle =>
      'Where the journey starts and ends';

  @override
  String get porterTrips_startLocation => 'Start location';

  @override
  String get porterTrips_selectJourneyStart => 'Select journey start';

  @override
  String get porterTrips_destination => 'Destination';

  @override
  String get porterTrips_selectJourneyDestination =>
      'Select journey destination';

  @override
  String porterTrips_directDistanceKm(String distance) {
    return '$distance km direct';
  }

  @override
  String get porterTrips_departure => 'Departure';

  @override
  String get porterTrips_departureSubtitle =>
      'Pickup windows are checked against this time';

  @override
  String get porterTrips_departureDate => 'Departure date';

  @override
  String get porterTrips_departureTime => 'Departure time';

  @override
  String get porterTrips_vehicleAndLimits => 'Vehicle & limits';

  @override
  String get porterTrips_vehicleAndLimitsSubtitle =>
      'Used for capacity and detour screening';

  @override
  String get porterTrips_vehicleType => 'Vehicle type';

  @override
  String porterTrips_vehicleTypeOption(String label, String capacity) {
    return '$label • $capacity kg';
  }

  @override
  String get porterTrips_registrationNumber => 'Registration number';

  @override
  String get porterTrips_enterRegistrationNumber =>
      'Enter a registration number';

  @override
  String get porterTrips_capacityKg => 'Capacity (kg)';

  @override
  String get porterTrips_capacityM3 => 'Capacity (m³)';

  @override
  String get porterTrips_capacityInKg => 'capacity in kg';

  @override
  String get porterTrips_capacityInM3 => 'capacity in m³';

  @override
  String get porterTrips_fuelType => 'Fuel type';

  @override
  String get porterTrips_fuelDiesel => 'Diesel';

  @override
  String get porterTrips_fuelPetrol => 'Petrol';

  @override
  String get porterTrips_fuelCng => 'CNG';

  @override
  String get porterTrips_fuelElectric => 'Electric';

  @override
  String get porterTrips_maximumDetour => 'Maximum detour';

  @override
  String porterTrips_detourKm(int km) {
    return '$km km';
  }

  @override
  String get porterTrips_detourHelper =>
      'Loads that add more than this distance are skipped.';

  @override
  String get porterTrips_routePreference => 'Route preference';

  @override
  String get porterTrips_fastestRoute => 'Fastest route';

  @override
  String get porterTrips_highwayPreferred => 'Highway preferred';

  @override
  String get porterTrips_avoidCityCentre => 'Avoid city centre';

  @override
  String porterTrips_preferredRouteDemo(String preference) {
    return '$preference';
  }

  @override
  String get porterTrips_journeyTimeBudget => 'Journey-time budget';

  @override
  String get porterTrips_directRoadDistance => 'Direct road distance';

  @override
  String get porterTrips_directEta => 'Direct ETA';

  @override
  String get porterTrips_maxRouteDuration => 'Max route duration';

  @override
  String get porterTrips_journeyTimeBudgetHelper =>
      'Maximum trip time is 1.5x the direct travel time.';

  @override
  String get porterTrips_resetToDemoCorridor => 'Reset to default';

  @override
  String get porterTrips_saveAndRunOptimiser => 'Save & find loads';

  @override
  String get porterTrips_saving => 'Saving…';

  @override
  String get porterTrips_roadBlockage => 'Road blockage';

  @override
  String get porterTrips_driverFailure => 'Driver failure';

  @override
  String get porterTrips_bridgeCollapse => 'Bridge collapse';

  @override
  String get porterTrips_roadBlockageMessage =>
      'A tree fall and road work closed the Doddaballapur cross-road. The route goes via Nelamangala.';

  @override
  String get porterTrips_driverFailureMessage =>
      'The driver reported a vehicle issue near Nelamangala. A handover and new route are needed.';

  @override
  String get porterTrips_bridgeCollapseMessage =>
      'A culvert on the route is closed. The only detour adds more time than the trip limit allows.';

  @override
  String porterTrips_alternativeRouteConfirmedSnack(String km, int min) {
    return 'Alternative route confirmed • +$km km, +$min min.';
  }

  @override
  String porterTrips_couldNotUpdateRoute(String error) {
    return 'Could not update route: $error';
  }

  @override
  String get porterTrips_liveRouteMonitoringNotConnected =>
      'Live route monitoring is not connected.';

  @override
  String get porterTrips_routeControlTitle => 'Dynamic route control';

  @override
  String get porterTrips_routeControlTripNotFoundMessage =>
      'Route control needs an active trip.';

  @override
  String porterTrips_tripSummary(
    String tripId,
    String vehicleNumber,
    String duration,
  ) {
    return '$tripId • $vehicleNumber • $duration';
  }

  @override
  String get porterTrips_rerouted => 'Rerouted';

  @override
  String get porterTrips_incident => 'Incident';

  @override
  String get porterTrips_monitoring => 'Monitoring';

  @override
  String get porterTrips_corridorMonitoringOn => 'Route monitoring is on';

  @override
  String get porterTrips_corridorMonitoringMessage =>
      'Check how a road blockage, vehicle issue, or closed bridge affects your trip.';

  @override
  String get porterTrips_simulateAnIncident => 'Simulate an incident';

  @override
  String get porterTrips_simulateIncidentSubtitle =>
      'Both scenarios update the shared trip state';

  @override
  String porterTrips_incidentAlternative(String km, int min) {
    return '+$km km • +$min min alternative';
  }

  @override
  String get porterTrips_openDriverDeviationAlert => 'Open driver route alert';

  @override
  String porterTrips_incidentDetected(String label) {
    return '$label detected';
  }

  @override
  String get porterTrips_impactIfRerouted => 'Impact if rerouted';

  @override
  String get porterTrips_impactDistance => 'Distance';

  @override
  String get porterTrips_impactDuration => 'Duration';

  @override
  String get porterTrips_impactTimeBudget => 'Time budget';

  @override
  String porterTrips_impactDistanceHelper(String km) {
    return '+$km km';
  }

  @override
  String porterTrips_impactDurationHelper(int min) {
    return '+$min min';
  }

  @override
  String get porterTrips_timeBudgetHelper => '1.5 x direct ETA';

  @override
  String porterTrips_alternativeRouteSummary(String start, String end) {
    return 'Alternative: $start → Nelamangala → Doddaballapur → $end. Delivery windows are rechecked before confirmation.';
  }

  @override
  String get porterTrips_noFeasibleRouteFound => 'No feasible route found';

  @override
  String porterTrips_noFeasibleRouteMessage(String newDuration, String budget) {
    return 'The alternative takes $newDuration, which exceeds the $budget journey-time budget (1.5 x direct ETA). Delivery deadlines can no longer all be met, so RaahSetu refuses the plan instead of silently accepting it. Keep the current route and reschedule the affected stops.';
  }

  @override
  String get porterTrips_keepCurrentRoute => 'Keep current route';

  @override
  String get porterTrips_keepCurrent => 'Keep current';

  @override
  String get porterTrips_acceptAlternative => 'Accept alternative';

  @override
  String get porterTrips_applying => 'Applying…';

  @override
  String get porterTrips_detourIllustrativeNote =>
      'The dashed line shows the proposed detour.';

  @override
  String get porterTrips_alternativeRouteConfirmedTitle =>
      'Alternative route confirmed';

  @override
  String porterTrips_alternativeRouteConfirmedMessage(
    String tripId,
    String distance,
    String duration,
  ) {
    return '$tripId now uses the new route. Distance: $distance km • $duration.';
  }

  @override
  String get porterTrips_resetScenario => 'Reset scenario';

  @override
  String get porterTrips_deviationAlert => 'Route alert';

  @override
  String get porterTrips_backToTripDetails => 'Back to trip details';

  @override
  String get porterTrips_routeControlDemoNote =>
      'Live road traffic monitoring is not connected yet.';

  @override
  String porterTrips_cargoCountChip(int count) {
    return '$count cargo';
  }

  @override
  String porterTrips_returnBonusChip(String amount) {
    return '+$amount return';
  }

  @override
  String get postReqTitle => 'Post freight request';

  @override
  String get postReqStepCargo => 'Cargo details';

  @override
  String get postReqStepRoute => 'Route & schedule';

  @override
  String get postReqStepPreferences => 'Preferences';

  @override
  String get postReqStepReview => 'Review & publish';

  @override
  String get postReqPublishing => 'Publishing request…';

  @override
  String get postReqPublishingSubtitle =>
      'Sending your load to nearby drivers.';

  @override
  String get postReqShipmentPublished => 'Shipment published.';

  @override
  String get postReqTermsRequired =>
      'Please accept the price notice before sending.';

  @override
  String get postReqDiscardTitle => 'Discard this request?';

  @override
  String get postReqDiscardMessage =>
      'Your draft is kept only on this screen. Leaving now will clear the details you entered.';

  @override
  String get postReqDiscardConfirm => 'Discard draft';

  @override
  String get postReqKeepEditing => 'Keep editing';

  @override
  String get postReqPickupRequired => 'Choose a pickup location to continue.';

  @override
  String get postReqDeliveryRequired =>
      'Choose a delivery location to continue.';

  @override
  String get postReqSameLocation =>
      'Pickup and delivery must be different locations.';

  @override
  String get postReqDistanceInvalid =>
      'A valid route distance could not be estimated.';

  @override
  String get postReqPickupPast => 'Pickup date cannot be in the past.';

  @override
  String get postReqDeadlineAfterPickup =>
      'Delivery deadline must be after the pickup date.';

  @override
  String get postReqCargoCardTitle => 'What are you moving?';

  @override
  String get postReqCargoCardSubtitle =>
      'Basic cargo details help match the right vehicle.';

  @override
  String get postReqCargoNameLabel => 'Cargo name';

  @override
  String get postReqCargoNameHint => 'e.g. Tomato crates, machine parts';

  @override
  String get postReqCargoNameRequired => 'Enter a cargo name.';

  @override
  String get postReqCargoNameMin => 'Use at least 3 characters.';

  @override
  String get postReqCargoCategoryLabel => 'Cargo category';

  @override
  String get postReqCategoryAgricultural => 'Agricultural produce';

  @override
  String get postReqCategoryRawMaterial => 'Raw materials';

  @override
  String get postReqCategoryIndustrial => 'Industrial goods';

  @override
  String get postReqCategoryFertiliser => 'Fertilisers & seeds';

  @override
  String get postReqCategoryConstruction => 'Construction materials';

  @override
  String get postReqCategoryPackaged => 'Packaged goods';

  @override
  String get postReqCategoryConsumer => 'Consumer products';

  @override
  String get postReqCategoryOther => 'Other';

  @override
  String get postReqQuantityLabel => 'How much?';

  @override
  String get postReqQuantityInvalid => 'Enter a quantity above 0.';

  @override
  String get postReqUnitLabel => 'Unit';

  @override
  String get postReqTotalWeightLabel => 'Total weight';

  @override
  String get postReqWeightInvalid => 'Weight must be above 0 kg.';

  @override
  String get postReqWeightLimit => 'Maximum load weight is 15,000 kg.';

  @override
  String get postReqVolumeLabel => 'Volume';

  @override
  String get postReqVolumeInvalid => 'Volume must be above 0.';

  @override
  String get postReqSpecialHandlingLabel => 'Special handling (optional)';

  @override
  String get postReqSpecialHandlingHint => 'e.g. Keep dry, stackable, fragile';

  @override
  String get postReqPerishableCardTitle => 'Perishability & urgency';

  @override
  String get postReqPerishableCardSubtitle =>
      'Helps drivers prioritise loads that spoil quickly.';

  @override
  String get postReqPerishableCargo => 'Spoils quickly';

  @override
  String get postReqPerishableCargoSubtitle =>
      'Adds harvest and shelf-life details.';

  @override
  String get postReqHarvestLabel => 'Harvest / packing time';

  @override
  String get postReqHarvestHint => 'e.g. Packed today at 6 AM';

  @override
  String get postReqShelfLifeLabel => 'Shelf life';

  @override
  String get postReqShelfLifeInvalid => 'Enter shelf life.';

  @override
  String get postReqMaxTransitLabel => 'Max transit';

  @override
  String get postReqMaxTransitInvalid => 'Enter max transit.';

  @override
  String get postReqHoursShort => 'hrs';

  @override
  String get postReqUrgencyStandard => 'Standard';

  @override
  String get postReqUrgencyPriority => 'Priority';

  @override
  String get postReqUrgencyCritical => 'Critical';

  @override
  String get postReqCargoInfoBanner =>
      'Weight and size help match your load to the right truck.';

  @override
  String get postReqRouteCheckTitle => 'Check the route details';

  @override
  String get postReqPickupDeliveryTitle => 'Pickup & delivery';

  @override
  String get postReqPickupDeliverySubtitle => 'Choose two different places.';

  @override
  String get postReqPickupLocationLabel => 'Pickup location';

  @override
  String get postReqPickupLocationPicker => 'Select pickup location';

  @override
  String get postReqDeliveryLocationLabel => 'Delivery location';

  @override
  String get postReqDeliveryLocationPicker => 'Select delivery location';

  @override
  String postReqDistanceChip(int distance) {
    return '$distance km road distance';
  }

  @override
  String get postReqMapEmpty => 'Choose both places to see the route.';

  @override
  String get postReqScheduleTitle => 'When should it move?';

  @override
  String get postReqScheduleSubtitle =>
      'You can change the date and time later.';

  @override
  String get postReqPickupDateLabel => 'Pickup date';

  @override
  String get postReqPreferredWindow => 'Preferred pickup window';

  @override
  String get postReqWindowEarly => '7:00 AM – 10:00 AM';

  @override
  String get postReqWindowMorning => '9:00 AM – 12:00 PM';

  @override
  String get postReqWindowAfternoon => '12:00 PM – 3:00 PM';

  @override
  String get postReqWindowEvening => '3:00 PM – 6:00 PM';

  @override
  String get postReqDeliveryDeadlineLabel => 'Delivery deadline';

  @override
  String get postReqDeadlineNote =>
      'Deadline is set to 6:00 PM on the chosen day.';

  @override
  String get postReqFlexiblePickup => 'Flexible pickup';

  @override
  String get postReqFlexiblePickupSubtitle =>
      'Allow the driver to arrive within this time window.';

  @override
  String get postReqMaxWaiting => 'Maximum waiting time';

  @override
  String postReqWaitHours(int hours) {
    return '$hours hrs';
  }

  @override
  String get postReqRouteInfoBanner =>
      'Road distances are estimated between towns.';

  @override
  String get postReqVehicleCardTitle => 'Vehicle & instructions';

  @override
  String get postReqVehicleCardSubtitle =>
      'Optional preferences for the transporter.';

  @override
  String get postReqVehiclePreferenceLabel => 'Vehicle preference';

  @override
  String get postReqVehicleAny => 'Any available vehicle';

  @override
  String get postReqVehicleMiniTruck => 'Mini truck';

  @override
  String get postReqVehiclePickup => 'Pickup';

  @override
  String get postReqVehicleTempo => 'Tempo';

  @override
  String get postReqVehicleFiveTonne => '5-tonne truck';

  @override
  String get postReqVehicleContainer => 'Closed container';

  @override
  String get postReqVehicleTractor => 'Tractor + trailer';

  @override
  String get postReqInstructionsLabel => 'Notes for the driver (optional)';

  @override
  String get postReqInstructionsHint =>
      'Gate timings, loading help, stacking notes, contact details…';

  @override
  String get postReqBudgetLabel => 'Target budget (optional)';

  @override
  String get postReqBudgetHelper => 'Used as a guide for your price.';

  @override
  String get postReqBudgetInvalid => 'Enter a budget of at least ₹500.';

  @override
  String get postReqPoolingCardTitle => 'Share the truck and save money';

  @override
  String get postReqPoolingCardSubtitle =>
      'Share space and pass the savings back to you.';

  @override
  String get postReqAllowPooled => 'Share truck space';

  @override
  String get postReqAllowPooledSubtitle =>
      'Other loads going the same way can share the truck to lower your price.';

  @override
  String get postReqExpectedDiscount => 'Expected shared discount';

  @override
  String get postReqAllowStops => 'Allow additional stops';

  @override
  String get postReqAllowStopsSubtitle =>
      'Enables pickups or deliveries that share your route.';

  @override
  String postReqSavingsSummary(String dedicated, String pooled, String saved) {
    return 'Full truck $dedicated → shared $pooled. You save $saved.';
  }

  @override
  String get postReqNoPoolInfoBanner =>
      'This load uses a dedicated truck. You can allow sharing later before pick-up.';

  @override
  String get postReqPoolInfoBanner =>
      'Sharing a truck with other loads on the same route lowers your cost.';

  @override
  String get postReqCargoSummary => 'Cargo summary';

  @override
  String get postReqCargoDetailLabel => 'Cargo';

  @override
  String get postReqCategoryDetailLabel => 'Category';

  @override
  String get postReqQuantityDetailLabel => 'Quantity';

  @override
  String postReqQuantityValue(String quantity, String unit, String weight) {
    return '$quantity $unit • $weight';
  }

  @override
  String get postReqVolumeDetailLabel => 'Volume';

  @override
  String postReqVolumeValue(String volume) {
    return '$volume m³';
  }

  @override
  String get postReqHandlingDetailLabel => 'Handling';

  @override
  String get postReqStandardHandling => 'Standard handling';

  @override
  String get postReqUrgencyDetailLabel => 'Urgency';

  @override
  String get postReqPerishableDetailLabel => 'Spoils quickly';

  @override
  String postReqPerishableValue(String shelfLife, String maxTransit) {
    return '$shelfLife h shelf life • max $maxTransit h transit';
  }

  @override
  String get postReqPickupDetailLabel => 'Pickup';

  @override
  String get postReqDeliveryDetailLabel => 'Delivery';

  @override
  String get postReqNotSelected => 'Not selected';

  @override
  String get postReqDistanceDetailLabel => 'Distance';

  @override
  String postReqDistanceValue(int distance) {
    return '$distance km';
  }

  @override
  String postReqPickupScheduleValue(String date, String window) {
    return '$date • $window';
  }

  @override
  String get postReqDeadlineDetailLabel => 'Deadline';

  @override
  String get postReqFlexibilityDetailLabel => 'Flexibility';

  @override
  String postReqFlexibleValue(int hours) {
    return 'Flexible • up to $hours h wait';
  }

  @override
  String get postReqFixedPickup => 'Fixed pickup window';

  @override
  String get postReqVehicleDetailLabel => 'Vehicle';

  @override
  String get postReqPoolingDetailLabel => 'Share truck';

  @override
  String postReqPoolingEnabledValue(int discount) {
    return 'Enabled • $discount% target discount';
  }

  @override
  String get postReqDedicatedTrip => 'Dedicated trip';

  @override
  String get postReqAdditionalStopsDetailLabel => 'Additional stops';

  @override
  String get postReqAllowed => 'Allowed';

  @override
  String get postReqNotAllowed => 'Not allowed';

  @override
  String get postReqBudgetDetailLabel => 'Budget';

  @override
  String get postReqNoTargetBudget => 'No target budget';

  @override
  String get postReqInstructionsDetailLabel => 'Instructions';

  @override
  String get postReqPriceEstimateTitle => 'Estimated price';

  @override
  String get postReqPriceEstimateShared =>
      'Shared truck estimate before a driver accepts.';

  @override
  String get postReqPriceEstimateDedicated =>
      'Dedicated truck estimate before a driver accepts.';

  @override
  String get postReqBaseHandling => 'Base handling';

  @override
  String get postReqDistanceShare => 'Distance share';

  @override
  String get postReqWeightShare => 'Weight share';

  @override
  String get postReqAdditionalStopsPrice => 'Additional stops';

  @override
  String get postReqDetourContribution => 'Detour contribution';

  @override
  String get postReqSharedLoadDiscount => 'Shared-load discount';

  @override
  String get postReqEstimatedTotal => 'Estimated total';

  @override
  String postReqSavingsLine(String amount) {
    return 'Save $amount compared with a dedicated trip in this illustration.';
  }

  @override
  String get postReqTerms =>
      'I understand this is an estimated price and final confirmation happens when a driver accepts.';

  @override
  String get postReqPublishRequest => 'Publish request';

  @override
  String get reqHome_account => 'Account';

  @override
  String get reqHome_active => 'Active';

  @override
  String reqHome_activeShipmentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count active shipments',
      one: '1 active shipment',
    );
    return '$_temp0';
  }

  @override
  String get reqHome_activeShipments => 'Active shipments';

  @override
  String get reqHome_additionalNotes => 'Additional notes';

  @override
  String get reqHome_allHaveTransporters =>
      'All your shipments already have transporters.';

  @override
  String get reqHome_availableShipments => 'Available Shipments';

  @override
  String get reqHome_availableShipmentsSubtitle =>
      'Loads posted by you or going your way.';

  @override
  String get reqHome_backToRequest => 'Back to request';

  @override
  String get reqHome_base => 'Base';

  @override
  String get reqHome_baseHandling => 'Base handling';

  @override
  String get reqHome_baseHandlingFormula =>
      'Fixed base for loading, documentation and coordination.';

  @override
  String get reqHome_cancelShipment => 'Cancel shipment';

  @override
  String get reqHome_cancelShipmentMessage =>
      'Are you sure you want to cancel this shipment? This action cannot be undone.';

  @override
  String get reqHome_cargoDetails => 'Cargo details';

  @override
  String get reqHome_cargoDetailsSubtitle =>
      'Changes update the estimated price.';

  @override
  String get reqHome_clearFilters => 'Clear filters';

  @override
  String get reqHome_commonQuestions => 'Common questions';

  @override
  String get reqHome_compareAndAssign => 'Compare and assign';

  @override
  String get reqHome_comparePrices => 'Compare prices';

  @override
  String get reqHome_copyEstimate => 'Copy estimate';

  @override
  String reqHome_couldNotUpdateShipment(String error) {
    return 'Could not update shipment: $error';
  }

  @override
  String get reqHome_dashboardRefreshed => 'Dashboard refreshed.';

  @override
  String get reqHome_dedicated => 'Dedicated';

  @override
  String get reqHome_delivered => 'Delivered';

  @override
  String get reqHome_details => 'Details';

  @override
  String get reqHome_editRequest => 'Edit request';

  @override
  String reqHome_editShipmentId(String id) {
    return 'Edit $id';
  }

  @override
  String get reqHome_editingClosed => 'Editing is closed';

  @override
  String get reqHome_editingClosedMessage =>
      'Only requests that are pending or proposed can be edited. The fields below are read-only for this record.';

  @override
  String reqHome_estimateClipboard(
    String id,
    String goodsType,
    String pickup,
    String destination,
    String total,
  ) {
    return '$id • $goodsType • $pickup → $destination • $total';
  }

  @override
  String get reqHome_estimateNotFound => 'Estimate not found';

  @override
  String get reqHome_estimateSummaryCopied => 'Estimate summary copied.';

  @override
  String get reqHome_everyLineCalculated =>
      'Every line is calculated locally from your load.';

  @override
  String get reqHome_exploreShipments => 'Explore shipments';

  @override
  String get reqHome_faqRealQuoteAnswer =>
      'No. The price is generated by a simple formula and does not come from a transporter, market rate or payment system.';

  @override
  String get reqHome_faqRealQuoteQuestion => 'Is this a real quote?';

  @override
  String get reqHome_faqTollsAnswer =>
      'No. Tolls, taxes, loading help, and waiting charges are separate.';

  @override
  String get reqHome_faqTollsQuestion =>
      'Are tolls and waiting charges included?';

  @override
  String get reqHome_filterAll => 'All';

  @override
  String get reqHome_filterCancelled => 'Cancelled';

  @override
  String get reqHome_filterInTransit => 'In transit';

  @override
  String get reqHome_filterMatched => 'Matched';

  @override
  String get reqHome_filterWaiting => 'Waiting';

  @override
  String get reqHome_findTransporters => 'Find transporters';

  @override
  String get reqHome_fourSimpleSteps => '4 simple steps';

  @override
  String get reqHome_fullEditSupportMessage =>
      'Full edit support requires the backend PATCH endpoint. This form sends the update request; changes take effect once the backend processes them.';

  @override
  String get reqHome_fullName => 'Full Name';

  @override
  String get reqHome_goodsType => 'Goods type';

  @override
  String get reqHome_goodsTypeMinLength => 'Enter at least 3 characters.';

  @override
  String get reqHome_heroSubtitle =>
      'Post a load, compare transparent prices and follow a live map for every trip.';

  @override
  String get reqHome_heroTitle => 'What do you need to move today?';

  @override
  String get reqHome_illustrative => 'estimated';

  @override
  String get reqHome_illustrativeFormulaMessage =>
      'This is an estimated price. Tolls, taxes, and waiting charges are not included.';

  @override
  String get reqHome_knowEveryRupee => 'Know every rupee';

  @override
  String get reqHome_liveData => 'Live data';

  @override
  String get reqHome_liveDataUnavailable => 'Live data unavailable';

  @override
  String get reqHome_location => 'Location';

  @override
  String get reqHome_myRequests => 'My Requests';

  @override
  String get reqHome_nextShipmentAppears =>
      'Your next shipment will appear here once you post a load.';

  @override
  String get reqHome_noActiveShipment => 'No active shipment';

  @override
  String reqHome_noRequestMatches(String query) {
    return 'No request matches \"$query\". Try another cargo name or location.';
  }

  @override
  String get reqHome_noRequestsFound => 'No requests found';

  @override
  String get reqHome_noRequestsInFilter =>
      'There are no requests in this filter yet.';

  @override
  String get reqHome_noShipmentsYet => 'No shipments yet';

  @override
  String get reqHome_notProvided => 'Not provided';

  @override
  String get reqHome_notSet => 'Not set';

  @override
  String get reqHome_notesHint => 'Anything the driver should know';

  @override
  String get reqHome_notifications => 'Notifications';

  @override
  String get reqHome_perishable => 'Spoils quickly';

  @override
  String get reqHome_personalInformation => 'Personal Information';

  @override
  String get reqHome_phone => 'Phone';

  @override
  String get reqHome_postFreightRequest => 'Post a Freight Request';

  @override
  String get reqHome_postFreightRequestTooltip => 'Post a freight request';

  @override
  String get reqHome_postLoadToStart => 'Post a load to start a shipment.';

  @override
  String get reqHome_postRequest => 'Post request';

  @override
  String get reqHome_postShipmentForBreakdown =>
      'Post a shipment to see its price breakdown.';

  @override
  String get reqHome_postSimilarLoad => 'Post similar load';

  @override
  String get reqHome_priceBreakdown => 'Price breakdown';

  @override
  String get reqHome_priceDetails => 'Price details';

  @override
  String get reqHome_profile => 'Profile';

  @override
  String get reqHome_quickActions => 'Quick actions';

  @override
  String get reqHome_quickActionsSubtitle =>
      'Everything you need for the next consignment.';

  @override
  String reqHome_recalculatedFrom(String weight) {
    return 'Recalculated from $weight payload.';
  }

  @override
  String reqHome_refreshFailed(String error) {
    return 'Refresh failed: $error';
  }

  @override
  String get reqHome_requestNoLongerAvailable =>
      'This request is no longer available.';

  @override
  String get reqHome_requestNotAvailableEdit =>
      'This request is no longer available to edit.';

  @override
  String get reqHome_requestNotFound => 'Request not found';

  @override
  String get reqHome_requester => 'Sender';

  @override
  String get reqHome_requesterWorkspace => 'Sender workspace';

  @override
  String get reqHome_requestsLoadedFromApi =>
      'Requests are loaded from the backend API. Connect to the backend to see your shipments.';

  @override
  String get reqHome_requestsRefreshed => 'Requests refreshed from API.';

  @override
  String reqHome_requestsSummary(int total, int active, int delivered) {
    return '$total freight requests • $active active • $delivered delivered';
  }

  @override
  String get reqHome_saveChanges => 'Save changes';

  @override
  String get reqHome_saved => 'Saved';

  @override
  String get reqHome_savingChanges => 'Saving changes…';

  @override
  String get reqHome_searchCargoHint => 'Search cargo, request ID or location';

  @override
  String get reqHome_security => 'Security';

  @override
  String get reqHome_securityComingSoon => 'Security settings coming soon.';

  @override
  String get reqHome_shipmentCancellationRequested =>
      'Shipment cancellation requested.';

  @override
  String get reqHome_shipmentDataLive =>
      'Shipment data is loaded from the backend API. Values are live.';

  @override
  String get reqHome_shipmentUpdated => 'Shipment updated.';

  @override
  String get reqHome_shipments => 'Shipments';

  @override
  String get reqHome_shipmentsAppearHere =>
      'Your shipments will appear here once you post them.';

  @override
  String get reqHome_signOut => 'Sign Out';

  @override
  String get reqHome_signOutTooltip => 'Sign out';

  @override
  String get reqHome_termsComingSoon => 'Terms & Conditions coming soon.';

  @override
  String get reqHome_termsConditions => 'Terms & Conditions';

  @override
  String get reqHome_total => 'TOTAL';

  @override
  String get reqHome_totalShipments => 'Total Shipments';

  @override
  String get reqHome_track => 'Track';

  @override
  String get reqHome_updatedPriceEstimate => 'Updated price estimate';

  @override
  String get reqHome_viewActiveShipments => 'View your active shipments.';

  @override
  String get reqHome_viewDetails => 'View details';

  @override
  String get reqHome_weight => 'Weight';

  @override
  String get reqHome_weightAboveZero => 'Weight must be above 0.';

  @override
  String reqHome_weightKg(String weight) {
    return '$weight kg';
  }

  @override
  String get reqHome_weightLimit => 'Limit is 15,000 kg.';

  @override
  String get reqHome_weightShare => 'Weight share';

  @override
  String reqHome_weightShareFormula(String weight) {
    return '$weight kg × ₹2.2 per kg handling factor.';
  }

  @override
  String get reqHome_whyPayThisAmount => 'Why am I paying this amount?';

  @override
  String get reqHome_yourEstimate => 'Your estimate';

  @override
  String get reqHome_yourShipments => 'Your shipments';

  @override
  String get sharedUi_businessProfile => 'Business profile';

  @override
  String get sharedUi_porterProfile => 'Driver profile';

  @override
  String get sharedUi_save => 'Save';

  @override
  String get sharedUi_chooseBaseLocationBeforeSaving =>
      'Choose a base location before saving.';

  @override
  String get sharedUi_profileSaved => 'Profile saved.';

  @override
  String sharedUi_couldNotSaveProfile(String error) {
    return 'Could not save profile: $error';
  }

  @override
  String get sharedUi_requesterProfileChangesNote =>
      'Changes update your name on your open requests.';

  @override
  String get sharedUi_porterProfileChangesNote =>
      'Changes update your vehicle details on active trips.';

  @override
  String get sharedUi_contactDetails => 'Contact details';

  @override
  String get sharedUi_personalDetails => 'Personal details';

  @override
  String get sharedUi_savedToYourRaahSetuAccount =>
      'Saved to your RaahSetu account';

  @override
  String get sharedUi_fullName => 'Full name';

  @override
  String get sharedUi_enterYourName => 'Enter your name';

  @override
  String get sharedUi_businessOrFarmName => 'Business or farm name';

  @override
  String get sharedUi_enterBusinessName => 'Enter a business name';

  @override
  String get sharedUi_phoneNumber => 'Phone number';

  @override
  String get sharedUi_phoneHint => '+91 98450 00000';

  @override
  String get sharedUi_enterPhoneNumber => 'Enter a phone number';

  @override
  String get sharedUi_enterValidPhoneNumber => 'Enter a 10-digit phone number';

  @override
  String get sharedUi_businessCategory => 'Business category';

  @override
  String get sharedUi_baseLocation => 'Base location';

  @override
  String get sharedUi_selectYourBaseLocation => 'Select your base location';

  @override
  String get sharedUi_vehicle => 'Vehicle';

  @override
  String get sharedUi_capacityChecksNote => 'Capacity checks use these figures';

  @override
  String get sharedUi_vehicleType => 'Vehicle type';

  @override
  String sharedUi_vehicleTypeOption(String label, String capacityKg) {
    return '$label • $capacityKg kg';
  }

  @override
  String get sharedUi_registrationNumber => 'Registration number';

  @override
  String get sharedUi_registrationHint => 'KA 05 MN 4821';

  @override
  String get sharedUi_enterRegistrationNumber => 'Enter a registration number';

  @override
  String get sharedUi_capacityKg => 'Capacity (kg)';

  @override
  String get sharedUi_enterCapacityKg => 'Enter capacity in kg';

  @override
  String get sharedUi_enterValidCapacityKg => 'Enter a valid capacity in kg';

  @override
  String get sharedUi_capacityM3 => 'Capacity (m³)';

  @override
  String get sharedUi_enterCapacityM3 => 'Enter capacity in m³';

  @override
  String get sharedUi_enterValidCapacityM3 => 'Enter a valid capacity in m³';

  @override
  String get sharedUi_fuelType => 'Fuel type';

  @override
  String get sharedUi_fuelDiesel => 'Diesel';

  @override
  String get sharedUi_fuelPetrol => 'Petrol';

  @override
  String get sharedUi_fuelCng => 'CNG';

  @override
  String get sharedUi_fuelElectric => 'Electric';

  @override
  String get sharedUi_cargoBodyDimensions => 'Cargo body dimensions';

  @override
  String get sharedUi_dimensionsHint => '9 ft × 5.5 ft × 5 ft';

  @override
  String get sharedUi_enterBodyDimensions => 'Enter body dimensions';

  @override
  String get sharedUi_requesterProfileFooterNote =>
      'Your initials and business name are recalculated automatically. Existing requests keep their original cargo details.';

  @override
  String get sharedUi_porterProfileFooterNote =>
      'Vehicle size changes apply to future trips.';

  @override
  String get sharedUi_saving => 'Saving…';

  @override
  String get sharedUi_saveChanges => 'Save changes';

  @override
  String get sharedUi_cancel => 'Cancel';

  @override
  String get sharedUi_notificationsAll => 'All';

  @override
  String get sharedUi_notificationsUnread => 'Unread';

  @override
  String get sharedUi_porterNotifications => 'Driver alerts';

  @override
  String get sharedUi_requesterNotifications => 'Sender alerts';

  @override
  String get sharedUi_markAllRead => 'Mark all read';

  @override
  String get sharedUi_allAlertsMarkedAsRead => 'All alerts marked as read.';

  @override
  String get sharedUi_porterAlertsMarkedAsRead =>
      'All driver alerts marked as read.';

  @override
  String get sharedUi_requesterAlertsMarkedAsRead =>
      'All sender alerts marked as read.';

  @override
  String get sharedUi_notificationsRefreshed => 'Notifications refreshed.';

  @override
  String get sharedUi_porterWorkspace => 'Driver workspace';

  @override
  String get sharedUi_requesterWorkspace => 'Sender workspace';

  @override
  String get sharedUi_notifications => 'Notifications';

  @override
  String get sharedUi_allCaughtUp => 'You are all caught up.';

  @override
  String sharedUi_unreadUpdates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count unread updates.',
      one: '$count unread update.',
    );
    return '$_temp0';
  }

  @override
  String get sharedUi_markAll => 'Mark all';

  @override
  String sharedUi_allCount(int count) {
    return 'All ($count)';
  }

  @override
  String sharedUi_unreadCount(int count) {
    return 'Unread ($count)';
  }

  @override
  String get sharedUi_porter => 'Driver';

  @override
  String get sharedUi_requester => 'Sender';

  @override
  String get sharedUi_noNewNotifications => 'No new notifications';

  @override
  String get sharedUi_nothingInThisFilter => 'Nothing in this filter';

  @override
  String get sharedUi_noNotificationsMessage =>
      'Driver matches, route updates, and payment alerts will appear here.';

  @override
  String get sharedUi_filterReadMessage =>
      'Switch back to All to see notifications you have already read.';

  @override
  String get sharedUi_showAll => 'Show all';

  @override
  String get sharedUi_demoNotificationsNote =>
      'Alerts update as your loads and trips move.';

  @override
  String get sharedUi_tapToOpen => 'Tap to open';

  @override
  String get sharedUi_read => 'Read';

  @override
  String get sharedUi_shared => 'Shared';

  @override
  String get sharedUi_perishable => 'Spoils quickly';

  @override
  String sharedUi_sharedEstimateSave(String amount) {
    return 'Shared estimate • save $amount';
  }

  @override
  String get sharedUi_illustrativeEstimate => 'Estimated price';

  @override
  String sharedUi_cargoCount(int count) {
    return '$count cargo';
  }

  @override
  String sharedUi_distanceKm(String distance) {
    return '$distance km';
  }

  @override
  String get sharedUi_completedEarningsIllustrative => 'Completed earnings';

  @override
  String get sharedUi_expectedEarningsIllustrative => 'Expected earnings';

  @override
  String get sharedUi_reoptimisationAvailable => 'Route update available';

  @override
  String get sharedUi_cargoChangedMessage =>
      'Cargo changed. A self-healing route is ready for the remaining stops.';

  @override
  String sharedUi_kgFree(String kg) {
    return '$kg kg free';
  }

  @override
  String sharedUi_minAway(int minutes) {
    return '$minutes min away';
  }

  @override
  String sharedUi_tripsCount(int count) {
    return '$count trips';
  }

  @override
  String sharedUi_yearsCount(int count) {
    return '$count yrs';
  }

  @override
  String sharedUi_ratingTripsExperience(int trips, int years) {
    return ' • $trips trips • $years yrs';
  }

  @override
  String sharedUi_durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String sharedUi_durationHours(int hours) {
    return '${hours}h';
  }

  @override
  String sharedUi_durationHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String get sharedUi_illustrativeMap => 'Route map';

  @override
  String get sharedUi_start => 'Start';

  @override
  String get sharedUi_pickup => 'Pickup';

  @override
  String get sharedUi_delivery => 'Delivery';

  @override
  String get sharedUi_end => 'End';

  @override
  String get sharedUi_blocked => 'Blocked';

  @override
  String get reqDetail_aboutSimulationMessage =>
      'This screen shows live trip progress and estimated arrival along the route.';

  @override
  String get reqDetail_aboutSimulationTitle => 'About live tracking';

  @override
  String get reqDetail_allTransporters => 'All drivers';

  @override
  String get reqDetail_arrivedAtDestination => 'Arrived at destination';

  @override
  String reqDetail_arrivedDetails(String destination, String time) {
    return 'Arrived at $destination at $time';
  }

  @override
  String reqDetail_arrivingIn(String duration) {
    return 'Arriving in $duration';
  }

  @override
  String get reqDetail_assign => 'Assign';

  @override
  String reqDetail_assignFailed(String driver, String error) {
    return 'Could not assign $driver: $error';
  }

  @override
  String reqDetail_assignPorterConfirmMessage(
    String vehicleType,
    String regNumber,
    String requestId,
  ) {
    return 'Assign $vehicleType ($regNumber) to request $requestId?';
  }

  @override
  String reqDetail_assignPorterQuestion(String driver) {
    return 'Assign $driver?';
  }

  @override
  String reqDetail_assignPorterTitle(String driver) {
    return '$driver';
  }

  @override
  String get reqDetail_assignToLoad => 'Assign to load';

  @override
  String get reqDetail_assignTransporter => 'Assign driver';

  @override
  String get reqDetail_available => 'Available';

  @override
  String get reqDetail_availableToJoin => 'Available to share';

  @override
  String get reqDetail_bodyType => 'Vehicle body';

  @override
  String get reqDetail_callDriver => 'Call driver';

  @override
  String get reqDetail_callSimulatedMessage =>
      'Phone number is not available for this driver yet.';

  @override
  String get reqDetail_callTransporterTitle => 'Call driver';

  @override
  String get reqDetail_cancelDialogMessage =>
      'Are you sure you want to cancel this request? This cannot be undone.';

  @override
  String reqDetail_cancelDialogTitle(String requestId) {
    return 'Cancel request $requestId?';
  }

  @override
  String reqDetail_cancelFailed(String error) {
    return 'Could not cancel request: $error';
  }

  @override
  String get reqDetail_cancelRequest => 'Cancel request';

  @override
  String get reqDetail_cancelledBannerMessage =>
      'This request was cancelled and is no longer active.';

  @override
  String get reqDetail_cancelledBannerTitle => 'Request cancelled';

  @override
  String get reqDetail_cancelledByRequester => 'Cancelled by sender';

  @override
  String reqDetail_capacitySummary(String weightKg, String volumeM3) {
    return '$weightKg kg free • $volumeM3 m³';
  }

  @override
  String get reqDetail_cargoAccepted => 'Cargo accepted';

  @override
  String get reqDetail_cargoDetails => 'Cargo details';

  @override
  String get reqDetail_checkpoints => 'Checkpoints';

  @override
  String get reqDetail_chooseOpenRequest => 'Choose an open request';

  @override
  String get reqDetail_closed => 'Closed';

  @override
  String get reqDetail_closedRequestMessage =>
      'This request is already closed or completed.';

  @override
  String reqDetail_copiedToClipboard(String requestId) {
    return 'Copied $requestId to clipboard';
  }

  @override
  String get reqDetail_copyRequestId => 'Copy request ID';

  @override
  String get reqDetail_currentLocation => 'Current location';

  @override
  String get reqDetail_delivered => 'Delivered';

  @override
  String get reqDetail_deliveredBannerMessage =>
      'Your cargo has been delivered safely.';

  @override
  String reqDetail_deliveredTo(String destination) {
    return 'Delivered to $destination';
  }

  @override
  String get reqDetail_deliveryDeadline => 'Delivery date';

  @override
  String reqDetail_demoTripReached(String town) {
    return 'Reached $town';
  }

  @override
  String get reqDetail_destination => 'Drop-off';

  @override
  String get reqDetail_details => 'Details';

  @override
  String reqDetail_due(String deadline) {
    return 'Due $deadline';
  }

  @override
  String get reqDetail_editRequest => 'Edit request';

  @override
  String reqDetail_etaDetails(String time, String km) {
    return 'ETA $time ($km km left)';
  }

  @override
  String get reqDetail_experience => 'Experience';

  @override
  String get reqDetail_exploreLoads => 'Shared loads & drivers';

  @override
  String get reqDetail_exploreSubtitle =>
      'Share a truck to save money or pick a driver.';

  @override
  String get reqDetail_findTransporters => 'Find drivers';

  @override
  String get reqDetail_fitsTonPlus => 'Fits 1+ tonne';

  @override
  String get reqDetail_freeCapacity => 'Free space';

  @override
  String get reqDetail_goods => 'Goods';

  @override
  String get reqDetail_goodsType => 'Goods type';

  @override
  String get reqDetail_illustrativeEstimate => 'Estimated price';

  @override
  String get reqDetail_issueCannotReachDriver => 'Cannot reach driver';

  @override
  String get reqDetail_issueCargoDamaged => 'Cargo damaged';

  @override
  String get reqDetail_issueDriverDelayed => 'Driver is delayed';

  @override
  String reqDetail_issueNoted(String issue, String requestId) {
    return 'Issue noted ($issue) for $requestId';
  }

  @override
  String get reqDetail_issueOffRoute => 'Driver left the planned route';

  @override
  String get reqDetail_issueOther => 'Other issue';

  @override
  String get reqDetail_joinPool => 'Share truck';

  @override
  String reqDetail_joinPoolMessage(String pickup, String destination) {
    return 'Request to share the truck on $pickup to $destination?';
  }

  @override
  String get reqDetail_joinPoolQuestion => 'Share this truck?';

  @override
  String get reqDetail_keepRequest => 'Keep request';

  @override
  String get reqDetail_live => 'Live';

  @override
  String get reqDetail_liveDataMessage =>
      'Showing live loads and drivers from the server.';

  @override
  String get reqDetail_liveDataTitle => 'Live data';

  @override
  String get reqDetail_liveTracking => 'Live tracking';

  @override
  String get reqDetail_marketplace => 'Available drivers';

  @override
  String get reqDetail_movingAlongCorridor => 'Moving along planned route';

  @override
  String get reqDetail_next => 'Next';

  @override
  String reqDetail_noPooledMatch(String query) {
    return 'No shared trucks match \"$query\"';
  }

  @override
  String get reqDetail_noSharedLoadsMessage =>
      'Check back later for trucks going your way.';

  @override
  String get reqDetail_noSharedLoadsTitle => 'No shared trucks yet';

  @override
  String get reqDetail_noTransportersMatchMessage =>
      'Try clearing filters or search terms.';

  @override
  String get reqDetail_noTransportersMatchTitle => 'No drivers match';

  @override
  String get reqDetail_notes => 'Notes';

  @override
  String get reqDetail_onTrip => 'On trip';

  @override
  String get reqDetail_open => 'Open';

  @override
  String get reqDetail_partLoadOnly => 'Part load';

  @override
  String get reqDetail_pending => 'Pending';

  @override
  String reqDetail_pendingDeadline(String deadline) {
    return 'Expected by $deadline';
  }

  @override
  String get reqDetail_perishable => 'Spoils quickly';

  @override
  String get reqDetail_pickup => 'Pick-up';

  @override
  String get reqDetail_pickupAndDelivery => 'Pick-up & drop-off';

  @override
  String reqDetail_pickupSimulated(String pickup) {
    return 'Picked up from $pickup';
  }

  @override
  String get reqDetail_pickupTime => 'Pick-up time';

  @override
  String reqDetail_pooledLoadsCount(String count) {
    return '$count shared';
  }

  @override
  String get reqDetail_poolingUnsupported =>
      'Sharing is not available for this load yet.';

  @override
  String reqDetail_porterAssigned(String driver, String requestId) {
    return '$driver assigned to $requestId';
  }

  @override
  String get reqDetail_porterProfilesApi =>
      'Driver profiles are loaded from the server.';

  @override
  String get reqDetail_porterProfilesApiShort => 'Live driver list';

  @override
  String get reqDetail_postRequestFirst =>
      'Post a load request first to assign a driver.';

  @override
  String reqDetail_postedBy(String shipper, String time) {
    return 'Posted by $shipper • $time';
  }

  @override
  String get reqDetail_priceBreakdown => 'Price details';

  @override
  String get reqDetail_priceEstimate => 'Price estimate';

  @override
  String reqDetail_progressPercent(String percent) {
    return '$percent% complete';
  }

  @override
  String reqDetail_proofOfDeliveryMessage(String requestId) {
    return 'Delivery confirmed for request $requestId.';
  }

  @override
  String get reqDetail_proofOfDeliveryTitle => 'Delivery receipt';

  @override
  String get reqDetail_rating => 'Rating';

  @override
  String get reqDetail_recently => 'Recently';

  @override
  String get reqDetail_replaySimulation => 'Refresh tracking';

  @override
  String get reqDetail_reportAnIssue => 'Report an issue';

  @override
  String get reqDetail_reportIssue => 'Report issue';

  @override
  String get reqDetail_reportIssueDemoMessage =>
      'Select the issue below to let us know.';

  @override
  String get reqDetail_requestActions => 'Actions';

  @override
  String get reqDetail_requestCancelled => 'Request cancelled';

  @override
  String get reqDetail_requestDetails => 'Request details';

  @override
  String get reqDetail_requestNotFoundMessage =>
      'This request could not be found.';

  @override
  String get reqDetail_requestNotFoundTitle => 'Request not found';

  @override
  String get reqDetail_route => 'Route';

  @override
  String reqDetail_routeWeightSummary(
    String pickup,
    String destination,
    String weightKg,
  ) {
    return '$pickup → $destination • $weightKg kg';
  }

  @override
  String get reqDetail_searchHint => 'Search town or driver';

  @override
  String get reqDetail_shareLink => 'Share tracking';

  @override
  String get reqDetail_shareTruckMessage =>
      'Share truck space with other loads on the same route to save money.';

  @override
  String get reqDetail_shareTruckTitle => 'Share the truck';

  @override
  String get reqDetail_shipmentCancelled => 'Request cancelled';

  @override
  String get reqDetail_shipmentNotFoundTitle => 'Request not found';

  @override
  String get reqDetail_shipmentNotTrackable =>
      'Tracking starts once a driver is assigned.';

  @override
  String get reqDetail_shipmentTimeline => 'Trip progress';

  @override
  String get reqDetail_simulated => 'Live';

  @override
  String get reqDetail_simulatedArrival => 'Estimated arrival';

  @override
  String get reqDetail_simulatedLiveTrip => 'Trip in progress';

  @override
  String reqDetail_simulatedProofGenerated(String town) {
    return 'Delivered to $town';
  }

  @override
  String get reqDetail_simulationRunning => 'Tracking active';

  @override
  String get reqDetail_thousandKgFree => '1000+ kg free';

  @override
  String get reqDetail_timelineBeingTransported => 'Your cargo is on the way.';

  @override
  String get reqDetail_timelineCargoInTransit => 'On the way';

  @override
  String get reqDetail_timelineCargoPickedUp => 'Cargo picked up';

  @override
  String get reqDetail_timelineInTransit => 'On the way';

  @override
  String get reqDetail_timelinePickupScheduled => 'Pick-up scheduled';

  @override
  String get reqDetail_timelineRequestPublished => 'Request posted';

  @override
  String get reqDetail_timelineShipperPosted => 'Your load request is live.';

  @override
  String get reqDetail_timelineTransportedSuccessfully => 'Delivered safely.';

  @override
  String get reqDetail_timelineTransporterAssigned => 'Driver assigned';

  @override
  String get reqDetail_timelineTransporterMatched =>
      'A driver accepted your load.';

  @override
  String get reqDetail_timelineVisibleToPorters =>
      'Nearby drivers can see your load.';

  @override
  String get reqDetail_timelineWaitingForTransporter => 'Waiting for driver';

  @override
  String get reqDetail_trackShipment => 'Track load';

  @override
  String get reqDetail_trackingLinkCopied => 'Tracking details copied';

  @override
  String reqDetail_trackingLinkFor(String requestId) {
    return 'Tracking link for $requestId';
  }

  @override
  String reqDetail_transportersCount(String count) {
    return '$count drivers';
  }

  @override
  String get reqDetail_tripDetails => 'Trip details';

  @override
  String get reqDetail_tripsDone => 'Trips done';

  @override
  String get reqDetail_understandWeightEstimate =>
      'See how price is calculated';

  @override
  String get reqDetail_urgency => 'Urgency';

  @override
  String get reqDetail_usualCorridors => 'Usual routes';

  @override
  String get reqDetail_vehiclePreference => 'Vehicle';

  @override
  String get reqDetail_viewProfile => 'View profile';

  @override
  String get reqDetail_viewReceipt => 'View receipt';

  @override
  String reqDetail_waitingForPickup(String pickup) {
    return 'Waiting for pick-up at $pickup';
  }

  @override
  String get reqDetail_weight => 'Weight';

  @override
  String reqDetail_weightKg(String weightKg) {
    return '$weightKg kg';
  }

  @override
  String get reqDetail_within30Min => 'Within 30 min';

  @override
  String reqDetail_years(String years) {
    return '$years yrs';
  }

  @override
  String get opt_title => 'Route planning';

  @override
  String get opt_notConnected =>
      'Automated route planning is not connected to a live routing service yet.';

  @override
  String get opt_browseLoads => 'Browse live loads';

  @override
  String get dev_title => 'Route alert';

  @override
  String get dev_headerTitle => 'Route alert';

  @override
  String get dev_tripNotFound => 'Trip not found';

  @override
  String get dev_tripNotFoundMsg =>
      'Route alerts need an active trip. Return to Trips to choose one.';

  @override
  String get dev_tripDetails => 'Trip details';

  @override
  String get dev_offRouteHeading => 'You are off the planned route';

  @override
  String dev_detectedDetails(String time, String tripId) {
    return 'Updated at $time • $tripId';
  }

  @override
  String get dev_assignedDriver => 'Your trip';

  @override
  String dev_tripStatusLine(String tripId, String status) {
    return '$tripId • $status';
  }

  @override
  String get dev_reportedReason => 'Why did you leave the route?';

  @override
  String get dev_reasonSubtitle => 'Pick a reason so the sender knows.';

  @override
  String get dev_reasonTraffic => 'Traffic';

  @override
  String get dev_reasonRoadClosure => 'Road closed';

  @override
  String get dev_reasonDriverError => 'Wrong turn';

  @override
  String get dev_reasonUnknown => 'Other';

  @override
  String get dev_infoMessage =>
      'You can get back to the planned route or take the new route. Taking the new route updates your trip distance and time estimate.';

  @override
  String get dev_instructReturn => 'Get back to the route';

  @override
  String get dev_recordingDetour => 'Saving new route...';

  @override
  String get dev_acceptDetour => 'Take the new route';

  @override
  String get dev_alertSent => 'Update ready to share with sender.';

  @override
  String get dev_sendAlert => 'Tell the sender about the delay';

  @override
  String get dev_handledTitle => 'Route updated';

  @override
  String get dev_handledMessage =>
      'Your trip distance and time estimate have been updated. Open route view to check the new plan.';

  @override
  String get dev_openRouteControl => 'Open route view';

  @override
  String get dev_backToTrip => 'Back to trip';

  @override
  String dev_detourAccepted(String tripId) {
    return 'New route saved for $tripId.';
  }

  @override
  String dev_updateRouteFailed(String error) {
    return 'Could not update route: $error';
  }

  @override
  String get dev_liveNavNotConnected =>
      'Live GPS navigation is not connected yet. Follow road signs or the map.';

  @override
  String get dev_noLiveTrackingNote =>
      'Live GPS tracking is not connected yet.';

  @override
  String get findLoads_eyebrow => 'Load board';

  @override
  String get findLoads_title => 'Find loads';

  @override
  String findLoads_availableCount(int filtered, int total) {
    return '$filtered of $total available loads';
  }

  @override
  String get findLoads_pausedTitle => 'You are paused';

  @override
  String get findLoads_pausedMessage =>
      'Current trips continue, but new loads will not be suggested. Turn availability back on in Profile or Home.';

  @override
  String get findLoads_searchHint => 'Search cargo or place';

  @override
  String get findLoads_feedEmpty => 'No loads right now';

  @override
  String get findLoads_noMatch => 'No loads match these filters';

  @override
  String get findLoads_feedEmptyMsg => 'Check back later for new loads.';

  @override
  String get findLoads_noMatchMsg => 'Clear the search to see more loads.';

  @override
  String get findLoads_refreshBoard => 'Refresh load board';

  @override
  String get findLoads_clearFilters => 'Clear filters';

  @override
  String get findLoads_boardRefreshed => 'Load board refreshed.';

  @override
  String get findLoads_hiddenSession => 'Load hidden for now.';

  @override
  String get findLoads_undo => 'Undo';

  @override
  String get findLoads_notForMe => 'Not for me';

  @override
  String get trips_eyebrow => 'Driver workspace';

  @override
  String get trips_title => 'My trips';

  @override
  String trips_summary(int active, int completed, int total) {
    return '$active active • $completed completed • $total total';
  }

  @override
  String get trips_filterAll => 'All';

  @override
  String get trips_filterActive => 'Active';

  @override
  String get trips_filterCompleted => 'Completed';

  @override
  String get trips_filterCancelled => 'Cancelled';

  @override
  String get trips_refreshed => 'Trips refreshed.';

  @override
  String get trips_noTripsYet => 'No trips yet';

  @override
  String get trips_nothingInFilter => 'Nothing in this filter';

  @override
  String get trips_acceptFirstLoad => 'Accept a load to start your first trip.';

  @override
  String get trips_chooseAnotherFilter => 'Choose another filter to see trips.';

  @override
  String get trips_showAll => 'Show all';

  @override
  String get trips_combineLoadsNote =>
      'Carry up to three loads on the same route to earn more on one trip.';

  @override
  String get trips_planRoute => 'Plan route';

  @override
  String get trips_statusProposed => 'Proposed';

  @override
  String get trips_statusAccepted => 'Accepted';

  @override
  String get trips_statusInProgress => 'On the way';

  @override
  String get trips_statusCompleted => 'Completed';

  @override
  String get trips_statusCancelled => 'Cancelled';

  @override
  String tripDetail_selfHealUnavailable(String error) {
    return 'Route update is unavailable: $error';
  }

  @override
  String get tripDetail_cannotReoptimise => 'This trip cannot be re-ordered.';

  @override
  String tripDetail_stopsResequenced(String duration) {
    return 'Remaining stops updated • $duration total.';
  }

  @override
  String tripDetail_cancelConfirmTitle(String tripId) {
    return 'Cancel $tripId?';
  }

  @override
  String get tripDetail_cancelConfirmMessage =>
      'The trip will stop and its loads will return to the open load board.';

  @override
  String get tripDetail_cancelTrip => 'Cancel trip';

  @override
  String get tripDetail_keepTrip => 'Keep trip';

  @override
  String get tripDetail_tripCancelled => 'Trip cancelled.';

  @override
  String tripDetail_cancelFailed(String error) {
    return 'Could not cancel trip: $error';
  }

  @override
  String get tripDetail_tripNotFoundMsg =>
      'This trip could not be found. Return to Trips to choose another.';

  @override
  String get tripDetail_copyTripId => 'Copy trip ID';

  @override
  String tripDetail_copied(String tripId) {
    return '$tripId copied.';
  }

  @override
  String get tripDetail_tripActions => 'Trip actions';

  @override
  String get tripDetail_routeControl => 'Route control';

  @override
  String get tripDetail_reportRouteIssue => 'Report route change';

  @override
  String tripDetail_vehicleCargoSummary(
    String vehicle,
    String number,
    int count,
  ) {
    return '$vehicle • $number • $count cargo';
  }

  @override
  String get tripDetail_needsUpdateTitle => 'Route needs update';

  @override
  String get tripDetail_needsUpdateMessage =>
      'Cargo changed after a cancellation. Update the remaining stops while keeping completed stops fixed.';

  @override
  String get tripDetail_updateNow => 'Update stops now';

  @override
  String get tripDetail_estimated => 'Estimated';

  @override
  String get tripDetail_distance => 'Distance';

  @override
  String get tripDetail_cargo => 'Cargo';

  @override
  String get tripDetail_vehicleFill => 'Vehicle fill';

  @override
  String get tripDetail_weightUsed => 'Weight used';

  @override
  String tripDetail_weightCapacityHelper(int percent) {
    return '$percent% of vehicle capacity';
  }

  @override
  String get tripDetail_volumeUsed => 'Space used';

  @override
  String tripDetail_volumeCapacityHelper(int percent) {
    return '$percent% of vehicle space';
  }

  @override
  String tripDetail_departureLine(String date, String duration) {
    return 'Departure $date • $duration';
  }

  @override
  String get tripDetail_stopSequence => 'Stop order';

  @override
  String get tripDetail_outboundTab => 'Outbound';

  @override
  String get tripDetail_returnJourneyTab => 'Your return journey';

  @override
  String get tripDetail_returnJourneyEmpty =>
      'No profitable return-load route is available right now.';

  @override
  String get tripDetail_returnJourneyOptional =>
      'This return route is optional. Loads are assigned only after you accept the complete proposal.';

  @override
  String get tripDetail_returnJourneyAdded =>
      'Return loads are attached to this trip.';

  @override
  String get tripDetail_returnJourneyAccept => 'Accept return journey';

  @override
  String get tripDetail_returnJourneyProfit => 'Estimated return profit';

  @override
  String get tripDetail_returnJourneyStops => 'Optimized return stops';

  @override
  String get tripDetail_pickupStop => 'Pickup';

  @override
  String get tripDetail_deliveryStop => 'Delivery';

  @override
  String get tripDetail_stopSequenceSubtitle => 'Pick-ups before drop-offs';

  @override
  String get tripDetail_scheduledStop => 'Planned stop';

  @override
  String get tripDetail_cargoOnTrip => 'Cargo on this trip';

  @override
  String get tripDetail_cargoListSubtitle => 'Loads linked to this trip';

  @override
  String get tripDetail_noCargoAttached => 'No cargo attached';

  @override
  String get tripDetail_noCargoAttachedMsg =>
      'Accepted loads linked to this trip will appear here.';

  @override
  String get tripDetail_openRouteControl => 'Open route control';

  @override
  String get tripDetail_routeChange => 'Route change';

  @override
  String get tripDetail_updateRemainingStops => 'Update remaining stops';

  @override
  String get tripDetail_cancelThisTrip => 'Cancel this trip';

  @override
  String get tripDetail_viewReturnLoads => 'View return loads';

  @override
  String get match_title => 'Matching drivers';

  @override
  String get match_notAvailable =>
      'This request is no longer available for matching.';

  @override
  String match_driversFit(int count) {
    return '$count drivers fit this load';
  }

  @override
  String get match_driversFitMsg =>
      'Space and arrival time are live from the server. Assigning a driver updates both screens.';

  @override
  String get match_nearbyDrivers => 'Nearby drivers';

  @override
  String match_shownCount(int count) {
    return '$count shown';
  }

  @override
  String get match_bestOverall => 'Best overall';

  @override
  String get match_fitsCapacity => 'Enough space';

  @override
  String get match_nearestFirst => 'Nearest first';

  @override
  String get match_noDriverFits => 'No driver fits yet';

  @override
  String match_noDriverFitsMsg(int weightKg) {
    return 'No nearby vehicle can take $weightKg kg right now. Try Best overall.';
  }

  @override
  String get match_showAllDrivers => 'Show all drivers';

  @override
  String get match_fitsLoad => 'Fits this load';

  @override
  String get match_capacityShort => 'Not enough space';

  @override
  String get match_estimatedValue => 'Estimated price';

  @override
  String get match_tooSmall => 'Too small';

  @override
  String get match_liveMatchingTitle => 'Live matching';

  @override
  String get match_liveMatchingMsg =>
      'Ratings and arrival times help you choose the right driver for your load.';

  @override
  String get match_assigningDriver => 'Assigning driver…';

  @override
  String get match_syncingDashboards => 'Updating both screens.';

  @override
  String get match_confirmAssignment => 'Confirm driver';

  @override
  String get js_title => 'Journey setup';

  @override
  String js_enterField(String label) {
    return 'Enter $label';
  }

  @override
  String js_enterValidField(String label) {
    return 'Enter a valid $label';
  }

  @override
  String get js_chooseStartDest => 'Choose both a start and drop-off place.';

  @override
  String get js_differentTowns => 'Start and drop-off must be different towns.';

  @override
  String js_couldNotSaveVehicle(String error) {
    return 'Could not save vehicle details: $error';
  }

  @override
  String js_journeySaved(int km) {
    return 'Journey saved • $km km direct.';
  }

  @override
  String get js_formReset => 'Journey form reset.';

  @override
  String get js_bannerTitle => 'This plan helps match loads';

  @override
  String get js_bannerMsg =>
      'The optimizer uses your starting point, departure time, and vehicle capacity to suggest feasible multi-load trips.';

  @override
  String get js_routeSection => 'Route';

  @override
  String get js_routeSubtitle =>
      'The destination helps estimate your trip-time limit';

  @override
  String get js_startLocation => 'Start place';

  @override
  String get js_selectStart => 'Select start place';

  @override
  String get js_destination => 'End place';

  @override
  String get js_selectDest => 'Select end place';

  @override
  String js_kmDirect(int km) {
    return '$km km direct';
  }

  @override
  String get js_departureSection => 'Departure';

  @override
  String get js_departureSubtitle =>
      'Pick-up times are checked against this time';

  @override
  String get js_departureDate => 'Departure date';

  @override
  String get js_departureTime => 'Departure time';

  @override
  String get js_vehicleSection => 'Vehicle & limits';

  @override
  String get js_vehicleSubtitle =>
      'Used to check truck space and extra distance';

  @override
  String get js_vehicleType => 'Vehicle type';

  @override
  String js_vehicleOption(String label, int kg) {
    return '$label • $kg kg';
  }

  @override
  String get js_regNumber => 'Registration number';

  @override
  String get js_enterRegNumber => 'Enter a registration number';

  @override
  String get js_capacityKg => 'Capacity (kg)';

  @override
  String get js_capacityKgField => 'capacity in kg';

  @override
  String get js_capacityM3 => 'Space (m³)';

  @override
  String get js_capacityM3Field => 'space in m³';

  @override
  String get js_fuelType => 'Fuel type';

  @override
  String get js_fuelDiesel => 'Diesel';

  @override
  String get js_fuelPetrol => 'Petrol';

  @override
  String get js_fuelCng => 'CNG';

  @override
  String get js_fuelElectric => 'Electric';

  @override
  String get js_maxDetour => 'Extra distance limit';

  @override
  String js_kmLabel(int km) {
    return '$km km';
  }

  @override
  String get js_detourHelper =>
      'Loads that add more than this distance are skipped.';

  @override
  String get js_routePref => 'Route preference';

  @override
  String get js_prefFastest => 'Fastest route';

  @override
  String get js_prefHighway => 'Highway preferred';

  @override
  String get js_prefAvoidCity => 'Avoid city centre';

  @override
  String get js_timeBudgetTitle => 'Trip time limit';

  @override
  String get js_directDistance => 'Direct road distance';

  @override
  String get js_directEta => 'Direct travel time';

  @override
  String get js_maxDuration => 'Max trip time';

  @override
  String get js_timeBudgetNote =>
      'Maximum trip time is 1.5x the direct travel time.';

  @override
  String get js_saveNote =>
      'Saving runs the optimizer and shows proposed trips. Shipments are booked only after you accept a trip.';

  @override
  String get js_saving => 'Saving…';

  @override
  String get js_findRoute => 'Save route and find loads';

  @override
  String get js_saveOnly => 'Save journey only';

  @override
  String get js_resetForm => 'Reset to default';

  @override
  String get rc_title => 'Route control';

  @override
  String get rc_dynamicTitle => 'Route control';

  @override
  String get rc_tripNotFoundMsg => 'Route control needs an active trip.';

  @override
  String get rc_incidentRoadBlock => 'Road blockage';

  @override
  String get rc_incidentRoadBlockDesc =>
      'Use this if a road on your route is blocked and you need an alternate way.';

  @override
  String get rc_incidentDriver => 'Vehicle trouble';

  @override
  String get rc_incidentDriverDesc =>
      'Use this if your vehicle has trouble and you need a slower or safer route.';

  @override
  String get rc_incidentBridge => 'Bridge closed';

  @override
  String get rc_incidentBridgeDesc =>
      'A bridge on the route is closed. The detour may take longer than planned.';

  @override
  String get rc_rerouted => 'Rerouted';

  @override
  String get rc_incident => 'Issue';

  @override
  String get rc_monitoring => 'Active';

  @override
  String get rc_monitoringOn => 'Route check';

  @override
  String get rc_monitoringDesc =>
      'See how a road blockage, vehicle trouble, or closed bridge changes your estimated distance and time.';

  @override
  String get rc_checkIssue => 'Check route issue';

  @override
  String get rc_checkIssueSub => 'See estimated impact on your trip';

  @override
  String rc_altSummary(String km, int min) {
    return 'Est. +$km km • +$min min alternate route';
  }

  @override
  String get rc_openAlert => 'Open route alert';

  @override
  String rc_detected(String label) {
    return '$label reported';
  }

  @override
  String get rc_impactTitle => 'Impact if rerouted';

  @override
  String get rc_duration => 'Duration';

  @override
  String get rc_timeBudget => 'Time limit';

  @override
  String get rc_budgetFormula => '1.5x direct time';

  @override
  String rc_altRouteLine(String start, String end) {
    return 'Alternate: $start → Nelamangala → Doddaballapur → $end.';
  }

  @override
  String get rc_noFeasibleRoute => 'No workable route found';

  @override
  String rc_noFeasibleDesc(String newDur, String budgetDur) {
    return 'The alternate route takes $newDur, which is over the $budgetDur limit. Keep the current route and reschedule affected stops.';
  }

  @override
  String get rc_keepCurrentRoute => 'Keep current route';

  @override
  String get rc_keepCurrent => 'Keep current';

  @override
  String get rc_applying => 'Applying…';

  @override
  String get rc_acceptAlt => 'Accept new route';

  @override
  String get rc_dashedLineNote => 'The dashed line shows the proposed detour.';

  @override
  String get rc_confirmedTitle => 'New route confirmed';

  @override
  String rc_confirmedMsg(String tripId, int km, String duration) {
    return '$tripId now uses the new route ($km km • $duration).';
  }

  @override
  String rc_confirmedSnack(String km, int min) {
    return 'New route confirmed • +$km km, +$min min.';
  }

  @override
  String get rc_resetScenario => 'Reset';

  @override
  String get rc_deviationAlert => 'Route alert';

  @override
  String get rc_backToDetails => 'Back to trip details';

  @override
  String get rc_liveNotConnected =>
      'Live road traffic monitoring is not connected yet.';

  @override
  String get postReqStep1Question => 'What are you moving?';

  @override
  String get postReqStep2Question => 'From where, to where?';

  @override
  String get postReqStep3Question => 'When should we pick it up?';

  @override
  String get postReqReviewTitle => 'Review & Send';

  @override
  String postReqYouPay(String amount) {
    return 'You pay $amount';
  }

  @override
  String get postReqSeeDetails => 'See details';

  @override
  String get postReqMoreOptions => 'More options';

  @override
  String get postReqMoreOptionsHint =>
      'Spoils quickly, vehicle type, share truck, notes';

  @override
  String get postReqToday => 'Today';

  @override
  String get postReqTomorrow => 'Tomorrow';

  @override
  String get postReqPickDate => 'Pick a date';

  @override
  String get postReqSwapLocations => 'Swap places';

  @override
  String get postReqSendRequest => 'Send request';

  @override
  String get postReqDecreaseQty => 'Decrease';

  @override
  String get postReqIncreaseQty => 'Increase';

  @override
  String get postReqCatVegetables => 'Vegetables';

  @override
  String get postReqCatFruits => 'Fruits';

  @override
  String get postReqCatGrain => 'Grain';

  @override
  String get postReqCatDairy => 'Milk & dairy';

  @override
  String get postReqCatOther => 'Other';

  @override
  String get postReqItemNameOptional => 'Item name (optional)';

  @override
  String get postReqRoutePreview => 'Route preview';

  @override
  String get phone_callDriver => 'Call driver';

  @override
  String get phone_callSender => 'Call sender';

  @override
  String get phone_shareWhatsApp => 'Share on WhatsApp';

  @override
  String get phone_couldNotCall => 'Could not open phone app.';

  @override
  String get phone_couldNotWhatsApp => 'Could not open WhatsApp.';

  @override
  String phone_whatsappLoadMessage(
    String id,
    String goods,
    int weightKg,
    String pickup,
    String destination,
  ) {
    return 'RaahSetu load $id: $goods ($weightKg kg) from $pickup to $destination.';
  }

  @override
  String phone_whatsappTripMessage(
    String id,
    String start,
    String end,
    int km,
  ) {
    return 'RaahSetu trip $id: $start to $end ($km km).';
  }

  @override
  String get postReqCatFlowers => 'Flowers';

  @override
  String get postReqStep1Helper =>
      'Pick what you are sending and how much it weighs.';

  @override
  String get postReqStep2Helper => 'Choose the pickup and drop towns.';

  @override
  String get postReqStep3Helper =>
      'Pick your pickup day. Add extra options if needed.';

  @override
  String get postReqReviewHelper =>
      'Check your price and trip details before sending.';

  @override
  String get postReqUnitKg => 'kg';

  @override
  String get postReqUnitTonne => 'tonne';

  @override
  String get postReqChipOneTonne => '1 tonne';

  @override
  String get postReqSelectBothTowns =>
      'Pick both pickup and drop towns to continue.';

  @override
  String get postReqSuccessTitle => 'Request sent!';

  @override
  String get postReqSuccessSubtitle =>
      'Nearby drivers can now see your load and respond.';

  @override
  String get postReqTrackMyRequest => 'Track my request';

  @override
  String get postReqViewRequest => 'View request';

  @override
  String get postReqTodaySubtitle => 'Ready for pickup today';

  @override
  String get postReqTomorrowSubtitle => 'Schedule for tomorrow';

  @override
  String get postReqPickDateSubtitle => 'Choose another day';

  @override
  String get mapFrom => 'From';

  @override
  String get mapTo => 'To';

  @override
  String mapDistanceAndTime(int km, String time) {
    return '$km km, about $time';
  }

  @override
  String get mapApproxRoute => 'Showing approximate route';

  @override
  String get mapRecenter => 'Recenter map';

  @override
  String get mapOsmAttribution => '© OpenStreetMap';

  @override
  String get mapTapTownHint =>
      'Tap a town on the map or below to set pickup and drop.';

  @override
  String get errorNotFound =>
      'We could not find that trip. Please refresh and try again.';

  @override
  String get errorConflict =>
      'This trip cannot be updated right now. Check its status and try again.';

  @override
  String get errorInvalidInput =>
      'Please check the numbers entered and try again.';

  @override
  String get tripFallbackLabel => 'Trip';

  @override
  String get tripDetail_tripIdLabel => 'Trip ID';

  @override
  String dev_delayWhatsappMessage(String route, String reason) {
    return 'RaahSetu update for $route: delayed due to $reason.';
  }
}
