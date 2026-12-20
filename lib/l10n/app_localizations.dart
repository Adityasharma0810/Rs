import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart' show GlobalMaterialLocalizations;
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_hi.dart';
import 'app_localizations_kn.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegates.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        ...GlobalMaterialLocalizations.delegates,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('hi'),
    Locale('kn'),
  ];

  /// No description provided for @authMobile.
  ///
  /// In en, this message translates to:
  /// **'Mobile number'**
  String get authMobile;

  /// No description provided for @authGetOtp.
  ///
  /// In en, this message translates to:
  /// **'Get OTP'**
  String get authGetOtp;

  /// No description provided for @authEnterOtp.
  ///
  /// In en, this message translates to:
  /// **'Enter the OTP'**
  String get authEnterOtp;

  /// No description provided for @authOtpMismatch.
  ///
  /// In en, this message translates to:
  /// **'Enter the six digits shown above.'**
  String get authOtpMismatch;

  /// No description provided for @authInvalidMobile.
  ///
  /// In en, this message translates to:
  /// **'Enter a 10-digit Indian mobile number starting with 6, 7, 8 or 9.'**
  String get authInvalidMobile;

  /// No description provided for @speechUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Speech recognition is unavailable. Check your connection or language pack, switch languages or type below.'**
  String get speechUnavailable;

  /// No description provided for @handoffStart.
  ///
  /// In en, this message translates to:
  /// **'Start trip'**
  String get handoffStart;

  /// No description provided for @handoffFinish.
  ///
  /// In en, this message translates to:
  /// **'Complete trip'**
  String get handoffFinish;

  /// No description provided for @pickupCode.
  ///
  /// In en, this message translates to:
  /// **'Pickup OTP'**
  String get pickupCode;

  /// No description provided for @deliveryCode.
  ///
  /// In en, this message translates to:
  /// **'Final delivery OTP'**
  String get deliveryCode;

  /// No description provided for @demoCode.
  ///
  /// In en, this message translates to:
  /// **'Demo only · No SMS sent'**
  String get demoCode;

  /// No description provided for @codeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Incorrect OTP. Enter the correct four digits.'**
  String get codeInvalid;

  /// No description provided for @tripAllLoads.
  ///
  /// In en, this message translates to:
  /// **'This updates every shipment on the trip.'**
  String get tripAllLoads;

  /// No description provided for @driverShare.
  ///
  /// In en, this message translates to:
  /// **'Share driver details'**
  String get driverShare;

  /// No description provided for @driverNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Driver'**
  String get driverNameLabel;

  /// No description provided for @driverContact.
  ///
  /// In en, this message translates to:
  /// **'Driver phone'**
  String get driverContact;

  /// No description provided for @driverVehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get driverVehicle;

  /// No description provided for @senderNumber.
  ///
  /// In en, this message translates to:
  /// **'Sender phone (optional)'**
  String get senderNumber;

  /// No description provided for @senderHint.
  ///
  /// In en, this message translates to:
  /// **'Leave blank to pick a contact. Check the recipient before sending.'**
  String get senderHint;

  /// No description provided for @shareSmsError.
  ///
  /// In en, this message translates to:
  /// **'Could not open Messages. Copy the details instead.'**
  String get shareSmsError;

  /// No description provided for @copyDetails.
  ///
  /// In en, this message translates to:
  /// **'Copy details'**
  String get copyDetails;

  /// No description provided for @micUnavailable.
  ///
  /// In en, this message translates to:
  /// **'No audio received. If another app is using the mic, release it or share your screen without mic audio. Retry or type below.'**
  String get micUnavailable;

  /// No description provided for @micPermission.
  ///
  /// In en, this message translates to:
  /// **'Check microphone permission and speech recognition, then retry or type.'**
  String get micPermission;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'RaahSetu'**
  String get appName;

  /// No description provided for @loading.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loading;

  /// No description provided for @retry.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get retry;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @confirm.
  ///
  /// In en, this message translates to:
  /// **'Confirm'**
  String get confirm;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get next;

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @yes.
  ///
  /// In en, this message translates to:
  /// **'Yes'**
  String get yes;

  /// No description provided for @no.
  ///
  /// In en, this message translates to:
  /// **'No'**
  String get no;

  /// No description provided for @search.
  ///
  /// In en, this message translates to:
  /// **'Search'**
  String get search;

  /// No description provided for @clearSearch.
  ///
  /// In en, this message translates to:
  /// **'Clear search'**
  String get clearSearch;

  /// No description provided for @viewDetails.
  ///
  /// In en, this message translates to:
  /// **'See details'**
  String get viewDetails;

  /// No description provided for @somethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get somethingWentWrong;

  /// No description provided for @errorNoInternet.
  ///
  /// In en, this message translates to:
  /// **'No internet. Check your connection and try again.'**
  String get errorNoInternet;

  /// No description provided for @errorServerBusy.
  ///
  /// In en, this message translates to:
  /// **'The server is busy. Please try again in a moment.'**
  String get errorServerBusy;

  /// No description provided for @errorSessionExpired.
  ///
  /// In en, this message translates to:
  /// **'Your session has expired. Please sign in again.'**
  String get errorSessionExpired;

  /// No description provided for @errorNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'You are not allowed to do this. Please sign in with the right account.'**
  String get errorNotAllowed;

  /// No description provided for @errorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Please try again.'**
  String get errorGeneric;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get languageTitle;

  /// No description provided for @languageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You can change this later in Profile.'**
  String get languageSubtitle;

  /// No description provided for @languageKannada.
  ///
  /// In en, this message translates to:
  /// **'ಕನ್ನಡ'**
  String get languageKannada;

  /// No description provided for @languageHindi.
  ///
  /// In en, this message translates to:
  /// **'हिन्दी'**
  String get languageHindi;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languageKannadaLabel.
  ///
  /// In en, this message translates to:
  /// **'Kannada'**
  String get languageKannadaLabel;

  /// No description provided for @languageHindiLabel.
  ///
  /// In en, this message translates to:
  /// **'Hindi'**
  String get languageHindiLabel;

  /// No description provided for @languageEnglishLabel.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglishLabel;

  /// No description provided for @profileLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get profileLanguage;

  /// No description provided for @changeLanguage.
  ///
  /// In en, this message translates to:
  /// **'Change language'**
  String get changeLanguage;

  /// No description provided for @navHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navHome;

  /// No description provided for @navRequests.
  ///
  /// In en, this message translates to:
  /// **'Requests'**
  String get navRequests;

  /// No description provided for @navExplore.
  ///
  /// In en, this message translates to:
  /// **'Loads'**
  String get navExplore;

  /// No description provided for @navAlerts.
  ///
  /// In en, this message translates to:
  /// **'Alerts'**
  String get navAlerts;

  /// No description provided for @navProfile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get navProfile;

  /// No description provided for @navDashboard.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get navDashboard;

  /// No description provided for @navFindLoads.
  ///
  /// In en, this message translates to:
  /// **'Find loads'**
  String get navFindLoads;

  /// No description provided for @navMyTrips.
  ///
  /// In en, this message translates to:
  /// **'Trips'**
  String get navMyTrips;

  /// No description provided for @navEarnings.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get navEarnings;

  /// No description provided for @statusWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for driver'**
  String get statusWaiting;

  /// No description provided for @statusPooling.
  ///
  /// In en, this message translates to:
  /// **'Sharing truck'**
  String get statusPooling;

  /// No description provided for @statusMatched.
  ///
  /// In en, this message translates to:
  /// **'Driver assigned'**
  String get statusMatched;

  /// No description provided for @statusInTransit.
  ///
  /// In en, this message translates to:
  /// **'On the way'**
  String get statusInTransit;

  /// No description provided for @statusDelivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get statusDelivered;

  /// No description provided for @statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get statusCancelled;

  /// No description provided for @urgencyStandard.
  ///
  /// In en, this message translates to:
  /// **'Normal'**
  String get urgencyStandard;

  /// No description provided for @urgencyPriority.
  ///
  /// In en, this message translates to:
  /// **'Urgent'**
  String get urgencyPriority;

  /// No description provided for @urgencyCritical.
  ///
  /// In en, this message translates to:
  /// **'Very urgent'**
  String get urgencyCritical;

  /// No description provided for @urgencyQuestion.
  ///
  /// In en, this message translates to:
  /// **'How urgent is this load?'**
  String get urgencyQuestion;

  /// No description provided for @categoryVegetables.
  ///
  /// In en, this message translates to:
  /// **'Vegetables'**
  String get categoryVegetables;

  /// No description provided for @categoryFruits.
  ///
  /// In en, this message translates to:
  /// **'Fruits'**
  String get categoryFruits;

  /// No description provided for @categoryGrain.
  ///
  /// In en, this message translates to:
  /// **'Grain'**
  String get categoryGrain;

  /// No description provided for @categoryDairy.
  ///
  /// In en, this message translates to:
  /// **'Milk & dairy'**
  String get categoryDairy;

  /// No description provided for @categoryFarm.
  ///
  /// In en, this message translates to:
  /// **'Farm supplies'**
  String get categoryFarm;

  /// No description provided for @categoryBuilding.
  ///
  /// In en, this message translates to:
  /// **'Building materials'**
  String get categoryBuilding;

  /// No description provided for @categoryPackaged.
  ///
  /// In en, this message translates to:
  /// **'Packaged goods'**
  String get categoryPackaged;

  /// No description provided for @categoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get categoryOther;

  /// No description provided for @unitKilograms.
  ///
  /// In en, this message translates to:
  /// **'Kilograms'**
  String get unitKilograms;

  /// No description provided for @unitQuintals.
  ///
  /// In en, this message translates to:
  /// **'Quintals'**
  String get unitQuintals;

  /// No description provided for @unitTonnes.
  ///
  /// In en, this message translates to:
  /// **'Tonnes'**
  String get unitTonnes;

  /// No description provided for @unitPackages.
  ///
  /// In en, this message translates to:
  /// **'Packages'**
  String get unitPackages;

  /// No description provided for @unitCubicMetres.
  ///
  /// In en, this message translates to:
  /// **'Cubic metres'**
  String get unitCubicMetres;

  /// No description provided for @unitKgShort.
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get unitKgShort;

  /// No description provided for @unitQuintalShort.
  ///
  /// In en, this message translates to:
  /// **'q'**
  String get unitQuintalShort;

  /// No description provided for @unitTonneShort.
  ///
  /// In en, this message translates to:
  /// **'t'**
  String get unitTonneShort;

  /// No description provided for @unitPackageShort.
  ///
  /// In en, this message translates to:
  /// **'pkg'**
  String get unitPackageShort;

  /// No description provided for @unitCubicShort.
  ///
  /// In en, this message translates to:
  /// **'m³'**
  String get unitCubicShort;

  /// No description provided for @vehicleAny.
  ///
  /// In en, this message translates to:
  /// **'Any vehicle'**
  String get vehicleAny;

  /// No description provided for @vehicleMiniTruck.
  ///
  /// In en, this message translates to:
  /// **'Mini truck'**
  String get vehicleMiniTruck;

  /// No description provided for @vehiclePickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get vehiclePickup;

  /// No description provided for @vehicleTempo.
  ///
  /// In en, this message translates to:
  /// **'Tempo'**
  String get vehicleTempo;

  /// No description provided for @vehicleFiveTonne.
  ///
  /// In en, this message translates to:
  /// **'5-tonne truck'**
  String get vehicleFiveTonne;

  /// No description provided for @vehicleContainer.
  ///
  /// In en, this message translates to:
  /// **'Closed container'**
  String get vehicleContainer;

  /// No description provided for @vehicleTractor.
  ///
  /// In en, this message translates to:
  /// **'Tractor + trailer'**
  String get vehicleTractor;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Move anything.\nAnywhere. Smarter.'**
  String get welcomeTitle;

  /// No description provided for @welcomeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'An intelligent freight platform connecting businesses, farmers and independent transporters — filling the empty space on every return trip.'**
  String get welcomeSubtitle;

  /// No description provided for @welcomeAccountRequired.
  ///
  /// In en, this message translates to:
  /// **'ACCOUNT REQUIRED'**
  String get welcomeAccountRequired;

  /// No description provided for @welcomeRolePrompt.
  ///
  /// In en, this message translates to:
  /// **'How will you use RaahSetu?'**
  String get welcomeRolePrompt;

  /// No description provided for @welcomeRoleHelp.
  ///
  /// In en, this message translates to:
  /// **'Choose a role to enter its dashboard. You can switch anytime from Profile.'**
  String get welcomeRoleHelp;

  /// No description provided for @welcomeRequesterTitle.
  ///
  /// In en, this message translates to:
  /// **'I need to move goods'**
  String get welcomeRequesterTitle;

  /// No description provided for @welcomeRequesterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Businesses, farmers, traders and warehouses post loads and compare transparent prices.'**
  String get welcomeRequesterSubtitle;

  /// No description provided for @welcomeRequesterTag1.
  ///
  /// In en, this message translates to:
  /// **'Post loads'**
  String get welcomeRequesterTag1;

  /// No description provided for @welcomeRequesterTag2.
  ///
  /// In en, this message translates to:
  /// **'Track trips'**
  String get welcomeRequesterTag2;

  /// No description provided for @welcomeRequesterTag3.
  ///
  /// In en, this message translates to:
  /// **'Share the truck and save money'**
  String get welcomeRequesterTag3;

  /// No description provided for @welcomePorterTitle.
  ///
  /// In en, this message translates to:
  /// **'I drive a goods vehicle'**
  String get welcomePorterTitle;

  /// No description provided for @welcomePorterSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Drivers fill empty truck space, carry shared loads, and earn more per trip.'**
  String get welcomePorterSubtitle;

  /// No description provided for @welcomePorterTag1.
  ///
  /// In en, this message translates to:
  /// **'Find loads'**
  String get welcomePorterTag1;

  /// No description provided for @welcomePorterTag2.
  ///
  /// In en, this message translates to:
  /// **'Plan routes'**
  String get welcomePorterTag2;

  /// No description provided for @welcomePorterTag3.
  ///
  /// In en, this message translates to:
  /// **'Return cargo'**
  String get welcomePorterTag3;

  /// No description provided for @welcomeContinueRequester.
  ///
  /// In en, this message translates to:
  /// **'Continue as Sender'**
  String get welcomeContinueRequester;

  /// No description provided for @welcomeContinuePorter.
  ///
  /// In en, this message translates to:
  /// **'Continue as Driver'**
  String get welcomeContinuePorter;

  /// No description provided for @welcomeSignIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in to continue'**
  String get welcomeSignIn;

  /// No description provided for @welcomePrivacy.
  ///
  /// In en, this message translates to:
  /// **'Easy sign-in with your phone or email'**
  String get welcomePrivacy;

  /// No description provided for @welcomeEmptyKm.
  ///
  /// In en, this message translates to:
  /// **'38 km saved'**
  String get welcomeEmptyKm;

  /// No description provided for @welcomeSharedRoute.
  ///
  /// In en, this message translates to:
  /// **'Shared truck route'**
  String get welcomeSharedRoute;

  /// No description provided for @signIn.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signIn;

  /// No description provided for @signInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Use your email and password.'**
  String get signInSubtitle;

  /// No description provided for @email.
  ///
  /// In en, this message translates to:
  /// **'Email'**
  String get email;

  /// No description provided for @password.
  ///
  /// In en, this message translates to:
  /// **'Password'**
  String get password;

  /// No description provided for @signInButton.
  ///
  /// In en, this message translates to:
  /// **'Sign in'**
  String get signInButton;

  /// No description provided for @createAccount.
  ///
  /// In en, this message translates to:
  /// **'Create account'**
  String get createAccount;

  /// No description provided for @createAccountSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sign up with email and password.'**
  String get createAccountSubtitle;

  /// No description provided for @passwordMin.
  ///
  /// In en, this message translates to:
  /// **'Password (min 6 chars)'**
  String get passwordMin;

  /// No description provided for @signUp.
  ///
  /// In en, this message translates to:
  /// **'Sign up'**
  String get signUp;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In en, this message translates to:
  /// **'Already have an account? Sign in'**
  String get alreadyHaveAccount;

  /// No description provided for @authInvalidEmail.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid email address.'**
  String get authInvalidEmail;

  /// No description provided for @authPasswordRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter your password.'**
  String get authPasswordRequired;

  /// No description provided for @authPasswordTooShort.
  ///
  /// In en, this message translates to:
  /// **'Use at least 6 characters for your password.'**
  String get authPasswordTooShort;

  /// No description provided for @authConnectionError.
  ///
  /// In en, this message translates to:
  /// **'Could not reach the sign-in service. Check your internet connection and try again.'**
  String get authConnectionError;

  /// No description provided for @authInvalidCredentials.
  ///
  /// In en, this message translates to:
  /// **'Email or password is incorrect.'**
  String get authInvalidCredentials;

  /// No description provided for @authConfirmEmail.
  ///
  /// In en, this message translates to:
  /// **'Check your inbox to confirm your email, then sign in.'**
  String get authConfirmEmail;

  /// No description provided for @authRateLimit.
  ///
  /// In en, this message translates to:
  /// **'Too many attempts. Wait a moment and try again.'**
  String get authRateLimit;

  /// No description provided for @authUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Sign-in is unavailable right now. Try again in a moment.'**
  String get authUnavailable;

  /// No description provided for @accountCreated.
  ///
  /// In en, this message translates to:
  /// **'Account created. If email confirmation is enabled, confirm your email then sign in. Otherwise, continue.'**
  String get accountCreated;

  /// No description provided for @completeProfile.
  ///
  /// In en, this message translates to:
  /// **'Complete your profile'**
  String get completeProfile;

  /// No description provided for @completeProfileSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your role and tell us a bit about you.'**
  String get completeProfileSubtitle;

  /// No description provided for @iAmA.
  ///
  /// In en, this message translates to:
  /// **'I am a'**
  String get iAmA;

  /// No description provided for @shipperRequester.
  ///
  /// In en, this message translates to:
  /// **'Sender'**
  String get shipperRequester;

  /// No description provided for @transporterDriver.
  ///
  /// In en, this message translates to:
  /// **'Driver'**
  String get transporterDriver;

  /// No description provided for @fullNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Please enter your name.'**
  String get fullNameRequired;

  /// No description provided for @fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name *'**
  String get fullName;

  /// No description provided for @phoneOptional.
  ///
  /// In en, this message translates to:
  /// **'Phone (optional)'**
  String get phoneOptional;

  /// No description provided for @configNotReady.
  ///
  /// In en, this message translates to:
  /// **'RaahSetu is not ready'**
  String get configNotReady;

  /// No description provided for @configHelp.
  ///
  /// In en, this message translates to:
  /// **'Ask your technical team to check the app settings, then install the app again.'**
  String get configHelp;

  /// No description provided for @selectLocationTitle.
  ///
  /// In en, this message translates to:
  /// **'Select a location'**
  String get selectLocationTitle;

  /// No description provided for @illustrativeLocations.
  ///
  /// In en, this message translates to:
  /// **'Locations across the Bengaluru rural belt.'**
  String get illustrativeLocations;

  /// No description provided for @searchMandiTown.
  ///
  /// In en, this message translates to:
  /// **'Search mandi, town or warehouse'**
  String get searchMandiTown;

  /// No description provided for @noLocationMatches.
  ///
  /// In en, this message translates to:
  /// **'No location matches “{query}”.'**
  String noLocationMatches(String query);

  /// No description provided for @chooseLocationHint.
  ///
  /// In en, this message translates to:
  /// **'Choose a location'**
  String get chooseLocationHint;

  /// No description provided for @selectDate.
  ///
  /// In en, this message translates to:
  /// **'Select a date'**
  String get selectDate;

  /// No description provided for @stepOf.
  ///
  /// In en, this message translates to:
  /// **'Step {current} of {total}'**
  String stepOf(int current, int total);

  /// No description provided for @pickupLocation.
  ///
  /// In en, this message translates to:
  /// **'From where?'**
  String get pickupLocation;

  /// No description provided for @deliveryLocation.
  ///
  /// In en, this message translates to:
  /// **'To where?'**
  String get deliveryLocation;

  /// No description provided for @selectPickupLocation.
  ///
  /// In en, this message translates to:
  /// **'Choose pickup place'**
  String get selectPickupLocation;

  /// No description provided for @selectDeliveryLocation.
  ///
  /// In en, this message translates to:
  /// **'Choose delivery place'**
  String get selectDeliveryLocation;

  /// No description provided for @standard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get standard;

  /// No description provided for @shared.
  ///
  /// In en, this message translates to:
  /// **'Shared'**
  String get shared;

  /// No description provided for @perishable.
  ///
  /// In en, this message translates to:
  /// **'Spoils quickly'**
  String get perishable;

  /// No description provided for @loadingMessage.
  ///
  /// In en, this message translates to:
  /// **'Loading…'**
  String get loadingMessage;

  /// No description provided for @noInternetTitle.
  ///
  /// In en, this message translates to:
  /// **'No internet'**
  String get noInternetTitle;

  /// No description provided for @serverBusyTitle.
  ///
  /// In en, this message translates to:
  /// **'Server busy'**
  String get serverBusyTitle;

  /// No description provided for @sessionExpiredTitle.
  ///
  /// In en, this message translates to:
  /// **'Session expired'**
  String get sessionExpiredTitle;

  /// No description provided for @notAllowedTitle.
  ///
  /// In en, this message translates to:
  /// **'Not allowed'**
  String get notAllowedTitle;

  /// No description provided for @genericErrorTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get genericErrorTitle;

  /// No description provided for @locationTumakuru.
  ///
  /// In en, this message translates to:
  /// **'Tumakuru'**
  String get locationTumakuru;

  /// No description provided for @locationHoskote.
  ///
  /// In en, this message translates to:
  /// **'Hoskote'**
  String get locationHoskote;

  /// No description provided for @locationBengaluru.
  ///
  /// In en, this message translates to:
  /// **'Bengaluru'**
  String get locationBengaluru;

  /// No description provided for @locationDevanahalli.
  ///
  /// In en, this message translates to:
  /// **'Devanahalli'**
  String get locationDevanahalli;

  /// No description provided for @locationDoddaballapur.
  ///
  /// In en, this message translates to:
  /// **'Doddaballapur'**
  String get locationDoddaballapur;

  /// No description provided for @locationNelamangala.
  ///
  /// In en, this message translates to:
  /// **'Nelamangala'**
  String get locationNelamangala;

  /// No description provided for @locationChikkaballapur.
  ///
  /// In en, this message translates to:
  /// **'Chikkaballapur'**
  String get locationChikkaballapur;

  /// No description provided for @locationRamanagara.
  ///
  /// In en, this message translates to:
  /// **'Ramanagara'**
  String get locationRamanagara;

  /// No description provided for @locationJigani.
  ///
  /// In en, this message translates to:
  /// **'Jigani'**
  String get locationJigani;

  /// No description provided for @locationWhitefield.
  ///
  /// In en, this message translates to:
  /// **'Whitefield'**
  String get locationWhitefield;

  /// No description provided for @locationPeenya.
  ///
  /// In en, this message translates to:
  /// **'Peenya'**
  String get locationPeenya;

  /// No description provided for @locationBidadi.
  ///
  /// In en, this message translates to:
  /// **'Bidadi'**
  String get locationBidadi;

  /// No description provided for @locationMagadi.
  ///
  /// In en, this message translates to:
  /// **'Magadi'**
  String get locationMagadi;

  /// No description provided for @introSendLoad.
  ///
  /// In en, this message translates to:
  /// **'Send a load'**
  String get introSendLoad;

  /// No description provided for @introDriverAccepts.
  ///
  /// In en, this message translates to:
  /// **'Driver accepts'**
  String get introDriverAccepts;

  /// No description provided for @introTrack.
  ///
  /// In en, this message translates to:
  /// **'Track the truck'**
  String get introTrack;

  /// No description provided for @introSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get introSkip;

  /// No description provided for @introNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get introNext;

  /// No description provided for @introStart.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get introStart;

  /// No description provided for @splashTagline.
  ///
  /// In en, this message translates to:
  /// **'Connecting Every Load.\nCompleting Every Journey.'**
  String get splashTagline;

  /// No description provided for @welcomeEmptyKmAvoided.
  ///
  /// In en, this message translates to:
  /// **'38 empty km avoided'**
  String get welcomeEmptyKmAvoided;

  /// No description provided for @authErrorGeneric.
  ///
  /// In en, this message translates to:
  /// **'Could not sign in. Check your details and try again.'**
  String get authErrorGeneric;

  /// No description provided for @authErrorSignUp.
  ///
  /// In en, this message translates to:
  /// **'Could not create the account. Check your details and try again.'**
  String get authErrorSignUp;

  /// No description provided for @routeNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'This road leads nowhere'**
  String get routeNotFoundTitle;

  /// No description provided for @routeNotFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'The app could not find “{path}”.'**
  String routeNotFoundMessage(String path);

  /// No description provided for @goHome.
  ///
  /// In en, this message translates to:
  /// **'Go to app home'**
  String get goHome;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @notProvided.
  ///
  /// In en, this message translates to:
  /// **'Not provided'**
  String get notProvided;

  /// No description provided for @notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get notSet;

  /// No description provided for @personalInformation.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get personalInformation;

  /// No description provided for @trips.
  ///
  /// In en, this message translates to:
  /// **'Trips'**
  String get trips;

  /// No description provided for @totalTrips.
  ///
  /// In en, this message translates to:
  /// **'Total trips'**
  String get totalTrips;

  /// No description provided for @active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get active;

  /// No description provided for @account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get account;

  /// No description provided for @security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get security;

  /// No description provided for @termsConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get termsConditions;

  /// No description provided for @securityComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Security settings coming soon.'**
  String get securityComingSoon;

  /// No description provided for @termsComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions coming soon.'**
  String get termsComingSoon;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'Freight that finds its way'**
  String get appTagline;

  /// No description provided for @configNotConfigured.
  ///
  /// In en, this message translates to:
  /// **'RaahSetu is not configured'**
  String get configNotConfigured;

  /// No description provided for @configSteps.
  ///
  /// In en, this message translates to:
  /// **'Copy env.example.json to env.json, set SUPABASE_URL and SUPABASE_ANON_KEY, then rebuild with --dart-define-from-file=env.json. Use only the anon or publishable key; never a service_role key.'**
  String get configSteps;

  /// No description provided for @porterHome_dashboardRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Dashboard refreshed.'**
  String get porterHome_dashboardRefreshed;

  /// No description provided for @porterHome_refreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Refresh failed: {error}'**
  String porterHome_refreshFailed(String error);

  /// No description provided for @porterHome_liveDataUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Live data unavailable'**
  String get porterHome_liveDataUnavailable;

  /// No description provided for @porterHome_helloPorter.
  ///
  /// In en, this message translates to:
  /// **'Hello, Driver'**
  String get porterHome_helloPorter;

  /// No description provided for @porterHome_rolePorter.
  ///
  /// In en, this message translates to:
  /// **'Driver'**
  String get porterHome_rolePorter;

  /// No description provided for @porterHome_readyForTrips.
  ///
  /// In en, this message translates to:
  /// **'Ready for trips'**
  String get porterHome_readyForTrips;

  /// No description provided for @porterHome_notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get porterHome_notifications;

  /// No description provided for @porterHome_earningsToday.
  ///
  /// In en, this message translates to:
  /// **'Earnings today'**
  String get porterHome_earningsToday;

  /// No description provided for @porterHome_completedTrips.
  ///
  /// In en, this message translates to:
  /// **'Completed trips'**
  String get porterHome_completedTrips;

  /// No description provided for @porterHome_utilisation.
  ///
  /// In en, this message translates to:
  /// **'Utilisation'**
  String get porterHome_utilisation;

  /// No description provided for @porterHome_upcomingTrips.
  ///
  /// In en, this message translates to:
  /// **'Upcoming trips'**
  String get porterHome_upcomingTrips;

  /// No description provided for @porterHome_upcomingTripsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Trips assigned and in progress.'**
  String get porterHome_upcomingTripsSubtitle;

  /// No description provided for @porterHome_viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get porterHome_viewAll;

  /// No description provided for @porterHome_noUpcomingTrips.
  ///
  /// In en, this message translates to:
  /// **'No upcoming trips'**
  String get porterHome_noUpcomingTrips;

  /// No description provided for @porterHome_noUpcomingTripsMessage.
  ///
  /// In en, this message translates to:
  /// **'Trips will appear here once you accept assignments.'**
  String get porterHome_noUpcomingTripsMessage;

  /// No description provided for @porterHome_availableLoads.
  ///
  /// In en, this message translates to:
  /// **'Available loads'**
  String get porterHome_availableLoads;

  /// No description provided for @porterHome_availableLoadsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Loads posted by senders looking for drivers.'**
  String get porterHome_availableLoadsSubtitle;

  /// No description provided for @porterHome_noAvailableLoads.
  ///
  /// In en, this message translates to:
  /// **'No available loads'**
  String get porterHome_noAvailableLoads;

  /// No description provided for @porterHome_noAvailableLoadsMessage.
  ///
  /// In en, this message translates to:
  /// **'Loads matching your route will appear here.'**
  String get porterHome_noAvailableLoadsMessage;

  /// No description provided for @porterHome_liveDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Live data'**
  String get porterHome_liveDataTitle;

  /// No description provided for @porterHome_liveDataMessage.
  ///
  /// In en, this message translates to:
  /// **'Load and trip data is loaded from the backend API. Values are live.'**
  String get porterHome_liveDataMessage;

  /// No description provided for @porterHome_acceptShipment.
  ///
  /// In en, this message translates to:
  /// **'Accept shipment'**
  String get porterHome_acceptShipment;

  /// No description provided for @porterHome_acceptShipmentMessage.
  ///
  /// In en, this message translates to:
  /// **'Accept this shipment: {goodsType} from {pickup} to {destination}?'**
  String porterHome_acceptShipmentMessage(
    String goodsType,
    String pickup,
    String destination,
  );

  /// No description provided for @porterHome_accept.
  ///
  /// In en, this message translates to:
  /// **'Accept'**
  String get porterHome_accept;

  /// No description provided for @porterHome_shipmentAccepted.
  ///
  /// In en, this message translates to:
  /// **'Shipment accepted.'**
  String get porterHome_shipmentAccepted;

  /// No description provided for @porterHome_acceptShipmentFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not accept shipment: {error}'**
  String porterHome_acceptShipmentFailed(Object error);

  /// No description provided for @porterHome_completedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} completed'**
  String porterHome_completedCount(int count);

  /// No description provided for @porterHome_yourJourneyToday.
  ///
  /// In en, this message translates to:
  /// **'Your journey today'**
  String get porterHome_yourJourneyToday;

  /// No description provided for @porterHome_earnByMovingLoads.
  ///
  /// In en, this message translates to:
  /// **'Earn by moving loads along your route.'**
  String get porterHome_earnByMovingLoads;

  /// No description provided for @porterHome_startNewTrip.
  ///
  /// In en, this message translates to:
  /// **'Start New Trip'**
  String get porterHome_startNewTrip;

  /// No description provided for @porterHome_viewAllTrips.
  ///
  /// In en, this message translates to:
  /// **'View all trips'**
  String get porterHome_viewAllTrips;

  /// No description provided for @porterHome_tripStatus.
  ///
  /// In en, this message translates to:
  /// **'Status: {status}'**
  String porterHome_tripStatus(String status);

  /// No description provided for @porterHome_loadSummary.
  ///
  /// In en, this message translates to:
  /// **'Load: {goodsType} ({quantity} kg)'**
  String porterHome_loadSummary(String goodsType, int quantity);

  /// No description provided for @porterHome_details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get porterHome_details;

  /// No description provided for @porterHome_returnLoads.
  ///
  /// In en, this message translates to:
  /// **'Return loads'**
  String get porterHome_returnLoads;

  /// No description provided for @porterHome_earnings.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get porterHome_earnings;

  /// No description provided for @porterHome_returnMatchingNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Return-load matching is not connected to live shipment data.'**
  String get porterHome_returnMatchingNotConnected;

  /// No description provided for @porterHome_scanningReverseCorridor.
  ///
  /// In en, this message translates to:
  /// **'Checking loads for your return trip…'**
  String get porterHome_scanningReverseCorridor;

  /// No description provided for @porterHome_findReturnCargo.
  ///
  /// In en, this message translates to:
  /// **'Find Return Cargo'**
  String get porterHome_findReturnCargo;

  /// No description provided for @porterHome_noReturnLoadsFound.
  ///
  /// In en, this message translates to:
  /// **'No return loads found.'**
  String get porterHome_noReturnLoadsFound;

  /// No description provided for @porterHome_returnMatchingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Return-load matching is unavailable: {error}'**
  String porterHome_returnMatchingUnavailable(Object error);

  /// No description provided for @porterHome_returnLoadAttached.
  ///
  /// In en, this message translates to:
  /// **'{cargoName} added • +{earnings} estimated.'**
  String porterHome_returnLoadAttached(String cargoName, String earnings);

  /// No description provided for @porterHome_capacityCheck.
  ///
  /// In en, this message translates to:
  /// **'Capacity check'**
  String get porterHome_capacityCheck;

  /// No description provided for @porterHome_capacityCheckMessage.
  ///
  /// In en, this message translates to:
  /// **'{cargoName} needs {weight} and {volume}. {compatibility}. Attach a smaller return load or change the vehicle in Journey Setup.'**
  String porterHome_capacityCheckMessage(
    String cargoName,
    String weight,
    String volume,
    String compatibility,
  );

  /// No description provided for @porterHome_understood.
  ///
  /// In en, this message translates to:
  /// **'Understood'**
  String get porterHome_understood;

  /// No description provided for @porterHome_fillTheHomeLeg.
  ///
  /// In en, this message translates to:
  /// **'Fill the home leg'**
  String get porterHome_fillTheHomeLeg;

  /// No description provided for @porterHome_reverseCorridorScan.
  ///
  /// In en, this message translates to:
  /// **'{from} → {to} • return trip check'**
  String porterHome_reverseCorridorScan(String from, String to);

  /// No description provided for @porterHome_autopilot.
  ///
  /// In en, this message translates to:
  /// **'Autopilot'**
  String get porterHome_autopilot;

  /// No description provided for @porterHome_noActiveTrip.
  ///
  /// In en, this message translates to:
  /// **'No active trip'**
  String get porterHome_noActiveTrip;

  /// No description provided for @porterHome_noActiveTripMessage.
  ///
  /// In en, this message translates to:
  /// **'You can reserve return cargo now. Projected earnings use the return loads alone until a trip is created.'**
  String get porterHome_noActiveTripMessage;

  /// No description provided for @porterHome_planAJourney.
  ///
  /// In en, this message translates to:
  /// **'Plan a journey'**
  String get porterHome_planAJourney;

  /// No description provided for @porterHome_markerDrop.
  ///
  /// In en, this message translates to:
  /// **'Drop'**
  String get porterHome_markerDrop;

  /// No description provided for @porterHome_markerHome.
  ///
  /// In en, this message translates to:
  /// **'Home'**
  String get porterHome_markerHome;

  /// No description provided for @porterHome_projectedTourEarnings.
  ///
  /// In en, this message translates to:
  /// **'Projected tour earnings'**
  String get porterHome_projectedTourEarnings;

  /// No description provided for @porterHome_attachedCount.
  ///
  /// In en, this message translates to:
  /// **'{count} attached'**
  String porterHome_attachedCount(int count);

  /// No description provided for @porterHome_earningsBreakdown.
  ///
  /// In en, this message translates to:
  /// **'{tripEarnings} trip + {returnEarnings} return load'**
  String porterHome_earningsBreakdown(
    String tripEarnings,
    String returnEarnings,
  );

  /// No description provided for @porterHome_attachedReturnCargo.
  ///
  /// In en, this message translates to:
  /// **'Attached return cargo'**
  String get porterHome_attachedReturnCargo;

  /// No description provided for @porterHome_cargoRoute.
  ///
  /// In en, this message translates to:
  /// **'{cargoName} • {route}'**
  String porterHome_cargoRoute(String cargoName, String route);

  /// No description provided for @porterHome_returnOpportunities.
  ///
  /// In en, this message translates to:
  /// **'Return opportunities'**
  String get porterHome_returnOpportunities;

  /// No description provided for @porterHome_returnOpportunitiesSubtitle.
  ///
  /// In en, this message translates to:
  /// **'{openCount} open • capacity checked against your vehicle'**
  String porterHome_returnOpportunitiesSubtitle(int openCount);

  /// No description provided for @porterHome_homeLegFull.
  ///
  /// In en, this message translates to:
  /// **'Home leg is full'**
  String get porterHome_homeLegFull;

  /// No description provided for @porterHome_homeLegFullMessage.
  ///
  /// In en, this message translates to:
  /// **'All return loads are added. Check earnings or open route control.'**
  String get porterHome_homeLegFullMessage;

  /// No description provided for @porterHome_reviewRouteControl.
  ///
  /// In en, this message translates to:
  /// **'Review route control'**
  String get porterHome_reviewRouteControl;

  /// No description provided for @porterHome_viewEarnings.
  ///
  /// In en, this message translates to:
  /// **'View earnings'**
  String get porterHome_viewEarnings;

  /// No description provided for @porterHome_returnMatchesMock.
  ///
  /// In en, this message translates to:
  /// **'Return-load matches are mock suggestions. Attaching cargo updates the shared trip earnings projection but does not create a real booking.'**
  String get porterHome_returnMatchesMock;

  /// No description provided for @porterHome_extraDistanceTime.
  ///
  /// In en, this message translates to:
  /// **'+{extraKm} km • +{extraMin} min'**
  String porterHome_extraDistanceTime(int extraKm, int extraMin);

  /// No description provided for @porterHome_attachedToThisTour.
  ///
  /// In en, this message translates to:
  /// **'Attached to this tour'**
  String get porterHome_attachedToThisTour;

  /// No description provided for @porterHome_attachReturnLoad.
  ///
  /// In en, this message translates to:
  /// **'Attach return load'**
  String get porterHome_attachReturnLoad;

  /// No description provided for @porterHome_whyItDoesNotFit.
  ///
  /// In en, this message translates to:
  /// **'Why it does not fit'**
  String get porterHome_whyItDoesNotFit;

  /// No description provided for @porterHome_deviationAlert.
  ///
  /// In en, this message translates to:
  /// **'Route alert'**
  String get porterHome_deviationAlert;

  /// No description provided for @porterHome_tripNotFound.
  ///
  /// In en, this message translates to:
  /// **'Trip not found'**
  String get porterHome_tripNotFound;

  /// No description provided for @porterHome_tripNotFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'Route alerts need an active trip. Return to Trips to choose one.'**
  String get porterHome_tripNotFoundMessage;

  /// No description provided for @porterHome_driverDeviationAlert.
  ///
  /// In en, this message translates to:
  /// **'You went off the planned route'**
  String get porterHome_driverDeviationAlert;

  /// No description provided for @porterHome_tripDetails.
  ///
  /// In en, this message translates to:
  /// **'Trip details'**
  String get porterHome_tripDetails;

  /// No description provided for @porterHome_driverOffRoute.
  ///
  /// In en, this message translates to:
  /// **'You are off the planned route'**
  String get porterHome_driverOffRoute;

  /// No description provided for @porterHome_deviationDetectedMessage.
  ///
  /// In en, this message translates to:
  /// **'Route change detected. Extra distance and time are estimates.'**
  String get porterHome_deviationDetectedMessage;

  /// No description provided for @porterHome_assignedDriver.
  ///
  /// In en, this message translates to:
  /// **'Your trip'**
  String get porterHome_assignedDriver;

  /// No description provided for @porterHome_tripStatusLine.
  ///
  /// In en, this message translates to:
  /// **'{route} • {status}'**
  String porterHome_tripStatusLine(String route, String status);

  /// No description provided for @porterHome_reportedReason.
  ///
  /// In en, this message translates to:
  /// **'Reported reason'**
  String get porterHome_reportedReason;

  /// No description provided for @porterHome_reportedReasonSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Used in the trip route review'**
  String get porterHome_reportedReasonSubtitle;

  /// No description provided for @porterHome_reasonTraffic.
  ///
  /// In en, this message translates to:
  /// **'Traffic'**
  String get porterHome_reasonTraffic;

  /// No description provided for @porterHome_reasonRoadClosure.
  ///
  /// In en, this message translates to:
  /// **'Road closure'**
  String get porterHome_reasonRoadClosure;

  /// No description provided for @porterHome_reasonDriverError.
  ///
  /// In en, this message translates to:
  /// **'Wrong turn'**
  String get porterHome_reasonDriverError;

  /// No description provided for @porterHome_reasonUnknown.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get porterHome_reasonUnknown;

  /// No description provided for @porterHome_deviationBannerMessage.
  ///
  /// In en, this message translates to:
  /// **'You can get back to the planned route or take the new route. Taking the new route updates your trip distance and time estimate.'**
  String get porterHome_deviationBannerMessage;

  /// No description provided for @porterHome_instructDriverToReturn.
  ///
  /// In en, this message translates to:
  /// **'Get back to the route'**
  String get porterHome_instructDriverToReturn;

  /// No description provided for @porterHome_recordingDetour.
  ///
  /// In en, this message translates to:
  /// **'Saving new route...'**
  String get porterHome_recordingDetour;

  /// No description provided for @porterHome_acceptDetour.
  ///
  /// In en, this message translates to:
  /// **'Take the new route'**
  String get porterHome_acceptDetour;

  /// No description provided for @porterHome_alertSentToDriver.
  ///
  /// In en, this message translates to:
  /// **'Update ready to share with sender.'**
  String get porterHome_alertSentToDriver;

  /// No description provided for @porterHome_sendAlertToDriver.
  ///
  /// In en, this message translates to:
  /// **'Tell the sender about the delay'**
  String get porterHome_sendAlertToDriver;

  /// No description provided for @porterHome_deviationHandled.
  ///
  /// In en, this message translates to:
  /// **'Route updated'**
  String get porterHome_deviationHandled;

  /// No description provided for @porterHome_deviationHandledMessage.
  ///
  /// In en, this message translates to:
  /// **'Your trip distance and time estimate have been updated. Open route view to check the new plan.'**
  String get porterHome_deviationHandledMessage;

  /// No description provided for @porterHome_openRouteControl.
  ///
  /// In en, this message translates to:
  /// **'Open route view'**
  String get porterHome_openRouteControl;

  /// No description provided for @porterHome_backToTrip.
  ///
  /// In en, this message translates to:
  /// **'Back to trip'**
  String get porterHome_backToTrip;

  /// No description provided for @porterHome_noLiveTracking.
  ///
  /// In en, this message translates to:
  /// **'Live GPS tracking is not connected yet.'**
  String get porterHome_noLiveTracking;

  /// No description provided for @porterHome_updateRouteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update route: {error}'**
  String porterHome_updateRouteFailed(String error);

  /// No description provided for @porterHome_detourAccepted.
  ///
  /// In en, this message translates to:
  /// **'New route saved for {route}.'**
  String porterHome_detourAccepted(String route);

  /// No description provided for @porterHome_navigationNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Live GPS navigation is not connected yet. Follow road signs or the map.'**
  String get porterHome_navigationNotConnected;

  /// No description provided for @porterHome_shipmentHidden.
  ///
  /// In en, this message translates to:
  /// **'Shipment hidden for this session.'**
  String get porterHome_shipmentHidden;

  /// No description provided for @porterHome_undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get porterHome_undo;

  /// No description provided for @porterHome_loadBoardRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Load board refreshed.'**
  String get porterHome_loadBoardRefreshed;

  /// No description provided for @porterHome_loadBoard.
  ///
  /// In en, this message translates to:
  /// **'Load board'**
  String get porterHome_loadBoard;

  /// No description provided for @porterHome_findLoads.
  ///
  /// In en, this message translates to:
  /// **'Find loads'**
  String get porterHome_findLoads;

  /// No description provided for @porterHome_availableLoadsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} of {total} available loads'**
  String porterHome_availableLoadsCount(int count, int total);

  /// No description provided for @porterHome_youArePaused.
  ///
  /// In en, this message translates to:
  /// **'You are paused'**
  String get porterHome_youArePaused;

  /// No description provided for @porterHome_youArePausedMessage.
  ///
  /// In en, this message translates to:
  /// **'Existing trips continue, but new requests will not be suggested. Turn availability back on from your profile or dashboard.'**
  String get porterHome_youArePausedMessage;

  /// No description provided for @porterHome_searchCargoOrLocation.
  ///
  /// In en, this message translates to:
  /// **'Search cargo or location'**
  String get porterHome_searchCargoOrLocation;

  /// No description provided for @porterHome_feedEmpty.
  ///
  /// In en, this message translates to:
  /// **'Your feed is empty'**
  String get porterHome_feedEmpty;

  /// No description provided for @porterHome_noLoadsMatchFilters.
  ///
  /// In en, this message translates to:
  /// **'No loads match these filters'**
  String get porterHome_noLoadsMatchFilters;

  /// No description provided for @porterHome_feedEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'No available loads at this time. Check back later.'**
  String get porterHome_feedEmptyMessage;

  /// No description provided for @porterHome_clearSearchToWiden.
  ///
  /// In en, this message translates to:
  /// **'Clear the search to widen the results.'**
  String get porterHome_clearSearchToWiden;

  /// No description provided for @porterHome_refreshLoadBoard.
  ///
  /// In en, this message translates to:
  /// **'Refresh load board'**
  String get porterHome_refreshLoadBoard;

  /// No description provided for @porterHome_clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get porterHome_clearFilters;

  /// No description provided for @porterHome_quantityKg.
  ///
  /// In en, this message translates to:
  /// **'{quantity} kg'**
  String porterHome_quantityKg(int quantity);

  /// No description provided for @porterHome_notForMe.
  ///
  /// In en, this message translates to:
  /// **'Not for me'**
  String get porterHome_notForMe;

  /// No description provided for @porterHome_routeOptimizationNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Automatic route planning is not connected yet.'**
  String get porterHome_routeOptimizationNotConnected;

  /// No description provided for @porterHome_tripsRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Trips refreshed.'**
  String get porterHome_tripsRefreshed;

  /// No description provided for @porterHome_porterWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Driver workspace'**
  String get porterHome_porterWorkspace;

  /// No description provided for @porterHome_myTrips.
  ///
  /// In en, this message translates to:
  /// **'My trips'**
  String get porterHome_myTrips;

  /// No description provided for @porterHome_tripsSummary.
  ///
  /// In en, this message translates to:
  /// **'{active} active • {completed} completed • {total} total'**
  String porterHome_tripsSummary(int active, int completed, int total);

  /// No description provided for @porterHome_filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get porterHome_filterAll;

  /// No description provided for @porterHome_filterActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get porterHome_filterActive;

  /// No description provided for @porterHome_filterCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get porterHome_filterCompleted;

  /// No description provided for @porterHome_filterCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get porterHome_filterCancelled;

  /// No description provided for @porterHome_noTripsYet.
  ///
  /// In en, this message translates to:
  /// **'No trips yet'**
  String get porterHome_noTripsYet;

  /// No description provided for @porterHome_nothingInFilter.
  ///
  /// In en, this message translates to:
  /// **'Nothing in this filter'**
  String get porterHome_nothingInFilter;

  /// No description provided for @porterHome_acceptLoadToCreateTrip.
  ///
  /// In en, this message translates to:
  /// **'Accept a load to create your first trip.'**
  String get porterHome_acceptLoadToCreateTrip;

  /// No description provided for @porterHome_chooseAnotherFilter.
  ///
  /// In en, this message translates to:
  /// **'Choose another filter to see trips.'**
  String get porterHome_chooseAnotherFilter;

  /// No description provided for @porterHome_showAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get porterHome_showAll;

  /// No description provided for @porterHome_corridorTip.
  ///
  /// In en, this message translates to:
  /// **'Carry up to three loads on the same route to earn more on one trip.'**
  String get porterHome_corridorTip;

  /// No description provided for @porterHome_optimise.
  ///
  /// In en, this message translates to:
  /// **'Plan route'**
  String get porterHome_optimise;

  /// No description provided for @porterHome_statusProposed.
  ///
  /// In en, this message translates to:
  /// **'Proposed'**
  String get porterHome_statusProposed;

  /// No description provided for @porterHome_statusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get porterHome_statusAccepted;

  /// No description provided for @porterHome_statusInProgress.
  ///
  /// In en, this message translates to:
  /// **'In progress'**
  String get porterHome_statusInProgress;

  /// No description provided for @porterHome_statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get porterHome_statusCompleted;

  /// No description provided for @porterHome_statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get porterHome_statusCancelled;

  /// No description provided for @porterHome_distanceKm.
  ///
  /// In en, this message translates to:
  /// **'{distance} km'**
  String porterHome_distanceKm(String distance);

  /// No description provided for @porterHome_weightKg.
  ///
  /// In en, this message translates to:
  /// **'{weight} kg'**
  String porterHome_weightKg(int weight);

  /// No description provided for @porterHome_routePlanning.
  ///
  /// In en, this message translates to:
  /// **'Route planning'**
  String get porterHome_routePlanning;

  /// No description provided for @porterHome_routeOptimizationNotConnectedYet.
  ///
  /// In en, this message translates to:
  /// **'Automatic route planning is not connected yet.'**
  String get porterHome_routeOptimizationNotConnectedYet;

  /// No description provided for @porterHome_browseLiveShipments.
  ///
  /// In en, this message translates to:
  /// **'Browse live shipments'**
  String get porterHome_browseLiveShipments;

  /// No description provided for @porterTrips_periodThisWeek.
  ///
  /// In en, this message translates to:
  /// **'This week'**
  String get porterTrips_periodThisWeek;

  /// No description provided for @porterTrips_periodThisMonth.
  ///
  /// In en, this message translates to:
  /// **'This month'**
  String get porterTrips_periodThisMonth;

  /// No description provided for @porterTrips_demoStatementMessage.
  ///
  /// In en, this message translates to:
  /// **'Statement prepared.'**
  String get porterTrips_demoStatementMessage;

  /// No description provided for @porterTrips_payoutSettings.
  ///
  /// In en, this message translates to:
  /// **'Payout settings'**
  String get porterTrips_payoutSettings;

  /// No description provided for @porterTrips_payoutSettingsDemoNote.
  ///
  /// In en, this message translates to:
  /// **'Payouts are settled weekly. Bank and UPI details are kept safe.'**
  String get porterTrips_payoutSettingsDemoNote;

  /// No description provided for @porterTrips_bankAccountDemo.
  ///
  /// In en, this message translates to:
  /// **'Bank account •••• 4821'**
  String get porterTrips_bankAccountDemo;

  /// No description provided for @porterTrips_weeklySettlementIllustrative.
  ///
  /// In en, this message translates to:
  /// **'Weekly settlement'**
  String get porterTrips_weeklySettlementIllustrative;

  /// No description provided for @porterTrips_upiDemo.
  ///
  /// In en, this message translates to:
  /// **'UPI • mohan@raahsetu'**
  String get porterTrips_upiDemo;

  /// No description provided for @porterTrips_instantPayoutFuture.
  ///
  /// In en, this message translates to:
  /// **'Instant payout in a future release'**
  String get porterTrips_instantPayoutFuture;

  /// No description provided for @porterTrips_payoutSettingsReadOnly.
  ///
  /// In en, this message translates to:
  /// **'Payout settings cannot be edited right now.'**
  String get porterTrips_payoutSettingsReadOnly;

  /// No description provided for @porterTrips_porterWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Driver workspace'**
  String get porterTrips_porterWorkspace;

  /// No description provided for @porterTrips_earningsTitle.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get porterTrips_earningsTitle;

  /// No description provided for @porterTrips_earningsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your earnings, route savings, and return-load income.'**
  String get porterTrips_earningsSubtitle;

  /// No description provided for @porterTrips_thisWeekEarnings.
  ///
  /// In en, this message translates to:
  /// **'This week’s earnings'**
  String get porterTrips_thisWeekEarnings;

  /// No description provided for @porterTrips_thisMonthEarnings.
  ///
  /// In en, this message translates to:
  /// **'This month’s earnings'**
  String get porterTrips_thisMonthEarnings;

  /// No description provided for @porterTrips_tripsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} trips'**
  String porterTrips_tripsCount(int count);

  /// No description provided for @porterTrips_grossPayoutSummary.
  ///
  /// In en, this message translates to:
  /// **'Estimated total • {average} average per trip'**
  String porterTrips_grossPayoutSummary(String average);

  /// No description provided for @porterTrips_vsPreviousPeriod.
  ///
  /// In en, this message translates to:
  /// **'+12.4% vs previous {period}'**
  String porterTrips_vsPreviousPeriod(String period);

  /// No description provided for @porterTrips_demoCurrency.
  ///
  /// In en, this message translates to:
  /// **'Currency ₹'**
  String get porterTrips_demoCurrency;

  /// No description provided for @porterTrips_today.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get porterTrips_today;

  /// No description provided for @porterTrips_illustrativePayout.
  ///
  /// In en, this message translates to:
  /// **'Estimated payout'**
  String get porterTrips_illustrativePayout;

  /// No description provided for @porterTrips_totalTrips.
  ///
  /// In en, this message translates to:
  /// **'Total trips'**
  String get porterTrips_totalTrips;

  /// No description provided for @porterTrips_avgPerTrip.
  ///
  /// In en, this message translates to:
  /// **'Avg / trip'**
  String get porterTrips_avgPerTrip;

  /// No description provided for @porterTrips_returnLoads.
  ///
  /// In en, this message translates to:
  /// **'Return loads'**
  String get porterTrips_returnLoads;

  /// No description provided for @porterTrips_bonus.
  ///
  /// In en, this message translates to:
  /// **'Bonus'**
  String get porterTrips_bonus;

  /// No description provided for @porterTrips_dailyPayouts.
  ///
  /// In en, this message translates to:
  /// **'Daily payouts'**
  String get porterTrips_dailyPayouts;

  /// No description provided for @porterTrips_weeklyPayouts.
  ///
  /// In en, this message translates to:
  /// **'Weekly payouts'**
  String get porterTrips_weeklyPayouts;

  /// No description provided for @porterTrips_tapBarHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a bar label to compare the period'**
  String get porterTrips_tapBarHint;

  /// No description provided for @porterTrips_earningsTrend.
  ///
  /// In en, this message translates to:
  /// **'Earnings trend'**
  String get porterTrips_earningsTrend;

  /// No description provided for @porterTrips_whereItComesFrom.
  ///
  /// In en, this message translates to:
  /// **'Where it comes from'**
  String get porterTrips_whereItComesFrom;

  /// No description provided for @porterTrips_demoSplitSubtitle.
  ///
  /// In en, this message translates to:
  /// **'How your trip earnings add up'**
  String get porterTrips_demoSplitSubtitle;

  /// No description provided for @porterTrips_totalLabel.
  ///
  /// In en, this message translates to:
  /// **'total'**
  String get porterTrips_totalLabel;

  /// No description provided for @porterTrips_efficiencyTitle.
  ///
  /// In en, this message translates to:
  /// **'Efficiency & return-load impact'**
  String get porterTrips_efficiencyTitle;

  /// No description provided for @porterTrips_efficiencySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Truck space used and empty kilometres saved'**
  String get porterTrips_efficiencySubtitle;

  /// No description provided for @porterTrips_vehicleCapacityUtilisation.
  ///
  /// In en, this message translates to:
  /// **'Vehicle capacity utilisation'**
  String get porterTrips_vehicleCapacityUtilisation;

  /// No description provided for @porterTrips_bookedOfCapacity.
  ///
  /// In en, this message translates to:
  /// **'{booked} booked of {capacity} capacity'**
  String porterTrips_bookedOfCapacity(String booked, String capacity);

  /// No description provided for @porterTrips_loadedDistance.
  ///
  /// In en, this message translates to:
  /// **'Loaded distance'**
  String get porterTrips_loadedDistance;

  /// No description provided for @porterTrips_loadedDistanceHelper.
  ///
  /// In en, this message translates to:
  /// **'1,020 of 1,500 km carried cargo'**
  String get porterTrips_loadedDistanceHelper;

  /// No description provided for @porterTrips_emptyDistance.
  ///
  /// In en, this message translates to:
  /// **'Empty distance'**
  String get porterTrips_emptyDistance;

  /// No description provided for @porterTrips_emptyDistanceHelper.
  ///
  /// In en, this message translates to:
  /// **'480 km ran empty before return loads'**
  String get porterTrips_emptyDistanceHelper;

  /// No description provided for @porterTrips_withVsWithoutTitle.
  ///
  /// In en, this message translates to:
  /// **'With vs without return loads'**
  String get porterTrips_withVsWithoutTitle;

  /// No description provided for @porterTrips_outboundOnly.
  ///
  /// In en, this message translates to:
  /// **'Outbound only'**
  String get porterTrips_outboundOnly;

  /// No description provided for @porterTrips_withReturnCargo.
  ///
  /// In en, this message translates to:
  /// **'With return cargo'**
  String get porterTrips_withReturnCargo;

  /// No description provided for @porterTrips_projectedGain.
  ///
  /// In en, this message translates to:
  /// **'Projected gain {gain} per {period} • {km} empty km avoided'**
  String porterTrips_projectedGain(String gain, String period, int km);

  /// No description provided for @porterTrips_downloadStatementDemo.
  ///
  /// In en, this message translates to:
  /// **'Download statement'**
  String get porterTrips_downloadStatementDemo;

  /// No description provided for @porterTrips_preparing.
  ///
  /// In en, this message translates to:
  /// **'Preparing…'**
  String get porterTrips_preparing;

  /// No description provided for @porterTrips_recentCompletedTrips.
  ///
  /// In en, this message translates to:
  /// **'Recent completed trips'**
  String get porterTrips_recentCompletedTrips;

  /// No description provided for @porterTrips_recentCompletedSubtitle.
  ///
  /// In en, this message translates to:
  /// **'From your real completed trip history'**
  String get porterTrips_recentCompletedSubtitle;

  /// No description provided for @porterTrips_viewAll.
  ///
  /// In en, this message translates to:
  /// **'View all'**
  String get porterTrips_viewAll;

  /// No description provided for @porterTrips_noCompletedTrips.
  ///
  /// In en, this message translates to:
  /// **'No completed trips yet'**
  String get porterTrips_noCompletedTrips;

  /// No description provided for @porterTrips_noCompletedTripsMessage.
  ///
  /// In en, this message translates to:
  /// **'Finish a trip to see settlement history, route earnings and return-load gains here.'**
  String get porterTrips_noCompletedTripsMessage;

  /// No description provided for @porterTrips_completedOn.
  ///
  /// In en, this message translates to:
  /// **'Completed {date}'**
  String porterTrips_completedOn(String date);

  /// No description provided for @porterTrips_demoDisclaimer.
  ///
  /// In en, this message translates to:
  /// **'Earnings and distances are estimates based on your trips.'**
  String get porterTrips_demoDisclaimer;

  /// No description provided for @porterTrips_tripPayouts.
  ///
  /// In en, this message translates to:
  /// **'Trip payouts'**
  String get porterTrips_tripPayouts;

  /// No description provided for @porterTrips_returnLoadsSegment.
  ///
  /// In en, this message translates to:
  /// **'Return loads'**
  String get porterTrips_returnLoadsSegment;

  /// No description provided for @porterTrips_bonuses.
  ///
  /// In en, this message translates to:
  /// **'Bonuses'**
  String get porterTrips_bonuses;

  /// No description provided for @porterTrips_earningsRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Earnings refreshed.'**
  String get porterTrips_earningsRefreshed;

  /// No description provided for @porterTrips_week.
  ///
  /// In en, this message translates to:
  /// **'week'**
  String get porterTrips_week;

  /// No description provided for @porterTrips_month.
  ///
  /// In en, this message translates to:
  /// **'month'**
  String get porterTrips_month;

  /// No description provided for @porterTrips_tripDetailsTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip details'**
  String get porterTrips_tripDetailsTitle;

  /// No description provided for @porterTrips_selfHealingUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Self-healing is unavailable: {error}'**
  String porterTrips_selfHealingUnavailable(String error);

  /// No description provided for @porterTrips_cannotReoptimise.
  ///
  /// In en, this message translates to:
  /// **'This trip cannot be re-ordered.'**
  String get porterTrips_cannotReoptimise;

  /// No description provided for @porterTrips_stopsResequenced.
  ///
  /// In en, this message translates to:
  /// **'Remaining stops re-sequenced • {duration} total.'**
  String porterTrips_stopsResequenced(String duration);

  /// No description provided for @porterTrips_cancelTripTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel {tripId}?'**
  String porterTrips_cancelTripTitle(String tripId);

  /// No description provided for @porterTrips_cancelTripMessage.
  ///
  /// In en, this message translates to:
  /// **'The trip will stop and its shipments return to the open freight feed.'**
  String get porterTrips_cancelTripMessage;

  /// No description provided for @porterTrips_cancelTripConfirm.
  ///
  /// In en, this message translates to:
  /// **'Cancel trip'**
  String get porterTrips_cancelTripConfirm;

  /// No description provided for @porterTrips_keepTrip.
  ///
  /// In en, this message translates to:
  /// **'Keep trip'**
  String get porterTrips_keepTrip;

  /// No description provided for @porterTrips_tripCancelled.
  ///
  /// In en, this message translates to:
  /// **'Trip cancelled.'**
  String get porterTrips_tripCancelled;

  /// No description provided for @porterTrips_couldNotCancelTrip.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel trip: {error}'**
  String porterTrips_couldNotCancelTrip(String error);

  /// No description provided for @porterTrips_tripNotFound.
  ///
  /// In en, this message translates to:
  /// **'Trip not found'**
  String get porterTrips_tripNotFound;

  /// No description provided for @porterTrips_tripNotFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'This trip could not be found. Return to Trips to choose another.'**
  String get porterTrips_tripNotFoundMessage;

  /// No description provided for @porterTrips_copyTripId.
  ///
  /// In en, this message translates to:
  /// **'Copy trip ID'**
  String get porterTrips_copyTripId;

  /// No description provided for @porterTrips_tripIdCopied.
  ///
  /// In en, this message translates to:
  /// **'{tripId} copied.'**
  String porterTrips_tripIdCopied(String tripId);

  /// No description provided for @porterTrips_tripActions.
  ///
  /// In en, this message translates to:
  /// **'Trip actions'**
  String get porterTrips_tripActions;

  /// No description provided for @porterTrips_routeControl.
  ///
  /// In en, this message translates to:
  /// **'Route control'**
  String get porterTrips_routeControl;

  /// No description provided for @porterTrips_simulateDeviation.
  ///
  /// In en, this message translates to:
  /// **'Report route change'**
  String get porterTrips_simulateDeviation;

  /// No description provided for @porterTrips_vehicleCargoSummary.
  ///
  /// In en, this message translates to:
  /// **'{vehicle} • {vehicleNumber} • {count} cargo'**
  String porterTrips_vehicleCargoSummary(
    String vehicle,
    String vehicleNumber,
    int count,
  );

  /// No description provided for @porterTrips_routeNeedsSelfHealing.
  ///
  /// In en, this message translates to:
  /// **'Route needs self-healing'**
  String get porterTrips_routeNeedsSelfHealing;

  /// No description provided for @porterTrips_routeNeedsSelfHealingMessage.
  ///
  /// In en, this message translates to:
  /// **'Cargo changed after a cancellation. Re-sequence the remaining stops while keeping completed stops fixed.'**
  String get porterTrips_routeNeedsSelfHealingMessage;

  /// No description provided for @porterTrips_reoptimiseNow.
  ///
  /// In en, this message translates to:
  /// **'Update stops now'**
  String get porterTrips_reoptimiseNow;

  /// No description provided for @porterTrips_earningsLabel.
  ///
  /// In en, this message translates to:
  /// **'Earnings'**
  String get porterTrips_earningsLabel;

  /// No description provided for @porterTrips_illustrative.
  ///
  /// In en, this message translates to:
  /// **'Estimated'**
  String get porterTrips_illustrative;

  /// No description provided for @porterTrips_distanceLabel.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get porterTrips_distanceLabel;

  /// No description provided for @porterTrips_cargoLabel.
  ///
  /// In en, this message translates to:
  /// **'Cargo'**
  String get porterTrips_cargoLabel;

  /// No description provided for @porterTrips_vehicleFill.
  ///
  /// In en, this message translates to:
  /// **'Vehicle fill'**
  String get porterTrips_vehicleFill;

  /// No description provided for @porterTrips_weightUtilisation.
  ///
  /// In en, this message translates to:
  /// **'Weight utilisation'**
  String get porterTrips_weightUtilisation;

  /// No description provided for @porterTrips_weightUtilisationHelper.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of truck weight limit'**
  String porterTrips_weightUtilisationHelper(int percent);

  /// No description provided for @porterTrips_volumeUtilisation.
  ///
  /// In en, this message translates to:
  /// **'Volume utilisation'**
  String get porterTrips_volumeUtilisation;

  /// No description provided for @porterTrips_volumeUtilisationHelper.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of cargo body volume'**
  String porterTrips_volumeUtilisationHelper(int percent);

  /// No description provided for @porterTrips_departureSummary.
  ///
  /// In en, this message translates to:
  /// **'Departure {departure} • {duration}'**
  String porterTrips_departureSummary(String departure, String duration);

  /// No description provided for @porterTrips_stopSequence.
  ///
  /// In en, this message translates to:
  /// **'Stop sequence'**
  String get porterTrips_stopSequence;

  /// No description provided for @porterTrips_stopSequenceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick-ups before drop-offs'**
  String get porterTrips_stopSequenceSubtitle;

  /// No description provided for @porterTrips_illustrativeStop.
  ///
  /// In en, this message translates to:
  /// **'Planned stop'**
  String get porterTrips_illustrativeStop;

  /// No description provided for @porterTrips_stopCode.
  ///
  /// In en, this message translates to:
  /// **'S{sequence}'**
  String porterTrips_stopCode(int sequence);

  /// No description provided for @porterTrips_cargoOnThisTrip.
  ///
  /// In en, this message translates to:
  /// **'Cargo on this trip'**
  String get porterTrips_cargoOnThisTrip;

  /// No description provided for @porterTrips_cargoListComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Cargo list from API coming soon'**
  String get porterTrips_cargoListComingSoon;

  /// No description provided for @porterTrips_noCargoAttached.
  ///
  /// In en, this message translates to:
  /// **'No cargo attached'**
  String get porterTrips_noCargoAttached;

  /// No description provided for @porterTrips_noCargoAttachedMessage.
  ///
  /// In en, this message translates to:
  /// **'Cargo detail from the API backend is not yet available. Connect the backend to see shipments linked to this trip.'**
  String get porterTrips_noCargoAttachedMessage;

  /// No description provided for @porterTrips_openDynamicRouteControl.
  ///
  /// In en, this message translates to:
  /// **'Open dynamic route control'**
  String get porterTrips_openDynamicRouteControl;

  /// No description provided for @porterTrips_deviation.
  ///
  /// In en, this message translates to:
  /// **'Route change'**
  String get porterTrips_deviation;

  /// No description provided for @porterTrips_selfHealRemainingStops.
  ///
  /// In en, this message translates to:
  /// **'Self-heal remaining stops'**
  String get porterTrips_selfHealRemainingStops;

  /// No description provided for @porterTrips_cancelThisTrip.
  ///
  /// In en, this message translates to:
  /// **'Cancel this trip'**
  String get porterTrips_cancelThisTrip;

  /// No description provided for @porterTrips_viewReturnLoads.
  ///
  /// In en, this message translates to:
  /// **'View return loads'**
  String get porterTrips_viewReturnLoads;

  /// No description provided for @porterTrips_journeySetupTitle.
  ///
  /// In en, this message translates to:
  /// **'Journey setup'**
  String get porterTrips_journeySetupTitle;

  /// No description provided for @porterTrips_enterField.
  ///
  /// In en, this message translates to:
  /// **'Enter {label}'**
  String porterTrips_enterField(String label);

  /// No description provided for @porterTrips_enterValidField.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid {label}'**
  String porterTrips_enterValidField(String label);

  /// No description provided for @porterTrips_chooseStartAndDestination.
  ///
  /// In en, this message translates to:
  /// **'Choose both a start and destination.'**
  String get porterTrips_chooseStartAndDestination;

  /// No description provided for @porterTrips_startDestinationDifferent.
  ///
  /// In en, this message translates to:
  /// **'Start and destination must be different towns.'**
  String get porterTrips_startDestinationDifferent;

  /// No description provided for @porterTrips_journeySaved.
  ///
  /// In en, this message translates to:
  /// **'Journey saved • {distance} km direct.'**
  String porterTrips_journeySaved(String distance);

  /// No description provided for @porterTrips_couldNotSaveVehicleDetails.
  ///
  /// In en, this message translates to:
  /// **'Could not save vehicle details: {error}'**
  String porterTrips_couldNotSaveVehicleDetails(String error);

  /// No description provided for @porterTrips_journeyReset.
  ///
  /// In en, this message translates to:
  /// **'Journey form reset.'**
  String get porterTrips_journeyReset;

  /// No description provided for @porterTrips_planDrivesOptimiser.
  ///
  /// In en, this message translates to:
  /// **'This plan helps match loads'**
  String get porterTrips_planDrivesOptimiser;

  /// No description provided for @porterTrips_planDrivesOptimiserMessage.
  ///
  /// In en, this message translates to:
  /// **'Your route, start time, truck size, and extra distance limit are used to find loads along your way.'**
  String get porterTrips_planDrivesOptimiserMessage;

  /// No description provided for @porterTrips_corridor.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get porterTrips_corridor;

  /// No description provided for @porterTrips_corridorSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Where the journey starts and ends'**
  String get porterTrips_corridorSubtitle;

  /// No description provided for @porterTrips_startLocation.
  ///
  /// In en, this message translates to:
  /// **'Start location'**
  String get porterTrips_startLocation;

  /// No description provided for @porterTrips_selectJourneyStart.
  ///
  /// In en, this message translates to:
  /// **'Select journey start'**
  String get porterTrips_selectJourneyStart;

  /// No description provided for @porterTrips_destination.
  ///
  /// In en, this message translates to:
  /// **'Destination'**
  String get porterTrips_destination;

  /// No description provided for @porterTrips_selectJourneyDestination.
  ///
  /// In en, this message translates to:
  /// **'Select journey destination'**
  String get porterTrips_selectJourneyDestination;

  /// No description provided for @porterTrips_directDistanceKm.
  ///
  /// In en, this message translates to:
  /// **'{distance} km direct'**
  String porterTrips_directDistanceKm(String distance);

  /// No description provided for @porterTrips_departure.
  ///
  /// In en, this message translates to:
  /// **'Departure'**
  String get porterTrips_departure;

  /// No description provided for @porterTrips_departureSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pickup windows are checked against this time'**
  String get porterTrips_departureSubtitle;

  /// No description provided for @porterTrips_departureDate.
  ///
  /// In en, this message translates to:
  /// **'Departure date'**
  String get porterTrips_departureDate;

  /// No description provided for @porterTrips_departureTime.
  ///
  /// In en, this message translates to:
  /// **'Departure time'**
  String get porterTrips_departureTime;

  /// No description provided for @porterTrips_vehicleAndLimits.
  ///
  /// In en, this message translates to:
  /// **'Vehicle & limits'**
  String get porterTrips_vehicleAndLimits;

  /// No description provided for @porterTrips_vehicleAndLimitsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Used for capacity and detour screening'**
  String get porterTrips_vehicleAndLimitsSubtitle;

  /// No description provided for @porterTrips_vehicleType.
  ///
  /// In en, this message translates to:
  /// **'Vehicle type'**
  String get porterTrips_vehicleType;

  /// No description provided for @porterTrips_vehicleTypeOption.
  ///
  /// In en, this message translates to:
  /// **'{label} • {capacity} kg'**
  String porterTrips_vehicleTypeOption(String label, String capacity);

  /// No description provided for @porterTrips_registrationNumber.
  ///
  /// In en, this message translates to:
  /// **'Registration number'**
  String get porterTrips_registrationNumber;

  /// No description provided for @porterTrips_enterRegistrationNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a registration number'**
  String get porterTrips_enterRegistrationNumber;

  /// No description provided for @porterTrips_capacityKg.
  ///
  /// In en, this message translates to:
  /// **'Capacity (kg)'**
  String get porterTrips_capacityKg;

  /// No description provided for @porterTrips_capacityM3.
  ///
  /// In en, this message translates to:
  /// **'Capacity (m³)'**
  String get porterTrips_capacityM3;

  /// No description provided for @porterTrips_capacityInKg.
  ///
  /// In en, this message translates to:
  /// **'capacity in kg'**
  String get porterTrips_capacityInKg;

  /// No description provided for @porterTrips_capacityInM3.
  ///
  /// In en, this message translates to:
  /// **'capacity in m³'**
  String get porterTrips_capacityInM3;

  /// No description provided for @porterTrips_fuelType.
  ///
  /// In en, this message translates to:
  /// **'Fuel type'**
  String get porterTrips_fuelType;

  /// No description provided for @porterTrips_fuelDiesel.
  ///
  /// In en, this message translates to:
  /// **'Diesel'**
  String get porterTrips_fuelDiesel;

  /// No description provided for @porterTrips_fuelPetrol.
  ///
  /// In en, this message translates to:
  /// **'Petrol'**
  String get porterTrips_fuelPetrol;

  /// No description provided for @porterTrips_fuelCng.
  ///
  /// In en, this message translates to:
  /// **'CNG'**
  String get porterTrips_fuelCng;

  /// No description provided for @porterTrips_fuelElectric.
  ///
  /// In en, this message translates to:
  /// **'Electric'**
  String get porterTrips_fuelElectric;

  /// No description provided for @porterTrips_maximumDetour.
  ///
  /// In en, this message translates to:
  /// **'Maximum detour'**
  String get porterTrips_maximumDetour;

  /// No description provided for @porterTrips_detourKm.
  ///
  /// In en, this message translates to:
  /// **'{km} km'**
  String porterTrips_detourKm(int km);

  /// No description provided for @porterTrips_detourHelper.
  ///
  /// In en, this message translates to:
  /// **'Loads that add more than this distance are skipped.'**
  String get porterTrips_detourHelper;

  /// No description provided for @porterTrips_routePreference.
  ///
  /// In en, this message translates to:
  /// **'Route preference'**
  String get porterTrips_routePreference;

  /// No description provided for @porterTrips_fastestRoute.
  ///
  /// In en, this message translates to:
  /// **'Fastest route'**
  String get porterTrips_fastestRoute;

  /// No description provided for @porterTrips_highwayPreferred.
  ///
  /// In en, this message translates to:
  /// **'Highway preferred'**
  String get porterTrips_highwayPreferred;

  /// No description provided for @porterTrips_avoidCityCentre.
  ///
  /// In en, this message translates to:
  /// **'Avoid city centre'**
  String get porterTrips_avoidCityCentre;

  /// No description provided for @porterTrips_preferredRouteDemo.
  ///
  /// In en, this message translates to:
  /// **'{preference}'**
  String porterTrips_preferredRouteDemo(String preference);

  /// No description provided for @porterTrips_journeyTimeBudget.
  ///
  /// In en, this message translates to:
  /// **'Journey-time budget'**
  String get porterTrips_journeyTimeBudget;

  /// No description provided for @porterTrips_directRoadDistance.
  ///
  /// In en, this message translates to:
  /// **'Direct road distance'**
  String get porterTrips_directRoadDistance;

  /// No description provided for @porterTrips_directEta.
  ///
  /// In en, this message translates to:
  /// **'Direct ETA'**
  String get porterTrips_directEta;

  /// No description provided for @porterTrips_maxRouteDuration.
  ///
  /// In en, this message translates to:
  /// **'Max route duration'**
  String get porterTrips_maxRouteDuration;

  /// No description provided for @porterTrips_journeyTimeBudgetHelper.
  ///
  /// In en, this message translates to:
  /// **'Maximum trip time is 1.5x the direct travel time.'**
  String get porterTrips_journeyTimeBudgetHelper;

  /// No description provided for @porterTrips_resetToDemoCorridor.
  ///
  /// In en, this message translates to:
  /// **'Reset to default'**
  String get porterTrips_resetToDemoCorridor;

  /// No description provided for @porterTrips_saveAndRunOptimiser.
  ///
  /// In en, this message translates to:
  /// **'Save & find loads'**
  String get porterTrips_saveAndRunOptimiser;

  /// No description provided for @porterTrips_saving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get porterTrips_saving;

  /// No description provided for @porterTrips_roadBlockage.
  ///
  /// In en, this message translates to:
  /// **'Road blockage'**
  String get porterTrips_roadBlockage;

  /// No description provided for @porterTrips_driverFailure.
  ///
  /// In en, this message translates to:
  /// **'Driver failure'**
  String get porterTrips_driverFailure;

  /// No description provided for @porterTrips_bridgeCollapse.
  ///
  /// In en, this message translates to:
  /// **'Bridge collapse'**
  String get porterTrips_bridgeCollapse;

  /// No description provided for @porterTrips_roadBlockageMessage.
  ///
  /// In en, this message translates to:
  /// **'A tree fall and road work closed the Doddaballapur cross-road. The route goes via Nelamangala.'**
  String get porterTrips_roadBlockageMessage;

  /// No description provided for @porterTrips_driverFailureMessage.
  ///
  /// In en, this message translates to:
  /// **'The driver reported a vehicle issue near Nelamangala. A handover and new route are needed.'**
  String get porterTrips_driverFailureMessage;

  /// No description provided for @porterTrips_bridgeCollapseMessage.
  ///
  /// In en, this message translates to:
  /// **'A culvert on the route is closed. The only detour adds more time than the trip limit allows.'**
  String get porterTrips_bridgeCollapseMessage;

  /// No description provided for @porterTrips_alternativeRouteConfirmedSnack.
  ///
  /// In en, this message translates to:
  /// **'Alternative route confirmed • +{km} km, +{min} min.'**
  String porterTrips_alternativeRouteConfirmedSnack(String km, int min);

  /// No description provided for @porterTrips_couldNotUpdateRoute.
  ///
  /// In en, this message translates to:
  /// **'Could not update route: {error}'**
  String porterTrips_couldNotUpdateRoute(String error);

  /// No description provided for @porterTrips_liveRouteMonitoringNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Live route monitoring is not connected.'**
  String get porterTrips_liveRouteMonitoringNotConnected;

  /// No description provided for @porterTrips_routeControlTitle.
  ///
  /// In en, this message translates to:
  /// **'Dynamic route control'**
  String get porterTrips_routeControlTitle;

  /// No description provided for @porterTrips_routeControlTripNotFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'Route control needs an active trip.'**
  String get porterTrips_routeControlTripNotFoundMessage;

  /// No description provided for @porterTrips_tripSummary.
  ///
  /// In en, this message translates to:
  /// **'{tripId} • {vehicleNumber} • {duration}'**
  String porterTrips_tripSummary(
    String tripId,
    String vehicleNumber,
    String duration,
  );

  /// No description provided for @porterTrips_rerouted.
  ///
  /// In en, this message translates to:
  /// **'Rerouted'**
  String get porterTrips_rerouted;

  /// No description provided for @porterTrips_incident.
  ///
  /// In en, this message translates to:
  /// **'Incident'**
  String get porterTrips_incident;

  /// No description provided for @porterTrips_monitoring.
  ///
  /// In en, this message translates to:
  /// **'Monitoring'**
  String get porterTrips_monitoring;

  /// No description provided for @porterTrips_corridorMonitoringOn.
  ///
  /// In en, this message translates to:
  /// **'Route monitoring is on'**
  String get porterTrips_corridorMonitoringOn;

  /// No description provided for @porterTrips_corridorMonitoringMessage.
  ///
  /// In en, this message translates to:
  /// **'Check how a road blockage, vehicle issue, or closed bridge affects your trip.'**
  String get porterTrips_corridorMonitoringMessage;

  /// No description provided for @porterTrips_simulateAnIncident.
  ///
  /// In en, this message translates to:
  /// **'Simulate an incident'**
  String get porterTrips_simulateAnIncident;

  /// No description provided for @porterTrips_simulateIncidentSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Both scenarios update the shared trip state'**
  String get porterTrips_simulateIncidentSubtitle;

  /// No description provided for @porterTrips_incidentAlternative.
  ///
  /// In en, this message translates to:
  /// **'+{km} km • +{min} min alternative'**
  String porterTrips_incidentAlternative(String km, int min);

  /// No description provided for @porterTrips_openDriverDeviationAlert.
  ///
  /// In en, this message translates to:
  /// **'Open driver route alert'**
  String get porterTrips_openDriverDeviationAlert;

  /// No description provided for @porterTrips_incidentDetected.
  ///
  /// In en, this message translates to:
  /// **'{label} detected'**
  String porterTrips_incidentDetected(String label);

  /// No description provided for @porterTrips_impactIfRerouted.
  ///
  /// In en, this message translates to:
  /// **'Impact if rerouted'**
  String get porterTrips_impactIfRerouted;

  /// No description provided for @porterTrips_impactDistance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get porterTrips_impactDistance;

  /// No description provided for @porterTrips_impactDuration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get porterTrips_impactDuration;

  /// No description provided for @porterTrips_impactTimeBudget.
  ///
  /// In en, this message translates to:
  /// **'Time budget'**
  String get porterTrips_impactTimeBudget;

  /// No description provided for @porterTrips_impactDistanceHelper.
  ///
  /// In en, this message translates to:
  /// **'+{km} km'**
  String porterTrips_impactDistanceHelper(String km);

  /// No description provided for @porterTrips_impactDurationHelper.
  ///
  /// In en, this message translates to:
  /// **'+{min} min'**
  String porterTrips_impactDurationHelper(int min);

  /// No description provided for @porterTrips_timeBudgetHelper.
  ///
  /// In en, this message translates to:
  /// **'1.5 x direct ETA'**
  String get porterTrips_timeBudgetHelper;

  /// No description provided for @porterTrips_alternativeRouteSummary.
  ///
  /// In en, this message translates to:
  /// **'Alternative: {start} → Nelamangala → Doddaballapur → {end}. Delivery windows are rechecked before confirmation.'**
  String porterTrips_alternativeRouteSummary(String start, String end);

  /// No description provided for @porterTrips_noFeasibleRouteFound.
  ///
  /// In en, this message translates to:
  /// **'No feasible route found'**
  String get porterTrips_noFeasibleRouteFound;

  /// No description provided for @porterTrips_noFeasibleRouteMessage.
  ///
  /// In en, this message translates to:
  /// **'The alternative takes {newDuration}, which exceeds the {budget} journey-time budget (1.5 x direct ETA). Delivery deadlines can no longer all be met, so RaahSetu refuses the plan instead of silently accepting it. Keep the current route and reschedule the affected stops.'**
  String porterTrips_noFeasibleRouteMessage(String newDuration, String budget);

  /// No description provided for @porterTrips_keepCurrentRoute.
  ///
  /// In en, this message translates to:
  /// **'Keep current route'**
  String get porterTrips_keepCurrentRoute;

  /// No description provided for @porterTrips_keepCurrent.
  ///
  /// In en, this message translates to:
  /// **'Keep current'**
  String get porterTrips_keepCurrent;

  /// No description provided for @porterTrips_acceptAlternative.
  ///
  /// In en, this message translates to:
  /// **'Accept alternative'**
  String get porterTrips_acceptAlternative;

  /// No description provided for @porterTrips_applying.
  ///
  /// In en, this message translates to:
  /// **'Applying…'**
  String get porterTrips_applying;

  /// No description provided for @porterTrips_detourIllustrativeNote.
  ///
  /// In en, this message translates to:
  /// **'The dashed line shows the proposed detour.'**
  String get porterTrips_detourIllustrativeNote;

  /// No description provided for @porterTrips_alternativeRouteConfirmedTitle.
  ///
  /// In en, this message translates to:
  /// **'Alternative route confirmed'**
  String get porterTrips_alternativeRouteConfirmedTitle;

  /// No description provided for @porterTrips_alternativeRouteConfirmedMessage.
  ///
  /// In en, this message translates to:
  /// **'{tripId} now uses the new route. Distance: {distance} km • {duration}.'**
  String porterTrips_alternativeRouteConfirmedMessage(
    String tripId,
    String distance,
    String duration,
  );

  /// No description provided for @porterTrips_resetScenario.
  ///
  /// In en, this message translates to:
  /// **'Reset scenario'**
  String get porterTrips_resetScenario;

  /// No description provided for @porterTrips_deviationAlert.
  ///
  /// In en, this message translates to:
  /// **'Route alert'**
  String get porterTrips_deviationAlert;

  /// No description provided for @porterTrips_backToTripDetails.
  ///
  /// In en, this message translates to:
  /// **'Back to trip details'**
  String get porterTrips_backToTripDetails;

  /// No description provided for @porterTrips_routeControlDemoNote.
  ///
  /// In en, this message translates to:
  /// **'Live road traffic monitoring is not connected yet.'**
  String get porterTrips_routeControlDemoNote;

  /// No description provided for @porterTrips_cargoCountChip.
  ///
  /// In en, this message translates to:
  /// **'{count} cargo'**
  String porterTrips_cargoCountChip(int count);

  /// No description provided for @porterTrips_returnBonusChip.
  ///
  /// In en, this message translates to:
  /// **'+{amount} return'**
  String porterTrips_returnBonusChip(String amount);

  /// No description provided for @postReqTitle.
  ///
  /// In en, this message translates to:
  /// **'Post freight request'**
  String get postReqTitle;

  /// No description provided for @postReqStepCargo.
  ///
  /// In en, this message translates to:
  /// **'Cargo details'**
  String get postReqStepCargo;

  /// No description provided for @postReqStepRoute.
  ///
  /// In en, this message translates to:
  /// **'Route & schedule'**
  String get postReqStepRoute;

  /// No description provided for @postReqStepPreferences.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get postReqStepPreferences;

  /// No description provided for @postReqStepReview.
  ///
  /// In en, this message translates to:
  /// **'Review & publish'**
  String get postReqStepReview;

  /// No description provided for @postReqPublishing.
  ///
  /// In en, this message translates to:
  /// **'Publishing request…'**
  String get postReqPublishing;

  /// No description provided for @postReqPublishingSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Sending your load to nearby drivers.'**
  String get postReqPublishingSubtitle;

  /// No description provided for @postReqShipmentPublished.
  ///
  /// In en, this message translates to:
  /// **'Shipment published.'**
  String get postReqShipmentPublished;

  /// No description provided for @postReqTermsRequired.
  ///
  /// In en, this message translates to:
  /// **'Please accept the price notice before sending.'**
  String get postReqTermsRequired;

  /// No description provided for @postReqDiscardTitle.
  ///
  /// In en, this message translates to:
  /// **'Discard this request?'**
  String get postReqDiscardTitle;

  /// No description provided for @postReqDiscardMessage.
  ///
  /// In en, this message translates to:
  /// **'Your draft is kept only on this screen. Leaving now will clear the details you entered.'**
  String get postReqDiscardMessage;

  /// No description provided for @postReqDiscardConfirm.
  ///
  /// In en, this message translates to:
  /// **'Discard draft'**
  String get postReqDiscardConfirm;

  /// No description provided for @postReqKeepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get postReqKeepEditing;

  /// No description provided for @postReqPickupRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a pickup location to continue.'**
  String get postReqPickupRequired;

  /// No description provided for @postReqDeliveryRequired.
  ///
  /// In en, this message translates to:
  /// **'Choose a delivery location to continue.'**
  String get postReqDeliveryRequired;

  /// No description provided for @postReqSameLocation.
  ///
  /// In en, this message translates to:
  /// **'Pickup and delivery must be different locations.'**
  String get postReqSameLocation;

  /// No description provided for @postReqDistanceInvalid.
  ///
  /// In en, this message translates to:
  /// **'A valid route distance could not be estimated.'**
  String get postReqDistanceInvalid;

  /// No description provided for @postReqPickupPast.
  ///
  /// In en, this message translates to:
  /// **'Pickup date cannot be in the past.'**
  String get postReqPickupPast;

  /// No description provided for @postReqDeadlineAfterPickup.
  ///
  /// In en, this message translates to:
  /// **'Delivery deadline must be after the pickup date.'**
  String get postReqDeadlineAfterPickup;

  /// No description provided for @postReqCargoCardTitle.
  ///
  /// In en, this message translates to:
  /// **'What are you moving?'**
  String get postReqCargoCardTitle;

  /// No description provided for @postReqCargoCardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Basic cargo details help match the right vehicle.'**
  String get postReqCargoCardSubtitle;

  /// No description provided for @postReqCargoNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Cargo name'**
  String get postReqCargoNameLabel;

  /// No description provided for @postReqCargoNameHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Tomato crates, machine parts'**
  String get postReqCargoNameHint;

  /// No description provided for @postReqCargoNameRequired.
  ///
  /// In en, this message translates to:
  /// **'Enter a cargo name.'**
  String get postReqCargoNameRequired;

  /// No description provided for @postReqCargoNameMin.
  ///
  /// In en, this message translates to:
  /// **'Use at least 3 characters.'**
  String get postReqCargoNameMin;

  /// No description provided for @postReqCargoCategoryLabel.
  ///
  /// In en, this message translates to:
  /// **'Cargo category'**
  String get postReqCargoCategoryLabel;

  /// No description provided for @postReqCategoryAgricultural.
  ///
  /// In en, this message translates to:
  /// **'Agricultural produce'**
  String get postReqCategoryAgricultural;

  /// No description provided for @postReqCategoryRawMaterial.
  ///
  /// In en, this message translates to:
  /// **'Raw materials'**
  String get postReqCategoryRawMaterial;

  /// No description provided for @postReqCategoryIndustrial.
  ///
  /// In en, this message translates to:
  /// **'Industrial goods'**
  String get postReqCategoryIndustrial;

  /// No description provided for @postReqCategoryFertiliser.
  ///
  /// In en, this message translates to:
  /// **'Fertilisers & seeds'**
  String get postReqCategoryFertiliser;

  /// No description provided for @postReqCategoryConstruction.
  ///
  /// In en, this message translates to:
  /// **'Construction materials'**
  String get postReqCategoryConstruction;

  /// No description provided for @postReqCategoryPackaged.
  ///
  /// In en, this message translates to:
  /// **'Packaged goods'**
  String get postReqCategoryPackaged;

  /// No description provided for @postReqCategoryConsumer.
  ///
  /// In en, this message translates to:
  /// **'Consumer products'**
  String get postReqCategoryConsumer;

  /// No description provided for @postReqCategoryOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get postReqCategoryOther;

  /// No description provided for @postReqQuantityLabel.
  ///
  /// In en, this message translates to:
  /// **'How much?'**
  String get postReqQuantityLabel;

  /// No description provided for @postReqQuantityInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a quantity above 0.'**
  String get postReqQuantityInvalid;

  /// No description provided for @postReqUnitLabel.
  ///
  /// In en, this message translates to:
  /// **'Unit'**
  String get postReqUnitLabel;

  /// No description provided for @postReqTotalWeightLabel.
  ///
  /// In en, this message translates to:
  /// **'Total weight'**
  String get postReqTotalWeightLabel;

  /// No description provided for @postReqWeightInvalid.
  ///
  /// In en, this message translates to:
  /// **'Weight must be above 0 kg.'**
  String get postReqWeightInvalid;

  /// No description provided for @postReqWeightLimit.
  ///
  /// In en, this message translates to:
  /// **'Maximum load weight is 15,000 kg.'**
  String get postReqWeightLimit;

  /// No description provided for @postReqVolumeLabel.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get postReqVolumeLabel;

  /// No description provided for @postReqVolumeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Volume must be above 0.'**
  String get postReqVolumeInvalid;

  /// No description provided for @postReqSpecialHandlingLabel.
  ///
  /// In en, this message translates to:
  /// **'Special handling (optional)'**
  String get postReqSpecialHandlingLabel;

  /// No description provided for @postReqSpecialHandlingHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Keep dry, stackable, fragile'**
  String get postReqSpecialHandlingHint;

  /// No description provided for @postReqPerishableCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Perishability & urgency'**
  String get postReqPerishableCardTitle;

  /// No description provided for @postReqPerishableCardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Helps drivers prioritise loads that spoil quickly.'**
  String get postReqPerishableCardSubtitle;

  /// No description provided for @postReqPerishableCargo.
  ///
  /// In en, this message translates to:
  /// **'Spoils quickly'**
  String get postReqPerishableCargo;

  /// No description provided for @postReqPerishableCargoSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Adds harvest and shelf-life details.'**
  String get postReqPerishableCargoSubtitle;

  /// No description provided for @postReqHarvestLabel.
  ///
  /// In en, this message translates to:
  /// **'Harvest / packing time'**
  String get postReqHarvestLabel;

  /// No description provided for @postReqHarvestHint.
  ///
  /// In en, this message translates to:
  /// **'e.g. Packed today at 6 AM'**
  String get postReqHarvestHint;

  /// No description provided for @postReqShelfLifeLabel.
  ///
  /// In en, this message translates to:
  /// **'Shelf life'**
  String get postReqShelfLifeLabel;

  /// No description provided for @postReqShelfLifeInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter shelf life.'**
  String get postReqShelfLifeInvalid;

  /// No description provided for @postReqMaxTransitLabel.
  ///
  /// In en, this message translates to:
  /// **'Max transit'**
  String get postReqMaxTransitLabel;

  /// No description provided for @postReqMaxTransitInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter max transit.'**
  String get postReqMaxTransitInvalid;

  /// No description provided for @postReqHoursShort.
  ///
  /// In en, this message translates to:
  /// **'hrs'**
  String get postReqHoursShort;

  /// No description provided for @postReqUrgencyStandard.
  ///
  /// In en, this message translates to:
  /// **'Standard'**
  String get postReqUrgencyStandard;

  /// No description provided for @postReqUrgencyPriority.
  ///
  /// In en, this message translates to:
  /// **'Priority'**
  String get postReqUrgencyPriority;

  /// No description provided for @postReqUrgencyCritical.
  ///
  /// In en, this message translates to:
  /// **'Critical'**
  String get postReqUrgencyCritical;

  /// No description provided for @postReqCargoInfoBanner.
  ///
  /// In en, this message translates to:
  /// **'Weight and size help match your load to the right truck.'**
  String get postReqCargoInfoBanner;

  /// No description provided for @postReqRouteCheckTitle.
  ///
  /// In en, this message translates to:
  /// **'Check the route details'**
  String get postReqRouteCheckTitle;

  /// No description provided for @postReqPickupDeliveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Pickup & delivery'**
  String get postReqPickupDeliveryTitle;

  /// No description provided for @postReqPickupDeliverySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose two different places.'**
  String get postReqPickupDeliverySubtitle;

  /// No description provided for @postReqPickupLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Pickup location'**
  String get postReqPickupLocationLabel;

  /// No description provided for @postReqPickupLocationPicker.
  ///
  /// In en, this message translates to:
  /// **'Select pickup location'**
  String get postReqPickupLocationPicker;

  /// No description provided for @postReqDeliveryLocationLabel.
  ///
  /// In en, this message translates to:
  /// **'Delivery location'**
  String get postReqDeliveryLocationLabel;

  /// No description provided for @postReqDeliveryLocationPicker.
  ///
  /// In en, this message translates to:
  /// **'Select delivery location'**
  String get postReqDeliveryLocationPicker;

  /// No description provided for @postReqDistanceChip.
  ///
  /// In en, this message translates to:
  /// **'{distance} km road distance'**
  String postReqDistanceChip(int distance);

  /// No description provided for @postReqMapEmpty.
  ///
  /// In en, this message translates to:
  /// **'Choose both places to see the route.'**
  String get postReqMapEmpty;

  /// No description provided for @postReqScheduleTitle.
  ///
  /// In en, this message translates to:
  /// **'When should it move?'**
  String get postReqScheduleTitle;

  /// No description provided for @postReqScheduleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'You can change the date and time later.'**
  String get postReqScheduleSubtitle;

  /// No description provided for @postReqPickupDateLabel.
  ///
  /// In en, this message translates to:
  /// **'Pickup date'**
  String get postReqPickupDateLabel;

  /// No description provided for @postReqPreferredWindow.
  ///
  /// In en, this message translates to:
  /// **'Preferred pickup window'**
  String get postReqPreferredWindow;

  /// No description provided for @postReqWindowEarly.
  ///
  /// In en, this message translates to:
  /// **'7:00 AM – 10:00 AM'**
  String get postReqWindowEarly;

  /// No description provided for @postReqWindowMorning.
  ///
  /// In en, this message translates to:
  /// **'9:00 AM – 12:00 PM'**
  String get postReqWindowMorning;

  /// No description provided for @postReqWindowAfternoon.
  ///
  /// In en, this message translates to:
  /// **'12:00 PM – 3:00 PM'**
  String get postReqWindowAfternoon;

  /// No description provided for @postReqWindowEvening.
  ///
  /// In en, this message translates to:
  /// **'3:00 PM – 6:00 PM'**
  String get postReqWindowEvening;

  /// No description provided for @postReqDeliveryDeadlineLabel.
  ///
  /// In en, this message translates to:
  /// **'Delivery deadline'**
  String get postReqDeliveryDeadlineLabel;

  /// No description provided for @postReqDeadlineNote.
  ///
  /// In en, this message translates to:
  /// **'Deadline is set to 6:00 PM on the chosen day.'**
  String get postReqDeadlineNote;

  /// No description provided for @postReqFlexiblePickup.
  ///
  /// In en, this message translates to:
  /// **'Flexible pickup'**
  String get postReqFlexiblePickup;

  /// No description provided for @postReqFlexiblePickupSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Allow the driver to arrive within this time window.'**
  String get postReqFlexiblePickupSubtitle;

  /// No description provided for @postReqMaxWaiting.
  ///
  /// In en, this message translates to:
  /// **'Maximum waiting time'**
  String get postReqMaxWaiting;

  /// No description provided for @postReqWaitHours.
  ///
  /// In en, this message translates to:
  /// **'{hours} hrs'**
  String postReqWaitHours(int hours);

  /// No description provided for @postReqRouteInfoBanner.
  ///
  /// In en, this message translates to:
  /// **'Road distances are estimated between towns.'**
  String get postReqRouteInfoBanner;

  /// No description provided for @postReqVehicleCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle & instructions'**
  String get postReqVehicleCardTitle;

  /// No description provided for @postReqVehicleCardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Optional preferences for the transporter.'**
  String get postReqVehicleCardSubtitle;

  /// No description provided for @postReqVehiclePreferenceLabel.
  ///
  /// In en, this message translates to:
  /// **'Vehicle preference'**
  String get postReqVehiclePreferenceLabel;

  /// No description provided for @postReqVehicleAny.
  ///
  /// In en, this message translates to:
  /// **'Any available vehicle'**
  String get postReqVehicleAny;

  /// No description provided for @postReqVehicleMiniTruck.
  ///
  /// In en, this message translates to:
  /// **'Mini truck'**
  String get postReqVehicleMiniTruck;

  /// No description provided for @postReqVehiclePickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get postReqVehiclePickup;

  /// No description provided for @postReqVehicleTempo.
  ///
  /// In en, this message translates to:
  /// **'Tempo'**
  String get postReqVehicleTempo;

  /// No description provided for @postReqVehicleFiveTonne.
  ///
  /// In en, this message translates to:
  /// **'5-tonne truck'**
  String get postReqVehicleFiveTonne;

  /// No description provided for @postReqVehicleContainer.
  ///
  /// In en, this message translates to:
  /// **'Closed container'**
  String get postReqVehicleContainer;

  /// No description provided for @postReqVehicleTractor.
  ///
  /// In en, this message translates to:
  /// **'Tractor + trailer'**
  String get postReqVehicleTractor;

  /// No description provided for @postReqInstructionsLabel.
  ///
  /// In en, this message translates to:
  /// **'Notes for the driver (optional)'**
  String get postReqInstructionsLabel;

  /// No description provided for @postReqInstructionsHint.
  ///
  /// In en, this message translates to:
  /// **'Gate timings, loading help, stacking notes, contact details…'**
  String get postReqInstructionsHint;

  /// No description provided for @postReqBudgetLabel.
  ///
  /// In en, this message translates to:
  /// **'Target budget (optional)'**
  String get postReqBudgetLabel;

  /// No description provided for @postReqBudgetHelper.
  ///
  /// In en, this message translates to:
  /// **'Used as a guide for your price.'**
  String get postReqBudgetHelper;

  /// No description provided for @postReqBudgetInvalid.
  ///
  /// In en, this message translates to:
  /// **'Enter a budget of at least ₹500.'**
  String get postReqBudgetInvalid;

  /// No description provided for @postReqPoolingCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Share the truck and save money'**
  String get postReqPoolingCardTitle;

  /// No description provided for @postReqPoolingCardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Share space and pass the savings back to you.'**
  String get postReqPoolingCardSubtitle;

  /// No description provided for @postReqAllowPooled.
  ///
  /// In en, this message translates to:
  /// **'Share truck space'**
  String get postReqAllowPooled;

  /// No description provided for @postReqAllowPooledSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Other loads going the same way can share the truck to lower your price.'**
  String get postReqAllowPooledSubtitle;

  /// No description provided for @postReqExpectedDiscount.
  ///
  /// In en, this message translates to:
  /// **'Expected shared discount'**
  String get postReqExpectedDiscount;

  /// No description provided for @postReqAllowStops.
  ///
  /// In en, this message translates to:
  /// **'Allow additional stops'**
  String get postReqAllowStops;

  /// No description provided for @postReqAllowStopsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enables pickups or deliveries that share your route.'**
  String get postReqAllowStopsSubtitle;

  /// No description provided for @postReqSavingsSummary.
  ///
  /// In en, this message translates to:
  /// **'Full truck {dedicated} → shared {pooled}. You save {saved}.'**
  String postReqSavingsSummary(String dedicated, String pooled, String saved);

  /// No description provided for @postReqNoPoolInfoBanner.
  ///
  /// In en, this message translates to:
  /// **'This load uses a dedicated truck. You can allow sharing later before pick-up.'**
  String get postReqNoPoolInfoBanner;

  /// No description provided for @postReqPoolInfoBanner.
  ///
  /// In en, this message translates to:
  /// **'Sharing a truck with other loads on the same route lowers your cost.'**
  String get postReqPoolInfoBanner;

  /// No description provided for @postReqCargoSummary.
  ///
  /// In en, this message translates to:
  /// **'Cargo summary'**
  String get postReqCargoSummary;

  /// No description provided for @postReqCargoDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Cargo'**
  String get postReqCargoDetailLabel;

  /// No description provided for @postReqCategoryDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Category'**
  String get postReqCategoryDetailLabel;

  /// No description provided for @postReqQuantityDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Quantity'**
  String get postReqQuantityDetailLabel;

  /// No description provided for @postReqQuantityValue.
  ///
  /// In en, this message translates to:
  /// **'{quantity} {unit} • {weight}'**
  String postReqQuantityValue(String quantity, String unit, String weight);

  /// No description provided for @postReqVolumeDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Volume'**
  String get postReqVolumeDetailLabel;

  /// No description provided for @postReqVolumeValue.
  ///
  /// In en, this message translates to:
  /// **'{volume} m³'**
  String postReqVolumeValue(String volume);

  /// No description provided for @postReqHandlingDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Handling'**
  String get postReqHandlingDetailLabel;

  /// No description provided for @postReqStandardHandling.
  ///
  /// In en, this message translates to:
  /// **'Standard handling'**
  String get postReqStandardHandling;

  /// No description provided for @postReqUrgencyDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Urgency'**
  String get postReqUrgencyDetailLabel;

  /// No description provided for @postReqPerishableDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Spoils quickly'**
  String get postReqPerishableDetailLabel;

  /// No description provided for @postReqPerishableValue.
  ///
  /// In en, this message translates to:
  /// **'{shelfLife} h shelf life • max {maxTransit} h transit'**
  String postReqPerishableValue(String shelfLife, String maxTransit);

  /// No description provided for @postReqPickupDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get postReqPickupDetailLabel;

  /// No description provided for @postReqDeliveryDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get postReqDeliveryDetailLabel;

  /// No description provided for @postReqNotSelected.
  ///
  /// In en, this message translates to:
  /// **'Not selected'**
  String get postReqNotSelected;

  /// No description provided for @postReqDistanceDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get postReqDistanceDetailLabel;

  /// No description provided for @postReqDistanceValue.
  ///
  /// In en, this message translates to:
  /// **'{distance} km'**
  String postReqDistanceValue(int distance);

  /// No description provided for @postReqPickupScheduleValue.
  ///
  /// In en, this message translates to:
  /// **'{date} • {window}'**
  String postReqPickupScheduleValue(String date, String window);

  /// No description provided for @postReqDeadlineDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Deadline'**
  String get postReqDeadlineDetailLabel;

  /// No description provided for @postReqFlexibilityDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Flexibility'**
  String get postReqFlexibilityDetailLabel;

  /// No description provided for @postReqFlexibleValue.
  ///
  /// In en, this message translates to:
  /// **'Flexible • up to {hours} h wait'**
  String postReqFlexibleValue(int hours);

  /// No description provided for @postReqFixedPickup.
  ///
  /// In en, this message translates to:
  /// **'Fixed pickup window'**
  String get postReqFixedPickup;

  /// No description provided for @postReqVehicleDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get postReqVehicleDetailLabel;

  /// No description provided for @postReqPoolingDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Share truck'**
  String get postReqPoolingDetailLabel;

  /// No description provided for @postReqPoolingEnabledValue.
  ///
  /// In en, this message translates to:
  /// **'Enabled • {discount}% target discount'**
  String postReqPoolingEnabledValue(int discount);

  /// No description provided for @postReqDedicatedTrip.
  ///
  /// In en, this message translates to:
  /// **'Dedicated trip'**
  String get postReqDedicatedTrip;

  /// No description provided for @postReqAdditionalStopsDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Additional stops'**
  String get postReqAdditionalStopsDetailLabel;

  /// No description provided for @postReqAllowed.
  ///
  /// In en, this message translates to:
  /// **'Allowed'**
  String get postReqAllowed;

  /// No description provided for @postReqNotAllowed.
  ///
  /// In en, this message translates to:
  /// **'Not allowed'**
  String get postReqNotAllowed;

  /// No description provided for @postReqBudgetDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Budget'**
  String get postReqBudgetDetailLabel;

  /// No description provided for @postReqNoTargetBudget.
  ///
  /// In en, this message translates to:
  /// **'No target budget'**
  String get postReqNoTargetBudget;

  /// No description provided for @postReqInstructionsDetailLabel.
  ///
  /// In en, this message translates to:
  /// **'Instructions'**
  String get postReqInstructionsDetailLabel;

  /// No description provided for @postReqPriceEstimateTitle.
  ///
  /// In en, this message translates to:
  /// **'Estimated price'**
  String get postReqPriceEstimateTitle;

  /// No description provided for @postReqPriceEstimateShared.
  ///
  /// In en, this message translates to:
  /// **'Shared truck estimate before a driver accepts.'**
  String get postReqPriceEstimateShared;

  /// No description provided for @postReqPriceEstimateDedicated.
  ///
  /// In en, this message translates to:
  /// **'Dedicated truck estimate before a driver accepts.'**
  String get postReqPriceEstimateDedicated;

  /// No description provided for @postReqBaseHandling.
  ///
  /// In en, this message translates to:
  /// **'Base handling'**
  String get postReqBaseHandling;

  /// No description provided for @postReqDistanceShare.
  ///
  /// In en, this message translates to:
  /// **'Distance share'**
  String get postReqDistanceShare;

  /// No description provided for @postReqWeightShare.
  ///
  /// In en, this message translates to:
  /// **'Weight share'**
  String get postReqWeightShare;

  /// No description provided for @postReqAdditionalStopsPrice.
  ///
  /// In en, this message translates to:
  /// **'Additional stops'**
  String get postReqAdditionalStopsPrice;

  /// No description provided for @postReqDetourContribution.
  ///
  /// In en, this message translates to:
  /// **'Detour contribution'**
  String get postReqDetourContribution;

  /// No description provided for @postReqSharedLoadDiscount.
  ///
  /// In en, this message translates to:
  /// **'Shared-load discount'**
  String get postReqSharedLoadDiscount;

  /// No description provided for @postReqEstimatedTotal.
  ///
  /// In en, this message translates to:
  /// **'Estimated total'**
  String get postReqEstimatedTotal;

  /// No description provided for @postReqSavingsLine.
  ///
  /// In en, this message translates to:
  /// **'Save {amount} compared with a dedicated trip in this illustration.'**
  String postReqSavingsLine(String amount);

  /// No description provided for @postReqTerms.
  ///
  /// In en, this message translates to:
  /// **'I understand this is an estimated price and final confirmation happens when a driver accepts.'**
  String get postReqTerms;

  /// No description provided for @postReqPublishRequest.
  ///
  /// In en, this message translates to:
  /// **'Publish request'**
  String get postReqPublishRequest;

  /// No description provided for @reqHome_account.
  ///
  /// In en, this message translates to:
  /// **'Account'**
  String get reqHome_account;

  /// No description provided for @reqHome_active.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get reqHome_active;

  /// No description provided for @reqHome_activeShipmentCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 active shipment} other{{count} active shipments}}'**
  String reqHome_activeShipmentCount(int count);

  /// No description provided for @reqHome_activeShipments.
  ///
  /// In en, this message translates to:
  /// **'Active shipments'**
  String get reqHome_activeShipments;

  /// No description provided for @reqHome_additionalNotes.
  ///
  /// In en, this message translates to:
  /// **'Additional notes'**
  String get reqHome_additionalNotes;

  /// No description provided for @reqHome_allHaveTransporters.
  ///
  /// In en, this message translates to:
  /// **'All your shipments already have transporters.'**
  String get reqHome_allHaveTransporters;

  /// No description provided for @reqHome_availableShipments.
  ///
  /// In en, this message translates to:
  /// **'Available Shipments'**
  String get reqHome_availableShipments;

  /// No description provided for @reqHome_availableShipmentsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Loads posted by you or going your way.'**
  String get reqHome_availableShipmentsSubtitle;

  /// No description provided for @reqHome_backToRequest.
  ///
  /// In en, this message translates to:
  /// **'Back to request'**
  String get reqHome_backToRequest;

  /// No description provided for @reqHome_base.
  ///
  /// In en, this message translates to:
  /// **'Base'**
  String get reqHome_base;

  /// No description provided for @reqHome_baseHandling.
  ///
  /// In en, this message translates to:
  /// **'Base handling'**
  String get reqHome_baseHandling;

  /// No description provided for @reqHome_baseHandlingFormula.
  ///
  /// In en, this message translates to:
  /// **'Fixed base for loading, documentation and coordination.'**
  String get reqHome_baseHandlingFormula;

  /// No description provided for @reqHome_cancelShipment.
  ///
  /// In en, this message translates to:
  /// **'Cancel shipment'**
  String get reqHome_cancelShipment;

  /// No description provided for @reqHome_cancelShipmentMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel this shipment? This action cannot be undone.'**
  String get reqHome_cancelShipmentMessage;

  /// No description provided for @reqHome_cargoDetails.
  ///
  /// In en, this message translates to:
  /// **'Cargo details'**
  String get reqHome_cargoDetails;

  /// No description provided for @reqHome_cargoDetailsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Changes update the estimated price.'**
  String get reqHome_cargoDetailsSubtitle;

  /// No description provided for @reqHome_clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get reqHome_clearFilters;

  /// No description provided for @reqHome_commonQuestions.
  ///
  /// In en, this message translates to:
  /// **'Common questions'**
  String get reqHome_commonQuestions;

  /// No description provided for @reqHome_compareAndAssign.
  ///
  /// In en, this message translates to:
  /// **'Compare and assign'**
  String get reqHome_compareAndAssign;

  /// No description provided for @reqHome_comparePrices.
  ///
  /// In en, this message translates to:
  /// **'Compare prices'**
  String get reqHome_comparePrices;

  /// No description provided for @reqHome_copyEstimate.
  ///
  /// In en, this message translates to:
  /// **'Copy estimate'**
  String get reqHome_copyEstimate;

  /// No description provided for @reqHome_couldNotUpdateShipment.
  ///
  /// In en, this message translates to:
  /// **'Could not update shipment: {error}'**
  String reqHome_couldNotUpdateShipment(String error);

  /// No description provided for @reqHome_dashboardRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Dashboard refreshed.'**
  String get reqHome_dashboardRefreshed;

  /// No description provided for @reqHome_dedicated.
  ///
  /// In en, this message translates to:
  /// **'Dedicated'**
  String get reqHome_dedicated;

  /// No description provided for @reqHome_delivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get reqHome_delivered;

  /// No description provided for @reqHome_details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get reqHome_details;

  /// No description provided for @reqHome_editRequest.
  ///
  /// In en, this message translates to:
  /// **'Edit request'**
  String get reqHome_editRequest;

  /// No description provided for @reqHome_editShipmentId.
  ///
  /// In en, this message translates to:
  /// **'Edit {id}'**
  String reqHome_editShipmentId(String id);

  /// No description provided for @reqHome_editingClosed.
  ///
  /// In en, this message translates to:
  /// **'Editing is closed'**
  String get reqHome_editingClosed;

  /// No description provided for @reqHome_editingClosedMessage.
  ///
  /// In en, this message translates to:
  /// **'Only requests that are pending or proposed can be edited. The fields below are read-only for this record.'**
  String get reqHome_editingClosedMessage;

  /// No description provided for @reqHome_estimateClipboard.
  ///
  /// In en, this message translates to:
  /// **'{id} • {goodsType} • {pickup} → {destination} • {total}'**
  String reqHome_estimateClipboard(
    String id,
    String goodsType,
    String pickup,
    String destination,
    String total,
  );

  /// No description provided for @reqHome_estimateNotFound.
  ///
  /// In en, this message translates to:
  /// **'Estimate not found'**
  String get reqHome_estimateNotFound;

  /// No description provided for @reqHome_estimateSummaryCopied.
  ///
  /// In en, this message translates to:
  /// **'Estimate summary copied.'**
  String get reqHome_estimateSummaryCopied;

  /// No description provided for @reqHome_everyLineCalculated.
  ///
  /// In en, this message translates to:
  /// **'Every line is calculated locally from your load.'**
  String get reqHome_everyLineCalculated;

  /// No description provided for @reqHome_exploreShipments.
  ///
  /// In en, this message translates to:
  /// **'Explore shipments'**
  String get reqHome_exploreShipments;

  /// No description provided for @reqHome_faqRealQuoteAnswer.
  ///
  /// In en, this message translates to:
  /// **'No. The price is generated by a simple formula and does not come from a transporter, market rate or payment system.'**
  String get reqHome_faqRealQuoteAnswer;

  /// No description provided for @reqHome_faqRealQuoteQuestion.
  ///
  /// In en, this message translates to:
  /// **'Is this a real quote?'**
  String get reqHome_faqRealQuoteQuestion;

  /// No description provided for @reqHome_faqTollsAnswer.
  ///
  /// In en, this message translates to:
  /// **'No. Tolls, taxes, loading help, and waiting charges are separate.'**
  String get reqHome_faqTollsAnswer;

  /// No description provided for @reqHome_faqTollsQuestion.
  ///
  /// In en, this message translates to:
  /// **'Are tolls and waiting charges included?'**
  String get reqHome_faqTollsQuestion;

  /// No description provided for @reqHome_filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get reqHome_filterAll;

  /// No description provided for @reqHome_filterCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get reqHome_filterCancelled;

  /// No description provided for @reqHome_filterInTransit.
  ///
  /// In en, this message translates to:
  /// **'In transit'**
  String get reqHome_filterInTransit;

  /// No description provided for @reqHome_filterMatched.
  ///
  /// In en, this message translates to:
  /// **'Matched'**
  String get reqHome_filterMatched;

  /// No description provided for @reqHome_filterWaiting.
  ///
  /// In en, this message translates to:
  /// **'Waiting'**
  String get reqHome_filterWaiting;

  /// No description provided for @reqHome_findTransporters.
  ///
  /// In en, this message translates to:
  /// **'Find transporters'**
  String get reqHome_findTransporters;

  /// No description provided for @reqHome_fourSimpleSteps.
  ///
  /// In en, this message translates to:
  /// **'4 simple steps'**
  String get reqHome_fourSimpleSteps;

  /// No description provided for @reqHome_fullEditSupportMessage.
  ///
  /// In en, this message translates to:
  /// **'Full edit support requires the backend PATCH endpoint. This form sends the update request; changes take effect once the backend processes them.'**
  String get reqHome_fullEditSupportMessage;

  /// No description provided for @reqHome_fullName.
  ///
  /// In en, this message translates to:
  /// **'Full Name'**
  String get reqHome_fullName;

  /// No description provided for @reqHome_goodsType.
  ///
  /// In en, this message translates to:
  /// **'Goods type'**
  String get reqHome_goodsType;

  /// No description provided for @reqHome_goodsTypeMinLength.
  ///
  /// In en, this message translates to:
  /// **'Enter at least 3 characters.'**
  String get reqHome_goodsTypeMinLength;

  /// No description provided for @reqHome_heroSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Post a load, compare transparent prices and follow a live map for every trip.'**
  String get reqHome_heroSubtitle;

  /// No description provided for @reqHome_heroTitle.
  ///
  /// In en, this message translates to:
  /// **'What do you need to move today?'**
  String get reqHome_heroTitle;

  /// No description provided for @reqHome_illustrative.
  ///
  /// In en, this message translates to:
  /// **'estimated'**
  String get reqHome_illustrative;

  /// No description provided for @reqHome_illustrativeFormulaMessage.
  ///
  /// In en, this message translates to:
  /// **'This is an estimated price. Tolls, taxes, and waiting charges are not included.'**
  String get reqHome_illustrativeFormulaMessage;

  /// No description provided for @reqHome_knowEveryRupee.
  ///
  /// In en, this message translates to:
  /// **'Know every rupee'**
  String get reqHome_knowEveryRupee;

  /// No description provided for @reqHome_liveData.
  ///
  /// In en, this message translates to:
  /// **'Live data'**
  String get reqHome_liveData;

  /// No description provided for @reqHome_liveDataUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Live data unavailable'**
  String get reqHome_liveDataUnavailable;

  /// No description provided for @reqHome_location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get reqHome_location;

  /// No description provided for @reqHome_myRequests.
  ///
  /// In en, this message translates to:
  /// **'My Requests'**
  String get reqHome_myRequests;

  /// No description provided for @reqHome_nextShipmentAppears.
  ///
  /// In en, this message translates to:
  /// **'Your next shipment will appear here once you post a load.'**
  String get reqHome_nextShipmentAppears;

  /// No description provided for @reqHome_noActiveShipment.
  ///
  /// In en, this message translates to:
  /// **'No active shipment'**
  String get reqHome_noActiveShipment;

  /// No description provided for @reqHome_noRequestMatches.
  ///
  /// In en, this message translates to:
  /// **'No request matches \"{query}\". Try another cargo name or location.'**
  String reqHome_noRequestMatches(String query);

  /// No description provided for @reqHome_noRequestsFound.
  ///
  /// In en, this message translates to:
  /// **'No requests found'**
  String get reqHome_noRequestsFound;

  /// No description provided for @reqHome_noRequestsInFilter.
  ///
  /// In en, this message translates to:
  /// **'There are no requests in this filter yet.'**
  String get reqHome_noRequestsInFilter;

  /// No description provided for @reqHome_noShipmentsYet.
  ///
  /// In en, this message translates to:
  /// **'No shipments yet'**
  String get reqHome_noShipmentsYet;

  /// No description provided for @reqHome_notProvided.
  ///
  /// In en, this message translates to:
  /// **'Not provided'**
  String get reqHome_notProvided;

  /// No description provided for @reqHome_notSet.
  ///
  /// In en, this message translates to:
  /// **'Not set'**
  String get reqHome_notSet;

  /// No description provided for @reqHome_notesHint.
  ///
  /// In en, this message translates to:
  /// **'Anything the driver should know'**
  String get reqHome_notesHint;

  /// No description provided for @reqHome_notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get reqHome_notifications;

  /// No description provided for @reqHome_perishable.
  ///
  /// In en, this message translates to:
  /// **'Spoils quickly'**
  String get reqHome_perishable;

  /// No description provided for @reqHome_personalInformation.
  ///
  /// In en, this message translates to:
  /// **'Personal Information'**
  String get reqHome_personalInformation;

  /// No description provided for @reqHome_phone.
  ///
  /// In en, this message translates to:
  /// **'Phone'**
  String get reqHome_phone;

  /// No description provided for @reqHome_postFreightRequest.
  ///
  /// In en, this message translates to:
  /// **'Post a Freight Request'**
  String get reqHome_postFreightRequest;

  /// No description provided for @reqHome_postFreightRequestTooltip.
  ///
  /// In en, this message translates to:
  /// **'Post a freight request'**
  String get reqHome_postFreightRequestTooltip;

  /// No description provided for @reqHome_postLoadToStart.
  ///
  /// In en, this message translates to:
  /// **'Post a load to start a shipment.'**
  String get reqHome_postLoadToStart;

  /// No description provided for @reqHome_postRequest.
  ///
  /// In en, this message translates to:
  /// **'Post request'**
  String get reqHome_postRequest;

  /// No description provided for @reqHome_postShipmentForBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Post a shipment to see its price breakdown.'**
  String get reqHome_postShipmentForBreakdown;

  /// No description provided for @reqHome_postSimilarLoad.
  ///
  /// In en, this message translates to:
  /// **'Post similar load'**
  String get reqHome_postSimilarLoad;

  /// No description provided for @reqHome_priceBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Price breakdown'**
  String get reqHome_priceBreakdown;

  /// No description provided for @reqHome_priceDetails.
  ///
  /// In en, this message translates to:
  /// **'Price details'**
  String get reqHome_priceDetails;

  /// No description provided for @reqHome_profile.
  ///
  /// In en, this message translates to:
  /// **'Profile'**
  String get reqHome_profile;

  /// No description provided for @reqHome_quickActions.
  ///
  /// In en, this message translates to:
  /// **'Quick actions'**
  String get reqHome_quickActions;

  /// No description provided for @reqHome_quickActionsSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Everything you need for the next consignment.'**
  String get reqHome_quickActionsSubtitle;

  /// No description provided for @reqHome_recalculatedFrom.
  ///
  /// In en, this message translates to:
  /// **'Recalculated from {weight} payload.'**
  String reqHome_recalculatedFrom(String weight);

  /// No description provided for @reqHome_refreshFailed.
  ///
  /// In en, this message translates to:
  /// **'Refresh failed: {error}'**
  String reqHome_refreshFailed(String error);

  /// No description provided for @reqHome_requestNoLongerAvailable.
  ///
  /// In en, this message translates to:
  /// **'This request is no longer available.'**
  String get reqHome_requestNoLongerAvailable;

  /// No description provided for @reqHome_requestNotAvailableEdit.
  ///
  /// In en, this message translates to:
  /// **'This request is no longer available to edit.'**
  String get reqHome_requestNotAvailableEdit;

  /// No description provided for @reqHome_requestNotFound.
  ///
  /// In en, this message translates to:
  /// **'Request not found'**
  String get reqHome_requestNotFound;

  /// No description provided for @reqHome_requester.
  ///
  /// In en, this message translates to:
  /// **'Sender'**
  String get reqHome_requester;

  /// No description provided for @reqHome_requesterWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Sender workspace'**
  String get reqHome_requesterWorkspace;

  /// No description provided for @reqHome_requestsLoadedFromApi.
  ///
  /// In en, this message translates to:
  /// **'Requests are loaded from the backend API. Connect to the backend to see your shipments.'**
  String get reqHome_requestsLoadedFromApi;

  /// No description provided for @reqHome_requestsRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Requests refreshed from API.'**
  String get reqHome_requestsRefreshed;

  /// No description provided for @reqHome_requestsSummary.
  ///
  /// In en, this message translates to:
  /// **'{total} freight requests • {active} active • {delivered} delivered'**
  String reqHome_requestsSummary(int total, int active, int delivered);

  /// No description provided for @reqHome_saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get reqHome_saveChanges;

  /// No description provided for @reqHome_saved.
  ///
  /// In en, this message translates to:
  /// **'Saved'**
  String get reqHome_saved;

  /// No description provided for @reqHome_savingChanges.
  ///
  /// In en, this message translates to:
  /// **'Saving changes…'**
  String get reqHome_savingChanges;

  /// No description provided for @reqHome_searchCargoHint.
  ///
  /// In en, this message translates to:
  /// **'Search cargo, request ID or location'**
  String get reqHome_searchCargoHint;

  /// No description provided for @reqHome_security.
  ///
  /// In en, this message translates to:
  /// **'Security'**
  String get reqHome_security;

  /// No description provided for @reqHome_securityComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Security settings coming soon.'**
  String get reqHome_securityComingSoon;

  /// No description provided for @reqHome_shipmentCancellationRequested.
  ///
  /// In en, this message translates to:
  /// **'Shipment cancellation requested.'**
  String get reqHome_shipmentCancellationRequested;

  /// No description provided for @reqHome_shipmentDataLive.
  ///
  /// In en, this message translates to:
  /// **'Shipment data is loaded from the backend API. Values are live.'**
  String get reqHome_shipmentDataLive;

  /// No description provided for @reqHome_shipmentUpdated.
  ///
  /// In en, this message translates to:
  /// **'Shipment updated.'**
  String get reqHome_shipmentUpdated;

  /// No description provided for @reqHome_shipments.
  ///
  /// In en, this message translates to:
  /// **'Shipments'**
  String get reqHome_shipments;

  /// No description provided for @reqHome_shipmentsAppearHere.
  ///
  /// In en, this message translates to:
  /// **'Your shipments will appear here once you post them.'**
  String get reqHome_shipmentsAppearHere;

  /// No description provided for @reqHome_signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign Out'**
  String get reqHome_signOut;

  /// No description provided for @reqHome_signOutTooltip.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get reqHome_signOutTooltip;

  /// No description provided for @reqHome_termsComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions coming soon.'**
  String get reqHome_termsComingSoon;

  /// No description provided for @reqHome_termsConditions.
  ///
  /// In en, this message translates to:
  /// **'Terms & Conditions'**
  String get reqHome_termsConditions;

  /// No description provided for @reqHome_total.
  ///
  /// In en, this message translates to:
  /// **'TOTAL'**
  String get reqHome_total;

  /// No description provided for @reqHome_totalShipments.
  ///
  /// In en, this message translates to:
  /// **'Total Shipments'**
  String get reqHome_totalShipments;

  /// No description provided for @reqHome_track.
  ///
  /// In en, this message translates to:
  /// **'Track'**
  String get reqHome_track;

  /// No description provided for @reqHome_updatedPriceEstimate.
  ///
  /// In en, this message translates to:
  /// **'Updated price estimate'**
  String get reqHome_updatedPriceEstimate;

  /// No description provided for @reqHome_viewActiveShipments.
  ///
  /// In en, this message translates to:
  /// **'View your active shipments.'**
  String get reqHome_viewActiveShipments;

  /// No description provided for @reqHome_viewDetails.
  ///
  /// In en, this message translates to:
  /// **'View details'**
  String get reqHome_viewDetails;

  /// No description provided for @reqHome_weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get reqHome_weight;

  /// No description provided for @reqHome_weightAboveZero.
  ///
  /// In en, this message translates to:
  /// **'Weight must be above 0.'**
  String get reqHome_weightAboveZero;

  /// No description provided for @reqHome_weightKg.
  ///
  /// In en, this message translates to:
  /// **'{weight} kg'**
  String reqHome_weightKg(String weight);

  /// No description provided for @reqHome_weightLimit.
  ///
  /// In en, this message translates to:
  /// **'Limit is 15,000 kg.'**
  String get reqHome_weightLimit;

  /// No description provided for @reqHome_weightShare.
  ///
  /// In en, this message translates to:
  /// **'Weight share'**
  String get reqHome_weightShare;

  /// No description provided for @reqHome_weightShareFormula.
  ///
  /// In en, this message translates to:
  /// **'{weight} kg × ₹2.2 per kg handling factor.'**
  String reqHome_weightShareFormula(String weight);

  /// No description provided for @reqHome_whyPayThisAmount.
  ///
  /// In en, this message translates to:
  /// **'Why am I paying this amount?'**
  String get reqHome_whyPayThisAmount;

  /// No description provided for @reqHome_yourEstimate.
  ///
  /// In en, this message translates to:
  /// **'Your estimate'**
  String get reqHome_yourEstimate;

  /// No description provided for @reqHome_yourShipments.
  ///
  /// In en, this message translates to:
  /// **'Your shipments'**
  String get reqHome_yourShipments;

  /// No description provided for @sharedUi_businessProfile.
  ///
  /// In en, this message translates to:
  /// **'Business profile'**
  String get sharedUi_businessProfile;

  /// No description provided for @sharedUi_porterProfile.
  ///
  /// In en, this message translates to:
  /// **'Driver profile'**
  String get sharedUi_porterProfile;

  /// No description provided for @sharedUi_save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get sharedUi_save;

  /// No description provided for @sharedUi_chooseBaseLocationBeforeSaving.
  ///
  /// In en, this message translates to:
  /// **'Choose a base location before saving.'**
  String get sharedUi_chooseBaseLocationBeforeSaving;

  /// No description provided for @sharedUi_profileSaved.
  ///
  /// In en, this message translates to:
  /// **'Profile saved.'**
  String get sharedUi_profileSaved;

  /// No description provided for @sharedUi_couldNotSaveProfile.
  ///
  /// In en, this message translates to:
  /// **'Could not save profile: {error}'**
  String sharedUi_couldNotSaveProfile(String error);

  /// No description provided for @sharedUi_requesterProfileChangesNote.
  ///
  /// In en, this message translates to:
  /// **'Changes update your name on your open requests.'**
  String get sharedUi_requesterProfileChangesNote;

  /// No description provided for @sharedUi_porterProfileChangesNote.
  ///
  /// In en, this message translates to:
  /// **'Changes update your vehicle details on active trips.'**
  String get sharedUi_porterProfileChangesNote;

  /// No description provided for @sharedUi_contactDetails.
  ///
  /// In en, this message translates to:
  /// **'Contact details'**
  String get sharedUi_contactDetails;

  /// No description provided for @sharedUi_personalDetails.
  ///
  /// In en, this message translates to:
  /// **'Personal details'**
  String get sharedUi_personalDetails;

  /// No description provided for @sharedUi_savedToYourRaahSetuAccount.
  ///
  /// In en, this message translates to:
  /// **'Saved to your RaahSetu account'**
  String get sharedUi_savedToYourRaahSetuAccount;

  /// No description provided for @sharedUi_fullName.
  ///
  /// In en, this message translates to:
  /// **'Full name'**
  String get sharedUi_fullName;

  /// No description provided for @sharedUi_enterYourName.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get sharedUi_enterYourName;

  /// No description provided for @sharedUi_businessOrFarmName.
  ///
  /// In en, this message translates to:
  /// **'Business or farm name'**
  String get sharedUi_businessOrFarmName;

  /// No description provided for @sharedUi_enterBusinessName.
  ///
  /// In en, this message translates to:
  /// **'Enter a business name'**
  String get sharedUi_enterBusinessName;

  /// No description provided for @sharedUi_phoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Phone number'**
  String get sharedUi_phoneNumber;

  /// No description provided for @sharedUi_phoneHint.
  ///
  /// In en, this message translates to:
  /// **'+91 98450 00000'**
  String get sharedUi_phoneHint;

  /// No description provided for @sharedUi_enterPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a phone number'**
  String get sharedUi_enterPhoneNumber;

  /// No description provided for @sharedUi_enterValidPhoneNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a 10-digit phone number'**
  String get sharedUi_enterValidPhoneNumber;

  /// No description provided for @sharedUi_businessCategory.
  ///
  /// In en, this message translates to:
  /// **'Business category'**
  String get sharedUi_businessCategory;

  /// No description provided for @sharedUi_baseLocation.
  ///
  /// In en, this message translates to:
  /// **'Base location'**
  String get sharedUi_baseLocation;

  /// No description provided for @sharedUi_selectYourBaseLocation.
  ///
  /// In en, this message translates to:
  /// **'Select your base location'**
  String get sharedUi_selectYourBaseLocation;

  /// No description provided for @sharedUi_vehicle.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get sharedUi_vehicle;

  /// No description provided for @sharedUi_capacityChecksNote.
  ///
  /// In en, this message translates to:
  /// **'Capacity checks use these figures'**
  String get sharedUi_capacityChecksNote;

  /// No description provided for @sharedUi_vehicleType.
  ///
  /// In en, this message translates to:
  /// **'Vehicle type'**
  String get sharedUi_vehicleType;

  /// No description provided for @sharedUi_vehicleTypeOption.
  ///
  /// In en, this message translates to:
  /// **'{label} • {capacityKg} kg'**
  String sharedUi_vehicleTypeOption(String label, String capacityKg);

  /// No description provided for @sharedUi_registrationNumber.
  ///
  /// In en, this message translates to:
  /// **'Registration number'**
  String get sharedUi_registrationNumber;

  /// No description provided for @sharedUi_registrationHint.
  ///
  /// In en, this message translates to:
  /// **'KA 05 MN 4821'**
  String get sharedUi_registrationHint;

  /// No description provided for @sharedUi_enterRegistrationNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a registration number'**
  String get sharedUi_enterRegistrationNumber;

  /// No description provided for @sharedUi_capacityKg.
  ///
  /// In en, this message translates to:
  /// **'Capacity (kg)'**
  String get sharedUi_capacityKg;

  /// No description provided for @sharedUi_enterCapacityKg.
  ///
  /// In en, this message translates to:
  /// **'Enter capacity in kg'**
  String get sharedUi_enterCapacityKg;

  /// No description provided for @sharedUi_enterValidCapacityKg.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid capacity in kg'**
  String get sharedUi_enterValidCapacityKg;

  /// No description provided for @sharedUi_capacityM3.
  ///
  /// In en, this message translates to:
  /// **'Capacity (m³)'**
  String get sharedUi_capacityM3;

  /// No description provided for @sharedUi_enterCapacityM3.
  ///
  /// In en, this message translates to:
  /// **'Enter capacity in m³'**
  String get sharedUi_enterCapacityM3;

  /// No description provided for @sharedUi_enterValidCapacityM3.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid capacity in m³'**
  String get sharedUi_enterValidCapacityM3;

  /// No description provided for @sharedUi_fuelType.
  ///
  /// In en, this message translates to:
  /// **'Fuel type'**
  String get sharedUi_fuelType;

  /// No description provided for @sharedUi_fuelDiesel.
  ///
  /// In en, this message translates to:
  /// **'Diesel'**
  String get sharedUi_fuelDiesel;

  /// No description provided for @sharedUi_fuelPetrol.
  ///
  /// In en, this message translates to:
  /// **'Petrol'**
  String get sharedUi_fuelPetrol;

  /// No description provided for @sharedUi_fuelCng.
  ///
  /// In en, this message translates to:
  /// **'CNG'**
  String get sharedUi_fuelCng;

  /// No description provided for @sharedUi_fuelElectric.
  ///
  /// In en, this message translates to:
  /// **'Electric'**
  String get sharedUi_fuelElectric;

  /// No description provided for @sharedUi_cargoBodyDimensions.
  ///
  /// In en, this message translates to:
  /// **'Cargo body dimensions'**
  String get sharedUi_cargoBodyDimensions;

  /// No description provided for @sharedUi_dimensionsHint.
  ///
  /// In en, this message translates to:
  /// **'9 ft × 5.5 ft × 5 ft'**
  String get sharedUi_dimensionsHint;

  /// No description provided for @sharedUi_enterBodyDimensions.
  ///
  /// In en, this message translates to:
  /// **'Enter body dimensions'**
  String get sharedUi_enterBodyDimensions;

  /// No description provided for @sharedUi_requesterProfileFooterNote.
  ///
  /// In en, this message translates to:
  /// **'Your initials and business name are recalculated automatically. Existing requests keep their original cargo details.'**
  String get sharedUi_requesterProfileFooterNote;

  /// No description provided for @sharedUi_porterProfileFooterNote.
  ///
  /// In en, this message translates to:
  /// **'Vehicle size changes apply to future trips.'**
  String get sharedUi_porterProfileFooterNote;

  /// No description provided for @sharedUi_saving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get sharedUi_saving;

  /// No description provided for @sharedUi_saveChanges.
  ///
  /// In en, this message translates to:
  /// **'Save changes'**
  String get sharedUi_saveChanges;

  /// No description provided for @sharedUi_cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get sharedUi_cancel;

  /// No description provided for @sharedUi_notificationsAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get sharedUi_notificationsAll;

  /// No description provided for @sharedUi_notificationsUnread.
  ///
  /// In en, this message translates to:
  /// **'Unread'**
  String get sharedUi_notificationsUnread;

  /// No description provided for @sharedUi_porterNotifications.
  ///
  /// In en, this message translates to:
  /// **'Driver alerts'**
  String get sharedUi_porterNotifications;

  /// No description provided for @sharedUi_requesterNotifications.
  ///
  /// In en, this message translates to:
  /// **'Sender alerts'**
  String get sharedUi_requesterNotifications;

  /// No description provided for @sharedUi_markAllRead.
  ///
  /// In en, this message translates to:
  /// **'Mark all read'**
  String get sharedUi_markAllRead;

  /// No description provided for @sharedUi_allAlertsMarkedAsRead.
  ///
  /// In en, this message translates to:
  /// **'All alerts marked as read.'**
  String get sharedUi_allAlertsMarkedAsRead;

  /// No description provided for @sharedUi_porterAlertsMarkedAsRead.
  ///
  /// In en, this message translates to:
  /// **'All driver alerts marked as read.'**
  String get sharedUi_porterAlertsMarkedAsRead;

  /// No description provided for @sharedUi_requesterAlertsMarkedAsRead.
  ///
  /// In en, this message translates to:
  /// **'All sender alerts marked as read.'**
  String get sharedUi_requesterAlertsMarkedAsRead;

  /// No description provided for @sharedUi_notificationsRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Notifications refreshed.'**
  String get sharedUi_notificationsRefreshed;

  /// No description provided for @sharedUi_porterWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Driver workspace'**
  String get sharedUi_porterWorkspace;

  /// No description provided for @sharedUi_requesterWorkspace.
  ///
  /// In en, this message translates to:
  /// **'Sender workspace'**
  String get sharedUi_requesterWorkspace;

  /// No description provided for @sharedUi_notifications.
  ///
  /// In en, this message translates to:
  /// **'Notifications'**
  String get sharedUi_notifications;

  /// No description provided for @sharedUi_allCaughtUp.
  ///
  /// In en, this message translates to:
  /// **'You are all caught up.'**
  String get sharedUi_allCaughtUp;

  /// No description provided for @sharedUi_unreadUpdates.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{{count} unread update.} other{{count} unread updates.}}'**
  String sharedUi_unreadUpdates(int count);

  /// No description provided for @sharedUi_markAll.
  ///
  /// In en, this message translates to:
  /// **'Mark all'**
  String get sharedUi_markAll;

  /// No description provided for @sharedUi_allCount.
  ///
  /// In en, this message translates to:
  /// **'All ({count})'**
  String sharedUi_allCount(int count);

  /// No description provided for @sharedUi_unreadCount.
  ///
  /// In en, this message translates to:
  /// **'Unread ({count})'**
  String sharedUi_unreadCount(int count);

  /// No description provided for @sharedUi_porter.
  ///
  /// In en, this message translates to:
  /// **'Driver'**
  String get sharedUi_porter;

  /// No description provided for @sharedUi_requester.
  ///
  /// In en, this message translates to:
  /// **'Sender'**
  String get sharedUi_requester;

  /// No description provided for @sharedUi_noNewNotifications.
  ///
  /// In en, this message translates to:
  /// **'No new notifications'**
  String get sharedUi_noNewNotifications;

  /// No description provided for @sharedUi_nothingInThisFilter.
  ///
  /// In en, this message translates to:
  /// **'Nothing in this filter'**
  String get sharedUi_nothingInThisFilter;

  /// No description provided for @sharedUi_noNotificationsMessage.
  ///
  /// In en, this message translates to:
  /// **'Driver matches, route updates, and payment alerts will appear here.'**
  String get sharedUi_noNotificationsMessage;

  /// No description provided for @sharedUi_filterReadMessage.
  ///
  /// In en, this message translates to:
  /// **'Switch back to All to see notifications you have already read.'**
  String get sharedUi_filterReadMessage;

  /// No description provided for @sharedUi_showAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get sharedUi_showAll;

  /// No description provided for @sharedUi_demoNotificationsNote.
  ///
  /// In en, this message translates to:
  /// **'Alerts update as your loads and trips move.'**
  String get sharedUi_demoNotificationsNote;

  /// No description provided for @sharedUi_tapToOpen.
  ///
  /// In en, this message translates to:
  /// **'Tap to open'**
  String get sharedUi_tapToOpen;

  /// No description provided for @sharedUi_read.
  ///
  /// In en, this message translates to:
  /// **'Read'**
  String get sharedUi_read;

  /// No description provided for @sharedUi_shared.
  ///
  /// In en, this message translates to:
  /// **'Shared'**
  String get sharedUi_shared;

  /// No description provided for @sharedUi_perishable.
  ///
  /// In en, this message translates to:
  /// **'Spoils quickly'**
  String get sharedUi_perishable;

  /// No description provided for @sharedUi_sharedEstimateSave.
  ///
  /// In en, this message translates to:
  /// **'Shared estimate • save {amount}'**
  String sharedUi_sharedEstimateSave(String amount);

  /// No description provided for @sharedUi_illustrativeEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimated price'**
  String get sharedUi_illustrativeEstimate;

  /// No description provided for @sharedUi_cargoCount.
  ///
  /// In en, this message translates to:
  /// **'{count} cargo'**
  String sharedUi_cargoCount(int count);

  /// No description provided for @sharedUi_distanceKm.
  ///
  /// In en, this message translates to:
  /// **'{distance} km'**
  String sharedUi_distanceKm(String distance);

  /// No description provided for @sharedUi_completedEarningsIllustrative.
  ///
  /// In en, this message translates to:
  /// **'Completed earnings'**
  String get sharedUi_completedEarningsIllustrative;

  /// No description provided for @sharedUi_expectedEarningsIllustrative.
  ///
  /// In en, this message translates to:
  /// **'Expected earnings'**
  String get sharedUi_expectedEarningsIllustrative;

  /// No description provided for @sharedUi_reoptimisationAvailable.
  ///
  /// In en, this message translates to:
  /// **'Route update available'**
  String get sharedUi_reoptimisationAvailable;

  /// No description provided for @sharedUi_cargoChangedMessage.
  ///
  /// In en, this message translates to:
  /// **'Cargo changed. A self-healing route is ready for the remaining stops.'**
  String get sharedUi_cargoChangedMessage;

  /// No description provided for @sharedUi_kgFree.
  ///
  /// In en, this message translates to:
  /// **'{kg} kg free'**
  String sharedUi_kgFree(String kg);

  /// No description provided for @sharedUi_minAway.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min away'**
  String sharedUi_minAway(int minutes);

  /// No description provided for @sharedUi_tripsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} trips'**
  String sharedUi_tripsCount(int count);

  /// No description provided for @sharedUi_yearsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} yrs'**
  String sharedUi_yearsCount(int count);

  /// No description provided for @sharedUi_ratingTripsExperience.
  ///
  /// In en, this message translates to:
  /// **' • {trips} trips • {years} yrs'**
  String sharedUi_ratingTripsExperience(int trips, int years);

  /// No description provided for @sharedUi_durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes} min'**
  String sharedUi_durationMinutes(int minutes);

  /// No description provided for @sharedUi_durationHours.
  ///
  /// In en, this message translates to:
  /// **'{hours}h'**
  String sharedUi_durationHours(int hours);

  /// No description provided for @sharedUi_durationHoursMinutes.
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String sharedUi_durationHoursMinutes(int hours, int minutes);

  /// No description provided for @sharedUi_illustrativeMap.
  ///
  /// In en, this message translates to:
  /// **'Route map'**
  String get sharedUi_illustrativeMap;

  /// No description provided for @sharedUi_start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get sharedUi_start;

  /// No description provided for @sharedUi_pickup.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get sharedUi_pickup;

  /// No description provided for @sharedUi_delivery.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get sharedUi_delivery;

  /// No description provided for @sharedUi_end.
  ///
  /// In en, this message translates to:
  /// **'End'**
  String get sharedUi_end;

  /// No description provided for @sharedUi_blocked.
  ///
  /// In en, this message translates to:
  /// **'Blocked'**
  String get sharedUi_blocked;

  /// No description provided for @reqDetail_aboutSimulationMessage.
  ///
  /// In en, this message translates to:
  /// **'This screen shows live trip progress and estimated arrival along the route.'**
  String get reqDetail_aboutSimulationMessage;

  /// No description provided for @reqDetail_aboutSimulationTitle.
  ///
  /// In en, this message translates to:
  /// **'About live tracking'**
  String get reqDetail_aboutSimulationTitle;

  /// No description provided for @reqDetail_allTransporters.
  ///
  /// In en, this message translates to:
  /// **'All drivers'**
  String get reqDetail_allTransporters;

  /// No description provided for @reqDetail_arrivedAtDestination.
  ///
  /// In en, this message translates to:
  /// **'Arrived at destination'**
  String get reqDetail_arrivedAtDestination;

  /// No description provided for @reqDetail_arrivedDetails.
  ///
  /// In en, this message translates to:
  /// **'Arrived at {destination} at {time}'**
  String reqDetail_arrivedDetails(String destination, String time);

  /// No description provided for @reqDetail_arrivingIn.
  ///
  /// In en, this message translates to:
  /// **'Arriving in {duration}'**
  String reqDetail_arrivingIn(String duration);

  /// No description provided for @reqDetail_assign.
  ///
  /// In en, this message translates to:
  /// **'Assign'**
  String get reqDetail_assign;

  /// No description provided for @reqDetail_assignFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not assign {driver}: {error}'**
  String reqDetail_assignFailed(String driver, String error);

  /// No description provided for @reqDetail_assignPorterConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'Assign {vehicleType} ({regNumber}) to request {requestId}?'**
  String reqDetail_assignPorterConfirmMessage(
    String vehicleType,
    String regNumber,
    String requestId,
  );

  /// No description provided for @reqDetail_assignPorterQuestion.
  ///
  /// In en, this message translates to:
  /// **'Assign {driver}?'**
  String reqDetail_assignPorterQuestion(String driver);

  /// No description provided for @reqDetail_assignPorterTitle.
  ///
  /// In en, this message translates to:
  /// **'{driver}'**
  String reqDetail_assignPorterTitle(String driver);

  /// No description provided for @reqDetail_assignToLoad.
  ///
  /// In en, this message translates to:
  /// **'Assign to load'**
  String get reqDetail_assignToLoad;

  /// No description provided for @reqDetail_assignTransporter.
  ///
  /// In en, this message translates to:
  /// **'Assign driver'**
  String get reqDetail_assignTransporter;

  /// No description provided for @reqDetail_available.
  ///
  /// In en, this message translates to:
  /// **'Available'**
  String get reqDetail_available;

  /// No description provided for @reqDetail_availableToJoin.
  ///
  /// In en, this message translates to:
  /// **'Available to share'**
  String get reqDetail_availableToJoin;

  /// No description provided for @reqDetail_bodyType.
  ///
  /// In en, this message translates to:
  /// **'Vehicle body'**
  String get reqDetail_bodyType;

  /// No description provided for @reqDetail_callDriver.
  ///
  /// In en, this message translates to:
  /// **'Call driver'**
  String get reqDetail_callDriver;

  /// No description provided for @reqDetail_callSimulatedMessage.
  ///
  /// In en, this message translates to:
  /// **'Phone number is not available for this driver yet.'**
  String get reqDetail_callSimulatedMessage;

  /// No description provided for @reqDetail_callTransporterTitle.
  ///
  /// In en, this message translates to:
  /// **'Call driver'**
  String get reqDetail_callTransporterTitle;

  /// No description provided for @reqDetail_cancelDialogMessage.
  ///
  /// In en, this message translates to:
  /// **'Are you sure you want to cancel this request? This cannot be undone.'**
  String get reqDetail_cancelDialogMessage;

  /// No description provided for @reqDetail_cancelDialogTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel request {requestId}?'**
  String reqDetail_cancelDialogTitle(String requestId);

  /// No description provided for @reqDetail_cancelFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel request: {error}'**
  String reqDetail_cancelFailed(String error);

  /// No description provided for @reqDetail_cancelRequest.
  ///
  /// In en, this message translates to:
  /// **'Cancel request'**
  String get reqDetail_cancelRequest;

  /// No description provided for @reqDetail_cancelledBannerMessage.
  ///
  /// In en, this message translates to:
  /// **'This request was cancelled and is no longer active.'**
  String get reqDetail_cancelledBannerMessage;

  /// No description provided for @reqDetail_cancelledBannerTitle.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled'**
  String get reqDetail_cancelledBannerTitle;

  /// No description provided for @reqDetail_cancelledByRequester.
  ///
  /// In en, this message translates to:
  /// **'Cancelled by sender'**
  String get reqDetail_cancelledByRequester;

  /// No description provided for @reqDetail_capacitySummary.
  ///
  /// In en, this message translates to:
  /// **'{weightKg} kg free • {volumeM3} m³'**
  String reqDetail_capacitySummary(String weightKg, String volumeM3);

  /// No description provided for @reqDetail_cargoAccepted.
  ///
  /// In en, this message translates to:
  /// **'Cargo accepted'**
  String get reqDetail_cargoAccepted;

  /// No description provided for @reqDetail_cargoDetails.
  ///
  /// In en, this message translates to:
  /// **'Cargo details'**
  String get reqDetail_cargoDetails;

  /// No description provided for @reqDetail_checkpoints.
  ///
  /// In en, this message translates to:
  /// **'Checkpoints'**
  String get reqDetail_checkpoints;

  /// No description provided for @reqDetail_chooseOpenRequest.
  ///
  /// In en, this message translates to:
  /// **'Choose an open request'**
  String get reqDetail_chooseOpenRequest;

  /// No description provided for @reqDetail_closed.
  ///
  /// In en, this message translates to:
  /// **'Closed'**
  String get reqDetail_closed;

  /// No description provided for @reqDetail_closedRequestMessage.
  ///
  /// In en, this message translates to:
  /// **'This request is already closed or completed.'**
  String get reqDetail_closedRequestMessage;

  /// No description provided for @reqDetail_copiedToClipboard.
  ///
  /// In en, this message translates to:
  /// **'Copied {requestId} to clipboard'**
  String reqDetail_copiedToClipboard(String requestId);

  /// No description provided for @reqDetail_copyRequestId.
  ///
  /// In en, this message translates to:
  /// **'Copy request ID'**
  String get reqDetail_copyRequestId;

  /// No description provided for @reqDetail_currentLocation.
  ///
  /// In en, this message translates to:
  /// **'Current location'**
  String get reqDetail_currentLocation;

  /// No description provided for @reqDetail_delivered.
  ///
  /// In en, this message translates to:
  /// **'Delivered'**
  String get reqDetail_delivered;

  /// No description provided for @reqDetail_deliveredBannerMessage.
  ///
  /// In en, this message translates to:
  /// **'Your cargo has been delivered safely.'**
  String get reqDetail_deliveredBannerMessage;

  /// No description provided for @reqDetail_deliveredTo.
  ///
  /// In en, this message translates to:
  /// **'Delivered to {destination}'**
  String reqDetail_deliveredTo(String destination);

  /// No description provided for @reqDetail_deliveryDeadline.
  ///
  /// In en, this message translates to:
  /// **'Delivery date'**
  String get reqDetail_deliveryDeadline;

  /// No description provided for @reqDetail_demoTripReached.
  ///
  /// In en, this message translates to:
  /// **'Reached {town}'**
  String reqDetail_demoTripReached(String town);

  /// No description provided for @reqDetail_destination.
  ///
  /// In en, this message translates to:
  /// **'Drop-off'**
  String get reqDetail_destination;

  /// No description provided for @reqDetail_details.
  ///
  /// In en, this message translates to:
  /// **'Details'**
  String get reqDetail_details;

  /// No description provided for @reqDetail_due.
  ///
  /// In en, this message translates to:
  /// **'Due {deadline}'**
  String reqDetail_due(String deadline);

  /// No description provided for @reqDetail_editRequest.
  ///
  /// In en, this message translates to:
  /// **'Edit request'**
  String get reqDetail_editRequest;

  /// No description provided for @reqDetail_etaDetails.
  ///
  /// In en, this message translates to:
  /// **'ETA {time} ({km} km left)'**
  String reqDetail_etaDetails(String time, String km);

  /// No description provided for @reqDetail_experience.
  ///
  /// In en, this message translates to:
  /// **'Experience'**
  String get reqDetail_experience;

  /// No description provided for @reqDetail_exploreLoads.
  ///
  /// In en, this message translates to:
  /// **'Shared loads & drivers'**
  String get reqDetail_exploreLoads;

  /// No description provided for @reqDetail_exploreSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Share a truck to save money or pick a driver.'**
  String get reqDetail_exploreSubtitle;

  /// No description provided for @reqDetail_findTransporters.
  ///
  /// In en, this message translates to:
  /// **'Find drivers'**
  String get reqDetail_findTransporters;

  /// No description provided for @reqDetail_fitsTonPlus.
  ///
  /// In en, this message translates to:
  /// **'Fits 1+ tonne'**
  String get reqDetail_fitsTonPlus;

  /// No description provided for @reqDetail_freeCapacity.
  ///
  /// In en, this message translates to:
  /// **'Free space'**
  String get reqDetail_freeCapacity;

  /// No description provided for @reqDetail_goods.
  ///
  /// In en, this message translates to:
  /// **'Goods'**
  String get reqDetail_goods;

  /// No description provided for @reqDetail_goodsType.
  ///
  /// In en, this message translates to:
  /// **'Goods type'**
  String get reqDetail_goodsType;

  /// No description provided for @reqDetail_illustrativeEstimate.
  ///
  /// In en, this message translates to:
  /// **'Estimated price'**
  String get reqDetail_illustrativeEstimate;

  /// No description provided for @reqDetail_issueCannotReachDriver.
  ///
  /// In en, this message translates to:
  /// **'Cannot reach driver'**
  String get reqDetail_issueCannotReachDriver;

  /// No description provided for @reqDetail_issueCargoDamaged.
  ///
  /// In en, this message translates to:
  /// **'Cargo damaged'**
  String get reqDetail_issueCargoDamaged;

  /// No description provided for @reqDetail_issueDriverDelayed.
  ///
  /// In en, this message translates to:
  /// **'Driver is delayed'**
  String get reqDetail_issueDriverDelayed;

  /// No description provided for @reqDetail_issueNoted.
  ///
  /// In en, this message translates to:
  /// **'Issue noted ({issue}) for {requestId}'**
  String reqDetail_issueNoted(String issue, String requestId);

  /// No description provided for @reqDetail_issueOffRoute.
  ///
  /// In en, this message translates to:
  /// **'Driver left the planned route'**
  String get reqDetail_issueOffRoute;

  /// No description provided for @reqDetail_issueOther.
  ///
  /// In en, this message translates to:
  /// **'Other issue'**
  String get reqDetail_issueOther;

  /// No description provided for @reqDetail_joinPool.
  ///
  /// In en, this message translates to:
  /// **'Share truck'**
  String get reqDetail_joinPool;

  /// No description provided for @reqDetail_joinPoolMessage.
  ///
  /// In en, this message translates to:
  /// **'Request to share the truck on {pickup} to {destination}?'**
  String reqDetail_joinPoolMessage(String pickup, String destination);

  /// No description provided for @reqDetail_joinPoolQuestion.
  ///
  /// In en, this message translates to:
  /// **'Share this truck?'**
  String get reqDetail_joinPoolQuestion;

  /// No description provided for @reqDetail_keepRequest.
  ///
  /// In en, this message translates to:
  /// **'Keep request'**
  String get reqDetail_keepRequest;

  /// No description provided for @reqDetail_live.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get reqDetail_live;

  /// No description provided for @reqDetail_liveDataMessage.
  ///
  /// In en, this message translates to:
  /// **'Showing live loads and drivers from the server.'**
  String get reqDetail_liveDataMessage;

  /// No description provided for @reqDetail_liveDataTitle.
  ///
  /// In en, this message translates to:
  /// **'Live data'**
  String get reqDetail_liveDataTitle;

  /// No description provided for @reqDetail_liveTracking.
  ///
  /// In en, this message translates to:
  /// **'Live tracking'**
  String get reqDetail_liveTracking;

  /// No description provided for @reqDetail_marketplace.
  ///
  /// In en, this message translates to:
  /// **'Available drivers'**
  String get reqDetail_marketplace;

  /// No description provided for @reqDetail_movingAlongCorridor.
  ///
  /// In en, this message translates to:
  /// **'Moving along planned route'**
  String get reqDetail_movingAlongCorridor;

  /// No description provided for @reqDetail_next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get reqDetail_next;

  /// No description provided for @reqDetail_noPooledMatch.
  ///
  /// In en, this message translates to:
  /// **'No shared trucks match \"{query}\"'**
  String reqDetail_noPooledMatch(String query);

  /// No description provided for @reqDetail_noSharedLoadsMessage.
  ///
  /// In en, this message translates to:
  /// **'Check back later for trucks going your way.'**
  String get reqDetail_noSharedLoadsMessage;

  /// No description provided for @reqDetail_noSharedLoadsTitle.
  ///
  /// In en, this message translates to:
  /// **'No shared trucks yet'**
  String get reqDetail_noSharedLoadsTitle;

  /// No description provided for @reqDetail_noTransportersMatchMessage.
  ///
  /// In en, this message translates to:
  /// **'Try clearing filters or search terms.'**
  String get reqDetail_noTransportersMatchMessage;

  /// No description provided for @reqDetail_noTransportersMatchTitle.
  ///
  /// In en, this message translates to:
  /// **'No drivers match'**
  String get reqDetail_noTransportersMatchTitle;

  /// No description provided for @reqDetail_notes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get reqDetail_notes;

  /// No description provided for @reqDetail_onTrip.
  ///
  /// In en, this message translates to:
  /// **'On trip'**
  String get reqDetail_onTrip;

  /// No description provided for @reqDetail_open.
  ///
  /// In en, this message translates to:
  /// **'Open'**
  String get reqDetail_open;

  /// No description provided for @reqDetail_partLoadOnly.
  ///
  /// In en, this message translates to:
  /// **'Part load'**
  String get reqDetail_partLoadOnly;

  /// No description provided for @reqDetail_pending.
  ///
  /// In en, this message translates to:
  /// **'Pending'**
  String get reqDetail_pending;

  /// No description provided for @reqDetail_pendingDeadline.
  ///
  /// In en, this message translates to:
  /// **'Expected by {deadline}'**
  String reqDetail_pendingDeadline(String deadline);

  /// No description provided for @reqDetail_perishable.
  ///
  /// In en, this message translates to:
  /// **'Spoils quickly'**
  String get reqDetail_perishable;

  /// No description provided for @reqDetail_pickup.
  ///
  /// In en, this message translates to:
  /// **'Pick-up'**
  String get reqDetail_pickup;

  /// No description provided for @reqDetail_pickupAndDelivery.
  ///
  /// In en, this message translates to:
  /// **'Pick-up & drop-off'**
  String get reqDetail_pickupAndDelivery;

  /// No description provided for @reqDetail_pickupSimulated.
  ///
  /// In en, this message translates to:
  /// **'Picked up from {pickup}'**
  String reqDetail_pickupSimulated(String pickup);

  /// No description provided for @reqDetail_pickupTime.
  ///
  /// In en, this message translates to:
  /// **'Pick-up time'**
  String get reqDetail_pickupTime;

  /// No description provided for @reqDetail_pooledLoadsCount.
  ///
  /// In en, this message translates to:
  /// **'{count} shared'**
  String reqDetail_pooledLoadsCount(String count);

  /// No description provided for @reqDetail_poolingUnsupported.
  ///
  /// In en, this message translates to:
  /// **'Sharing is not available for this load yet.'**
  String get reqDetail_poolingUnsupported;

  /// No description provided for @reqDetail_porterAssigned.
  ///
  /// In en, this message translates to:
  /// **'{driver} assigned to {requestId}'**
  String reqDetail_porterAssigned(String driver, String requestId);

  /// No description provided for @reqDetail_porterProfilesApi.
  ///
  /// In en, this message translates to:
  /// **'Driver profiles are loaded from the server.'**
  String get reqDetail_porterProfilesApi;

  /// No description provided for @reqDetail_porterProfilesApiShort.
  ///
  /// In en, this message translates to:
  /// **'Live driver list'**
  String get reqDetail_porterProfilesApiShort;

  /// No description provided for @reqDetail_postRequestFirst.
  ///
  /// In en, this message translates to:
  /// **'Post a load request first to assign a driver.'**
  String get reqDetail_postRequestFirst;

  /// No description provided for @reqDetail_postedBy.
  ///
  /// In en, this message translates to:
  /// **'Posted by {shipper} • {time}'**
  String reqDetail_postedBy(String shipper, String time);

  /// No description provided for @reqDetail_priceBreakdown.
  ///
  /// In en, this message translates to:
  /// **'Price details'**
  String get reqDetail_priceBreakdown;

  /// No description provided for @reqDetail_priceEstimate.
  ///
  /// In en, this message translates to:
  /// **'Price estimate'**
  String get reqDetail_priceEstimate;

  /// No description provided for @reqDetail_progressPercent.
  ///
  /// In en, this message translates to:
  /// **'{percent}% complete'**
  String reqDetail_progressPercent(String percent);

  /// No description provided for @reqDetail_proofOfDeliveryMessage.
  ///
  /// In en, this message translates to:
  /// **'Delivery confirmed for request {requestId}.'**
  String reqDetail_proofOfDeliveryMessage(String requestId);

  /// No description provided for @reqDetail_proofOfDeliveryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delivery receipt'**
  String get reqDetail_proofOfDeliveryTitle;

  /// No description provided for @reqDetail_rating.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get reqDetail_rating;

  /// No description provided for @reqDetail_recently.
  ///
  /// In en, this message translates to:
  /// **'Recently'**
  String get reqDetail_recently;

  /// No description provided for @reqDetail_replaySimulation.
  ///
  /// In en, this message translates to:
  /// **'Refresh tracking'**
  String get reqDetail_replaySimulation;

  /// No description provided for @reqDetail_reportAnIssue.
  ///
  /// In en, this message translates to:
  /// **'Report an issue'**
  String get reqDetail_reportAnIssue;

  /// No description provided for @reqDetail_reportIssue.
  ///
  /// In en, this message translates to:
  /// **'Report issue'**
  String get reqDetail_reportIssue;

  /// No description provided for @reqDetail_reportIssueDemoMessage.
  ///
  /// In en, this message translates to:
  /// **'Select the issue below to let us know.'**
  String get reqDetail_reportIssueDemoMessage;

  /// No description provided for @reqDetail_requestActions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get reqDetail_requestActions;

  /// No description provided for @reqDetail_requestCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled'**
  String get reqDetail_requestCancelled;

  /// No description provided for @reqDetail_requestDetails.
  ///
  /// In en, this message translates to:
  /// **'Request details'**
  String get reqDetail_requestDetails;

  /// No description provided for @reqDetail_requestNotFoundMessage.
  ///
  /// In en, this message translates to:
  /// **'This request could not be found.'**
  String get reqDetail_requestNotFoundMessage;

  /// No description provided for @reqDetail_requestNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Request not found'**
  String get reqDetail_requestNotFoundTitle;

  /// No description provided for @reqDetail_route.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get reqDetail_route;

  /// No description provided for @reqDetail_routeWeightSummary.
  ///
  /// In en, this message translates to:
  /// **'{pickup} → {destination} • {weightKg} kg'**
  String reqDetail_routeWeightSummary(
    String pickup,
    String destination,
    String weightKg,
  );

  /// No description provided for @reqDetail_searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search town or driver'**
  String get reqDetail_searchHint;

  /// No description provided for @reqDetail_shareLink.
  ///
  /// In en, this message translates to:
  /// **'Share tracking'**
  String get reqDetail_shareLink;

  /// No description provided for @reqDetail_shareTruckMessage.
  ///
  /// In en, this message translates to:
  /// **'Share truck space with other loads on the same route to save money.'**
  String get reqDetail_shareTruckMessage;

  /// No description provided for @reqDetail_shareTruckTitle.
  ///
  /// In en, this message translates to:
  /// **'Share the truck'**
  String get reqDetail_shareTruckTitle;

  /// No description provided for @reqDetail_shipmentCancelled.
  ///
  /// In en, this message translates to:
  /// **'Request cancelled'**
  String get reqDetail_shipmentCancelled;

  /// No description provided for @reqDetail_shipmentNotFoundTitle.
  ///
  /// In en, this message translates to:
  /// **'Request not found'**
  String get reqDetail_shipmentNotFoundTitle;

  /// No description provided for @reqDetail_shipmentNotTrackable.
  ///
  /// In en, this message translates to:
  /// **'Tracking starts once a driver is assigned.'**
  String get reqDetail_shipmentNotTrackable;

  /// No description provided for @reqDetail_shipmentTimeline.
  ///
  /// In en, this message translates to:
  /// **'Trip progress'**
  String get reqDetail_shipmentTimeline;

  /// No description provided for @reqDetail_simulated.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get reqDetail_simulated;

  /// No description provided for @reqDetail_simulatedArrival.
  ///
  /// In en, this message translates to:
  /// **'Estimated arrival'**
  String get reqDetail_simulatedArrival;

  /// No description provided for @reqDetail_simulatedLiveTrip.
  ///
  /// In en, this message translates to:
  /// **'Trip in progress'**
  String get reqDetail_simulatedLiveTrip;

  /// No description provided for @reqDetail_simulatedProofGenerated.
  ///
  /// In en, this message translates to:
  /// **'Delivered to {town}'**
  String reqDetail_simulatedProofGenerated(String town);

  /// No description provided for @reqDetail_simulationRunning.
  ///
  /// In en, this message translates to:
  /// **'Tracking active'**
  String get reqDetail_simulationRunning;

  /// No description provided for @reqDetail_thousandKgFree.
  ///
  /// In en, this message translates to:
  /// **'1000+ kg free'**
  String get reqDetail_thousandKgFree;

  /// No description provided for @reqDetail_timelineBeingTransported.
  ///
  /// In en, this message translates to:
  /// **'Your cargo is on the way.'**
  String get reqDetail_timelineBeingTransported;

  /// No description provided for @reqDetail_timelineCargoInTransit.
  ///
  /// In en, this message translates to:
  /// **'On the way'**
  String get reqDetail_timelineCargoInTransit;

  /// No description provided for @reqDetail_timelineCargoPickedUp.
  ///
  /// In en, this message translates to:
  /// **'Cargo picked up'**
  String get reqDetail_timelineCargoPickedUp;

  /// No description provided for @reqDetail_timelineInTransit.
  ///
  /// In en, this message translates to:
  /// **'On the way'**
  String get reqDetail_timelineInTransit;

  /// No description provided for @reqDetail_timelinePickupScheduled.
  ///
  /// In en, this message translates to:
  /// **'Pick-up scheduled'**
  String get reqDetail_timelinePickupScheduled;

  /// No description provided for @reqDetail_timelineRequestPublished.
  ///
  /// In en, this message translates to:
  /// **'Request posted'**
  String get reqDetail_timelineRequestPublished;

  /// No description provided for @reqDetail_timelineShipperPosted.
  ///
  /// In en, this message translates to:
  /// **'Your load request is live.'**
  String get reqDetail_timelineShipperPosted;

  /// No description provided for @reqDetail_timelineTransportedSuccessfully.
  ///
  /// In en, this message translates to:
  /// **'Delivered safely.'**
  String get reqDetail_timelineTransportedSuccessfully;

  /// No description provided for @reqDetail_timelineTransporterAssigned.
  ///
  /// In en, this message translates to:
  /// **'Driver assigned'**
  String get reqDetail_timelineTransporterAssigned;

  /// No description provided for @reqDetail_timelineTransporterMatched.
  ///
  /// In en, this message translates to:
  /// **'A driver accepted your load.'**
  String get reqDetail_timelineTransporterMatched;

  /// No description provided for @reqDetail_timelineVisibleToPorters.
  ///
  /// In en, this message translates to:
  /// **'Nearby drivers can see your load.'**
  String get reqDetail_timelineVisibleToPorters;

  /// No description provided for @reqDetail_timelineWaitingForTransporter.
  ///
  /// In en, this message translates to:
  /// **'Waiting for driver'**
  String get reqDetail_timelineWaitingForTransporter;

  /// No description provided for @reqDetail_trackShipment.
  ///
  /// In en, this message translates to:
  /// **'Track load'**
  String get reqDetail_trackShipment;

  /// No description provided for @reqDetail_trackingLinkCopied.
  ///
  /// In en, this message translates to:
  /// **'Tracking details copied'**
  String get reqDetail_trackingLinkCopied;

  /// No description provided for @reqDetail_trackingLinkFor.
  ///
  /// In en, this message translates to:
  /// **'Tracking link for {requestId}'**
  String reqDetail_trackingLinkFor(String requestId);

  /// No description provided for @reqDetail_transportersCount.
  ///
  /// In en, this message translates to:
  /// **'{count} drivers'**
  String reqDetail_transportersCount(String count);

  /// No description provided for @reqDetail_tripDetails.
  ///
  /// In en, this message translates to:
  /// **'Trip details'**
  String get reqDetail_tripDetails;

  /// No description provided for @reqDetail_tripsDone.
  ///
  /// In en, this message translates to:
  /// **'Trips done'**
  String get reqDetail_tripsDone;

  /// No description provided for @reqDetail_understandWeightEstimate.
  ///
  /// In en, this message translates to:
  /// **'See how price is calculated'**
  String get reqDetail_understandWeightEstimate;

  /// No description provided for @reqDetail_urgency.
  ///
  /// In en, this message translates to:
  /// **'Urgency'**
  String get reqDetail_urgency;

  /// No description provided for @reqDetail_usualCorridors.
  ///
  /// In en, this message translates to:
  /// **'Usual routes'**
  String get reqDetail_usualCorridors;

  /// No description provided for @reqDetail_vehiclePreference.
  ///
  /// In en, this message translates to:
  /// **'Vehicle'**
  String get reqDetail_vehiclePreference;

  /// No description provided for @reqDetail_viewProfile.
  ///
  /// In en, this message translates to:
  /// **'View profile'**
  String get reqDetail_viewProfile;

  /// No description provided for @reqDetail_viewReceipt.
  ///
  /// In en, this message translates to:
  /// **'View receipt'**
  String get reqDetail_viewReceipt;

  /// No description provided for @reqDetail_waitingForPickup.
  ///
  /// In en, this message translates to:
  /// **'Waiting for pick-up at {pickup}'**
  String reqDetail_waitingForPickup(String pickup);

  /// No description provided for @reqDetail_weight.
  ///
  /// In en, this message translates to:
  /// **'Weight'**
  String get reqDetail_weight;

  /// No description provided for @reqDetail_weightKg.
  ///
  /// In en, this message translates to:
  /// **'{weightKg} kg'**
  String reqDetail_weightKg(String weightKg);

  /// No description provided for @reqDetail_within30Min.
  ///
  /// In en, this message translates to:
  /// **'Within 30 min'**
  String get reqDetail_within30Min;

  /// No description provided for @reqDetail_years.
  ///
  /// In en, this message translates to:
  /// **'{years} yrs'**
  String reqDetail_years(String years);

  /// No description provided for @opt_title.
  ///
  /// In en, this message translates to:
  /// **'Route planning'**
  String get opt_title;

  /// No description provided for @opt_notConnected.
  ///
  /// In en, this message translates to:
  /// **'Automated route planning is not connected to a live routing service yet.'**
  String get opt_notConnected;

  /// No description provided for @opt_browseLoads.
  ///
  /// In en, this message translates to:
  /// **'Browse live loads'**
  String get opt_browseLoads;

  /// No description provided for @dev_title.
  ///
  /// In en, this message translates to:
  /// **'Route alert'**
  String get dev_title;

  /// No description provided for @dev_headerTitle.
  ///
  /// In en, this message translates to:
  /// **'Route alert'**
  String get dev_headerTitle;

  /// No description provided for @dev_tripNotFound.
  ///
  /// In en, this message translates to:
  /// **'Trip not found'**
  String get dev_tripNotFound;

  /// No description provided for @dev_tripNotFoundMsg.
  ///
  /// In en, this message translates to:
  /// **'Route alerts need an active trip. Return to Trips to choose one.'**
  String get dev_tripNotFoundMsg;

  /// No description provided for @dev_tripDetails.
  ///
  /// In en, this message translates to:
  /// **'Trip details'**
  String get dev_tripDetails;

  /// No description provided for @dev_offRouteHeading.
  ///
  /// In en, this message translates to:
  /// **'You are off the planned route'**
  String get dev_offRouteHeading;

  /// No description provided for @dev_detectedDetails.
  ///
  /// In en, this message translates to:
  /// **'Updated at {time} • {tripId}'**
  String dev_detectedDetails(String time, String tripId);

  /// No description provided for @dev_assignedDriver.
  ///
  /// In en, this message translates to:
  /// **'Your trip'**
  String get dev_assignedDriver;

  /// No description provided for @dev_tripStatusLine.
  ///
  /// In en, this message translates to:
  /// **'{tripId} • {status}'**
  String dev_tripStatusLine(String tripId, String status);

  /// No description provided for @dev_reportedReason.
  ///
  /// In en, this message translates to:
  /// **'Why did you leave the route?'**
  String get dev_reportedReason;

  /// No description provided for @dev_reasonSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick a reason so the sender knows.'**
  String get dev_reasonSubtitle;

  /// No description provided for @dev_reasonTraffic.
  ///
  /// In en, this message translates to:
  /// **'Traffic'**
  String get dev_reasonTraffic;

  /// No description provided for @dev_reasonRoadClosure.
  ///
  /// In en, this message translates to:
  /// **'Road closed'**
  String get dev_reasonRoadClosure;

  /// No description provided for @dev_reasonDriverError.
  ///
  /// In en, this message translates to:
  /// **'Wrong turn'**
  String get dev_reasonDriverError;

  /// No description provided for @dev_reasonUnknown.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get dev_reasonUnknown;

  /// No description provided for @dev_infoMessage.
  ///
  /// In en, this message translates to:
  /// **'You can get back to the planned route or take the new route. Taking the new route updates your trip distance and time estimate.'**
  String get dev_infoMessage;

  /// No description provided for @dev_instructReturn.
  ///
  /// In en, this message translates to:
  /// **'Get back to the route'**
  String get dev_instructReturn;

  /// No description provided for @dev_recordingDetour.
  ///
  /// In en, this message translates to:
  /// **'Saving new route...'**
  String get dev_recordingDetour;

  /// No description provided for @dev_acceptDetour.
  ///
  /// In en, this message translates to:
  /// **'Take the new route'**
  String get dev_acceptDetour;

  /// No description provided for @dev_alertSent.
  ///
  /// In en, this message translates to:
  /// **'Update ready to share with sender.'**
  String get dev_alertSent;

  /// No description provided for @dev_sendAlert.
  ///
  /// In en, this message translates to:
  /// **'Tell the sender about the delay'**
  String get dev_sendAlert;

  /// No description provided for @dev_handledTitle.
  ///
  /// In en, this message translates to:
  /// **'Route updated'**
  String get dev_handledTitle;

  /// No description provided for @dev_handledMessage.
  ///
  /// In en, this message translates to:
  /// **'Your trip distance and time estimate have been updated. Open route view to check the new plan.'**
  String get dev_handledMessage;

  /// No description provided for @dev_openRouteControl.
  ///
  /// In en, this message translates to:
  /// **'Open route view'**
  String get dev_openRouteControl;

  /// No description provided for @dev_backToTrip.
  ///
  /// In en, this message translates to:
  /// **'Back to trip'**
  String get dev_backToTrip;

  /// No description provided for @dev_detourAccepted.
  ///
  /// In en, this message translates to:
  /// **'New route saved for {tripId}.'**
  String dev_detourAccepted(String tripId);

  /// No description provided for @dev_updateRouteFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not update route: {error}'**
  String dev_updateRouteFailed(String error);

  /// No description provided for @dev_liveNavNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Live GPS navigation is not connected yet. Follow road signs or the map.'**
  String get dev_liveNavNotConnected;

  /// No description provided for @dev_noLiveTrackingNote.
  ///
  /// In en, this message translates to:
  /// **'Live GPS tracking is not connected yet.'**
  String get dev_noLiveTrackingNote;

  /// No description provided for @findLoads_eyebrow.
  ///
  /// In en, this message translates to:
  /// **'Load board'**
  String get findLoads_eyebrow;

  /// No description provided for @findLoads_title.
  ///
  /// In en, this message translates to:
  /// **'Find loads'**
  String get findLoads_title;

  /// No description provided for @findLoads_availableCount.
  ///
  /// In en, this message translates to:
  /// **'{filtered} of {total} available loads'**
  String findLoads_availableCount(int filtered, int total);

  /// No description provided for @findLoads_pausedTitle.
  ///
  /// In en, this message translates to:
  /// **'You are paused'**
  String get findLoads_pausedTitle;

  /// No description provided for @findLoads_pausedMessage.
  ///
  /// In en, this message translates to:
  /// **'Current trips continue, but new loads will not be suggested. Turn availability back on in Profile or Home.'**
  String get findLoads_pausedMessage;

  /// No description provided for @findLoads_searchHint.
  ///
  /// In en, this message translates to:
  /// **'Search cargo or place'**
  String get findLoads_searchHint;

  /// No description provided for @findLoads_feedEmpty.
  ///
  /// In en, this message translates to:
  /// **'No loads right now'**
  String get findLoads_feedEmpty;

  /// No description provided for @findLoads_noMatch.
  ///
  /// In en, this message translates to:
  /// **'No loads match these filters'**
  String get findLoads_noMatch;

  /// No description provided for @findLoads_feedEmptyMsg.
  ///
  /// In en, this message translates to:
  /// **'Check back later for new loads.'**
  String get findLoads_feedEmptyMsg;

  /// No description provided for @findLoads_noMatchMsg.
  ///
  /// In en, this message translates to:
  /// **'Clear the search to see more loads.'**
  String get findLoads_noMatchMsg;

  /// No description provided for @findLoads_refreshBoard.
  ///
  /// In en, this message translates to:
  /// **'Refresh load board'**
  String get findLoads_refreshBoard;

  /// No description provided for @findLoads_clearFilters.
  ///
  /// In en, this message translates to:
  /// **'Clear filters'**
  String get findLoads_clearFilters;

  /// No description provided for @findLoads_boardRefreshed.
  ///
  /// In en, this message translates to:
  /// **'Load board refreshed.'**
  String get findLoads_boardRefreshed;

  /// No description provided for @findLoads_hiddenSession.
  ///
  /// In en, this message translates to:
  /// **'Load hidden for now.'**
  String get findLoads_hiddenSession;

  /// No description provided for @findLoads_undo.
  ///
  /// In en, this message translates to:
  /// **'Undo'**
  String get findLoads_undo;

  /// No description provided for @findLoads_notForMe.
  ///
  /// In en, this message translates to:
  /// **'Not for me'**
  String get findLoads_notForMe;

  /// No description provided for @trips_eyebrow.
  ///
  /// In en, this message translates to:
  /// **'Driver workspace'**
  String get trips_eyebrow;

  /// No description provided for @trips_title.
  ///
  /// In en, this message translates to:
  /// **'My trips'**
  String get trips_title;

  /// No description provided for @trips_summary.
  ///
  /// In en, this message translates to:
  /// **'{active} active • {completed} completed • {total} total'**
  String trips_summary(int active, int completed, int total);

  /// No description provided for @trips_filterAll.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get trips_filterAll;

  /// No description provided for @trips_filterActive.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get trips_filterActive;

  /// No description provided for @trips_filterCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get trips_filterCompleted;

  /// No description provided for @trips_filterCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get trips_filterCancelled;

  /// No description provided for @trips_refreshed.
  ///
  /// In en, this message translates to:
  /// **'Trips refreshed.'**
  String get trips_refreshed;

  /// No description provided for @trips_noTripsYet.
  ///
  /// In en, this message translates to:
  /// **'No trips yet'**
  String get trips_noTripsYet;

  /// No description provided for @trips_nothingInFilter.
  ///
  /// In en, this message translates to:
  /// **'Nothing in this filter'**
  String get trips_nothingInFilter;

  /// No description provided for @trips_acceptFirstLoad.
  ///
  /// In en, this message translates to:
  /// **'Accept a load to start your first trip.'**
  String get trips_acceptFirstLoad;

  /// No description provided for @trips_chooseAnotherFilter.
  ///
  /// In en, this message translates to:
  /// **'Choose another filter to see trips.'**
  String get trips_chooseAnotherFilter;

  /// No description provided for @trips_showAll.
  ///
  /// In en, this message translates to:
  /// **'Show all'**
  String get trips_showAll;

  /// No description provided for @trips_combineLoadsNote.
  ///
  /// In en, this message translates to:
  /// **'Carry up to three loads on the same route to earn more on one trip.'**
  String get trips_combineLoadsNote;

  /// No description provided for @trips_planRoute.
  ///
  /// In en, this message translates to:
  /// **'Plan route'**
  String get trips_planRoute;

  /// No description provided for @trips_statusProposed.
  ///
  /// In en, this message translates to:
  /// **'Proposed'**
  String get trips_statusProposed;

  /// No description provided for @trips_statusAccepted.
  ///
  /// In en, this message translates to:
  /// **'Accepted'**
  String get trips_statusAccepted;

  /// No description provided for @trips_statusInProgress.
  ///
  /// In en, this message translates to:
  /// **'On the way'**
  String get trips_statusInProgress;

  /// No description provided for @trips_statusCompleted.
  ///
  /// In en, this message translates to:
  /// **'Completed'**
  String get trips_statusCompleted;

  /// No description provided for @trips_statusCancelled.
  ///
  /// In en, this message translates to:
  /// **'Cancelled'**
  String get trips_statusCancelled;

  /// No description provided for @tripDetail_selfHealUnavailable.
  ///
  /// In en, this message translates to:
  /// **'Route update is unavailable: {error}'**
  String tripDetail_selfHealUnavailable(String error);

  /// No description provided for @tripDetail_cannotReoptimise.
  ///
  /// In en, this message translates to:
  /// **'This trip cannot be re-ordered.'**
  String get tripDetail_cannotReoptimise;

  /// No description provided for @tripDetail_stopsResequenced.
  ///
  /// In en, this message translates to:
  /// **'Remaining stops updated • {duration} total.'**
  String tripDetail_stopsResequenced(String duration);

  /// No description provided for @tripDetail_cancelConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Cancel {tripId}?'**
  String tripDetail_cancelConfirmTitle(String tripId);

  /// No description provided for @tripDetail_cancelConfirmMessage.
  ///
  /// In en, this message translates to:
  /// **'The trip will stop and its loads will return to the open load board.'**
  String get tripDetail_cancelConfirmMessage;

  /// No description provided for @tripDetail_cancelTrip.
  ///
  /// In en, this message translates to:
  /// **'Cancel trip'**
  String get tripDetail_cancelTrip;

  /// No description provided for @tripDetail_keepTrip.
  ///
  /// In en, this message translates to:
  /// **'Keep trip'**
  String get tripDetail_keepTrip;

  /// No description provided for @tripDetail_tripCancelled.
  ///
  /// In en, this message translates to:
  /// **'Trip cancelled.'**
  String get tripDetail_tripCancelled;

  /// No description provided for @tripDetail_cancelFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not cancel trip: {error}'**
  String tripDetail_cancelFailed(String error);

  /// No description provided for @tripDetail_tripNotFoundMsg.
  ///
  /// In en, this message translates to:
  /// **'This trip could not be found. Return to Trips to choose another.'**
  String get tripDetail_tripNotFoundMsg;

  /// No description provided for @tripDetail_copyTripId.
  ///
  /// In en, this message translates to:
  /// **'Copy trip ID'**
  String get tripDetail_copyTripId;

  /// No description provided for @tripDetail_copied.
  ///
  /// In en, this message translates to:
  /// **'{tripId} copied.'**
  String tripDetail_copied(String tripId);

  /// No description provided for @tripDetail_tripActions.
  ///
  /// In en, this message translates to:
  /// **'Trip actions'**
  String get tripDetail_tripActions;

  /// No description provided for @tripDetail_routeControl.
  ///
  /// In en, this message translates to:
  /// **'Route control'**
  String get tripDetail_routeControl;

  /// No description provided for @tripDetail_reportRouteIssue.
  ///
  /// In en, this message translates to:
  /// **'Report route change'**
  String get tripDetail_reportRouteIssue;

  /// No description provided for @tripDetail_vehicleCargoSummary.
  ///
  /// In en, this message translates to:
  /// **'{vehicle} • {number} • {count} cargo'**
  String tripDetail_vehicleCargoSummary(
    String vehicle,
    String number,
    int count,
  );

  /// No description provided for @tripDetail_needsUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'Route needs update'**
  String get tripDetail_needsUpdateTitle;

  /// No description provided for @tripDetail_needsUpdateMessage.
  ///
  /// In en, this message translates to:
  /// **'Cargo changed after a cancellation. Update the remaining stops while keeping completed stops fixed.'**
  String get tripDetail_needsUpdateMessage;

  /// No description provided for @tripDetail_updateNow.
  ///
  /// In en, this message translates to:
  /// **'Update stops now'**
  String get tripDetail_updateNow;

  /// No description provided for @tripDetail_estimated.
  ///
  /// In en, this message translates to:
  /// **'Estimated'**
  String get tripDetail_estimated;

  /// No description provided for @tripDetail_distance.
  ///
  /// In en, this message translates to:
  /// **'Distance'**
  String get tripDetail_distance;

  /// No description provided for @tripDetail_cargo.
  ///
  /// In en, this message translates to:
  /// **'Cargo'**
  String get tripDetail_cargo;

  /// No description provided for @tripDetail_vehicleFill.
  ///
  /// In en, this message translates to:
  /// **'Vehicle fill'**
  String get tripDetail_vehicleFill;

  /// No description provided for @tripDetail_weightUsed.
  ///
  /// In en, this message translates to:
  /// **'Weight used'**
  String get tripDetail_weightUsed;

  /// No description provided for @tripDetail_weightCapacityHelper.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of vehicle capacity'**
  String tripDetail_weightCapacityHelper(int percent);

  /// No description provided for @tripDetail_volumeUsed.
  ///
  /// In en, this message translates to:
  /// **'Space used'**
  String get tripDetail_volumeUsed;

  /// No description provided for @tripDetail_volumeCapacityHelper.
  ///
  /// In en, this message translates to:
  /// **'{percent}% of vehicle space'**
  String tripDetail_volumeCapacityHelper(int percent);

  /// No description provided for @tripDetail_departureLine.
  ///
  /// In en, this message translates to:
  /// **'Departure {date} • {duration}'**
  String tripDetail_departureLine(String date, String duration);

  /// No description provided for @tripDetail_stopSequence.
  ///
  /// In en, this message translates to:
  /// **'Stop order'**
  String get tripDetail_stopSequence;

  /// No description provided for @tripDetail_outboundTab.
  ///
  /// In en, this message translates to:
  /// **'Outbound'**
  String get tripDetail_outboundTab;

  /// No description provided for @tripDetail_returnJourneyTab.
  ///
  /// In en, this message translates to:
  /// **'Your return journey'**
  String get tripDetail_returnJourneyTab;

  /// No description provided for @tripDetail_returnJourneyEmpty.
  ///
  /// In en, this message translates to:
  /// **'No profitable return-load route is available right now.'**
  String get tripDetail_returnJourneyEmpty;

  /// No description provided for @tripDetail_returnJourneyOptional.
  ///
  /// In en, this message translates to:
  /// **'This return route is optional. Loads are assigned only after you accept the complete proposal.'**
  String get tripDetail_returnJourneyOptional;

  /// No description provided for @tripDetail_returnJourneyAdded.
  ///
  /// In en, this message translates to:
  /// **'Return loads are attached to this trip.'**
  String get tripDetail_returnJourneyAdded;

  /// No description provided for @tripDetail_returnJourneyAccept.
  ///
  /// In en, this message translates to:
  /// **'Accept return journey'**
  String get tripDetail_returnJourneyAccept;

  /// No description provided for @tripDetail_returnJourneyProfit.
  ///
  /// In en, this message translates to:
  /// **'Estimated return profit'**
  String get tripDetail_returnJourneyProfit;

  /// No description provided for @tripDetail_returnJourneyStops.
  ///
  /// In en, this message translates to:
  /// **'Optimized return stops'**
  String get tripDetail_returnJourneyStops;

  /// No description provided for @tripDetail_pickupStop.
  ///
  /// In en, this message translates to:
  /// **'Pickup'**
  String get tripDetail_pickupStop;

  /// No description provided for @tripDetail_deliveryStop.
  ///
  /// In en, this message translates to:
  /// **'Delivery'**
  String get tripDetail_deliveryStop;

  /// No description provided for @tripDetail_stopSequenceSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick-ups before drop-offs'**
  String get tripDetail_stopSequenceSubtitle;

  /// No description provided for @tripDetail_scheduledStop.
  ///
  /// In en, this message translates to:
  /// **'Planned stop'**
  String get tripDetail_scheduledStop;

  /// No description provided for @tripDetail_cargoOnTrip.
  ///
  /// In en, this message translates to:
  /// **'Cargo on this trip'**
  String get tripDetail_cargoOnTrip;

  /// No description provided for @tripDetail_cargoListSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Loads linked to this trip'**
  String get tripDetail_cargoListSubtitle;

  /// No description provided for @tripDetail_noCargoAttached.
  ///
  /// In en, this message translates to:
  /// **'No cargo attached'**
  String get tripDetail_noCargoAttached;

  /// No description provided for @tripDetail_noCargoAttachedMsg.
  ///
  /// In en, this message translates to:
  /// **'Accepted loads linked to this trip will appear here.'**
  String get tripDetail_noCargoAttachedMsg;

  /// No description provided for @tripDetail_openRouteControl.
  ///
  /// In en, this message translates to:
  /// **'Open route control'**
  String get tripDetail_openRouteControl;

  /// No description provided for @tripDetail_routeChange.
  ///
  /// In en, this message translates to:
  /// **'Route change'**
  String get tripDetail_routeChange;

  /// No description provided for @tripDetail_updateRemainingStops.
  ///
  /// In en, this message translates to:
  /// **'Update remaining stops'**
  String get tripDetail_updateRemainingStops;

  /// No description provided for @tripDetail_cancelThisTrip.
  ///
  /// In en, this message translates to:
  /// **'Cancel this trip'**
  String get tripDetail_cancelThisTrip;

  /// No description provided for @tripDetail_viewReturnLoads.
  ///
  /// In en, this message translates to:
  /// **'View return loads'**
  String get tripDetail_viewReturnLoads;

  /// No description provided for @match_title.
  ///
  /// In en, this message translates to:
  /// **'Matching drivers'**
  String get match_title;

  /// No description provided for @match_notAvailable.
  ///
  /// In en, this message translates to:
  /// **'This request is no longer available for matching.'**
  String get match_notAvailable;

  /// No description provided for @match_driversFit.
  ///
  /// In en, this message translates to:
  /// **'{count} drivers fit this load'**
  String match_driversFit(int count);

  /// No description provided for @match_driversFitMsg.
  ///
  /// In en, this message translates to:
  /// **'Space and arrival time are live from the server. Assigning a driver updates both screens.'**
  String get match_driversFitMsg;

  /// No description provided for @match_nearbyDrivers.
  ///
  /// In en, this message translates to:
  /// **'Nearby drivers'**
  String get match_nearbyDrivers;

  /// No description provided for @match_shownCount.
  ///
  /// In en, this message translates to:
  /// **'{count} shown'**
  String match_shownCount(int count);

  /// No description provided for @match_bestOverall.
  ///
  /// In en, this message translates to:
  /// **'Best overall'**
  String get match_bestOverall;

  /// No description provided for @match_fitsCapacity.
  ///
  /// In en, this message translates to:
  /// **'Enough space'**
  String get match_fitsCapacity;

  /// No description provided for @match_nearestFirst.
  ///
  /// In en, this message translates to:
  /// **'Nearest first'**
  String get match_nearestFirst;

  /// No description provided for @match_noDriverFits.
  ///
  /// In en, this message translates to:
  /// **'No driver fits yet'**
  String get match_noDriverFits;

  /// No description provided for @match_noDriverFitsMsg.
  ///
  /// In en, this message translates to:
  /// **'No nearby vehicle can take {weightKg} kg right now. Try Best overall.'**
  String match_noDriverFitsMsg(int weightKg);

  /// No description provided for @match_showAllDrivers.
  ///
  /// In en, this message translates to:
  /// **'Show all drivers'**
  String get match_showAllDrivers;

  /// No description provided for @match_fitsLoad.
  ///
  /// In en, this message translates to:
  /// **'Fits this load'**
  String get match_fitsLoad;

  /// No description provided for @match_capacityShort.
  ///
  /// In en, this message translates to:
  /// **'Not enough space'**
  String get match_capacityShort;

  /// No description provided for @match_estimatedValue.
  ///
  /// In en, this message translates to:
  /// **'Estimated price'**
  String get match_estimatedValue;

  /// No description provided for @match_tooSmall.
  ///
  /// In en, this message translates to:
  /// **'Too small'**
  String get match_tooSmall;

  /// No description provided for @match_liveMatchingTitle.
  ///
  /// In en, this message translates to:
  /// **'Live matching'**
  String get match_liveMatchingTitle;

  /// No description provided for @match_liveMatchingMsg.
  ///
  /// In en, this message translates to:
  /// **'Ratings and arrival times help you choose the right driver for your load.'**
  String get match_liveMatchingMsg;

  /// No description provided for @match_assigningDriver.
  ///
  /// In en, this message translates to:
  /// **'Assigning driver…'**
  String get match_assigningDriver;

  /// No description provided for @match_syncingDashboards.
  ///
  /// In en, this message translates to:
  /// **'Updating both screens.'**
  String get match_syncingDashboards;

  /// No description provided for @match_confirmAssignment.
  ///
  /// In en, this message translates to:
  /// **'Confirm driver'**
  String get match_confirmAssignment;

  /// No description provided for @js_title.
  ///
  /// In en, this message translates to:
  /// **'Journey setup'**
  String get js_title;

  /// No description provided for @js_enterField.
  ///
  /// In en, this message translates to:
  /// **'Enter {label}'**
  String js_enterField(String label);

  /// No description provided for @js_enterValidField.
  ///
  /// In en, this message translates to:
  /// **'Enter a valid {label}'**
  String js_enterValidField(String label);

  /// No description provided for @js_chooseStartDest.
  ///
  /// In en, this message translates to:
  /// **'Choose both a start and drop-off place.'**
  String get js_chooseStartDest;

  /// No description provided for @js_differentTowns.
  ///
  /// In en, this message translates to:
  /// **'Start and drop-off must be different towns.'**
  String get js_differentTowns;

  /// No description provided for @js_couldNotSaveVehicle.
  ///
  /// In en, this message translates to:
  /// **'Could not save vehicle details: {error}'**
  String js_couldNotSaveVehicle(String error);

  /// No description provided for @js_journeySaved.
  ///
  /// In en, this message translates to:
  /// **'Journey saved • {km} km direct.'**
  String js_journeySaved(int km);

  /// No description provided for @js_formReset.
  ///
  /// In en, this message translates to:
  /// **'Journey form reset.'**
  String get js_formReset;

  /// No description provided for @js_bannerTitle.
  ///
  /// In en, this message translates to:
  /// **'This plan helps match loads'**
  String get js_bannerTitle;

  /// No description provided for @js_bannerMsg.
  ///
  /// In en, this message translates to:
  /// **'The optimizer uses your starting point, departure time, and vehicle capacity to suggest feasible multi-load trips.'**
  String get js_bannerMsg;

  /// No description provided for @js_routeSection.
  ///
  /// In en, this message translates to:
  /// **'Route'**
  String get js_routeSection;

  /// No description provided for @js_routeSubtitle.
  ///
  /// In en, this message translates to:
  /// **'The destination helps estimate your trip-time limit'**
  String get js_routeSubtitle;

  /// No description provided for @js_startLocation.
  ///
  /// In en, this message translates to:
  /// **'Start place'**
  String get js_startLocation;

  /// No description provided for @js_selectStart.
  ///
  /// In en, this message translates to:
  /// **'Select start place'**
  String get js_selectStart;

  /// No description provided for @js_destination.
  ///
  /// In en, this message translates to:
  /// **'End place'**
  String get js_destination;

  /// No description provided for @js_selectDest.
  ///
  /// In en, this message translates to:
  /// **'Select end place'**
  String get js_selectDest;

  /// No description provided for @js_kmDirect.
  ///
  /// In en, this message translates to:
  /// **'{km} km direct'**
  String js_kmDirect(int km);

  /// No description provided for @js_departureSection.
  ///
  /// In en, this message translates to:
  /// **'Departure'**
  String get js_departureSection;

  /// No description provided for @js_departureSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Pick-up times are checked against this time'**
  String get js_departureSubtitle;

  /// No description provided for @js_departureDate.
  ///
  /// In en, this message translates to:
  /// **'Departure date'**
  String get js_departureDate;

  /// No description provided for @js_departureTime.
  ///
  /// In en, this message translates to:
  /// **'Departure time'**
  String get js_departureTime;

  /// No description provided for @js_vehicleSection.
  ///
  /// In en, this message translates to:
  /// **'Vehicle & limits'**
  String get js_vehicleSection;

  /// No description provided for @js_vehicleSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Used to check truck space and extra distance'**
  String get js_vehicleSubtitle;

  /// No description provided for @js_vehicleType.
  ///
  /// In en, this message translates to:
  /// **'Vehicle type'**
  String get js_vehicleType;

  /// No description provided for @js_vehicleOption.
  ///
  /// In en, this message translates to:
  /// **'{label} • {kg} kg'**
  String js_vehicleOption(String label, int kg);

  /// No description provided for @js_regNumber.
  ///
  /// In en, this message translates to:
  /// **'Registration number'**
  String get js_regNumber;

  /// No description provided for @js_enterRegNumber.
  ///
  /// In en, this message translates to:
  /// **'Enter a registration number'**
  String get js_enterRegNumber;

  /// No description provided for @js_capacityKg.
  ///
  /// In en, this message translates to:
  /// **'Capacity (kg)'**
  String get js_capacityKg;

  /// No description provided for @js_capacityKgField.
  ///
  /// In en, this message translates to:
  /// **'capacity in kg'**
  String get js_capacityKgField;

  /// No description provided for @js_capacityM3.
  ///
  /// In en, this message translates to:
  /// **'Space (m³)'**
  String get js_capacityM3;

  /// No description provided for @js_capacityM3Field.
  ///
  /// In en, this message translates to:
  /// **'space in m³'**
  String get js_capacityM3Field;

  /// No description provided for @js_fuelType.
  ///
  /// In en, this message translates to:
  /// **'Fuel type'**
  String get js_fuelType;

  /// No description provided for @js_fuelDiesel.
  ///
  /// In en, this message translates to:
  /// **'Diesel'**
  String get js_fuelDiesel;

  /// No description provided for @js_fuelPetrol.
  ///
  /// In en, this message translates to:
  /// **'Petrol'**
  String get js_fuelPetrol;

  /// No description provided for @js_fuelCng.
  ///
  /// In en, this message translates to:
  /// **'CNG'**
  String get js_fuelCng;

  /// No description provided for @js_fuelElectric.
  ///
  /// In en, this message translates to:
  /// **'Electric'**
  String get js_fuelElectric;

  /// No description provided for @js_maxDetour.
  ///
  /// In en, this message translates to:
  /// **'Extra distance limit'**
  String get js_maxDetour;

  /// No description provided for @js_kmLabel.
  ///
  /// In en, this message translates to:
  /// **'{km} km'**
  String js_kmLabel(int km);

  /// No description provided for @js_detourHelper.
  ///
  /// In en, this message translates to:
  /// **'Loads that add more than this distance are skipped.'**
  String get js_detourHelper;

  /// No description provided for @js_routePref.
  ///
  /// In en, this message translates to:
  /// **'Route preference'**
  String get js_routePref;

  /// No description provided for @js_prefFastest.
  ///
  /// In en, this message translates to:
  /// **'Fastest route'**
  String get js_prefFastest;

  /// No description provided for @js_prefHighway.
  ///
  /// In en, this message translates to:
  /// **'Highway preferred'**
  String get js_prefHighway;

  /// No description provided for @js_prefAvoidCity.
  ///
  /// In en, this message translates to:
  /// **'Avoid city centre'**
  String get js_prefAvoidCity;

  /// No description provided for @js_timeBudgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Trip time limit'**
  String get js_timeBudgetTitle;

  /// No description provided for @js_directDistance.
  ///
  /// In en, this message translates to:
  /// **'Direct road distance'**
  String get js_directDistance;

  /// No description provided for @js_directEta.
  ///
  /// In en, this message translates to:
  /// **'Direct travel time'**
  String get js_directEta;

  /// No description provided for @js_maxDuration.
  ///
  /// In en, this message translates to:
  /// **'Max trip time'**
  String get js_maxDuration;

  /// No description provided for @js_timeBudgetNote.
  ///
  /// In en, this message translates to:
  /// **'Maximum trip time is 1.5x the direct travel time.'**
  String get js_timeBudgetNote;

  /// No description provided for @js_saveNote.
  ///
  /// In en, this message translates to:
  /// **'Saving runs the optimizer and shows proposed trips. Shipments are booked only after you accept a trip.'**
  String get js_saveNote;

  /// No description provided for @js_saving.
  ///
  /// In en, this message translates to:
  /// **'Saving…'**
  String get js_saving;

  /// No description provided for @js_findRoute.
  ///
  /// In en, this message translates to:
  /// **'Save route and find loads'**
  String get js_findRoute;

  /// No description provided for @js_saveOnly.
  ///
  /// In en, this message translates to:
  /// **'Save journey only'**
  String get js_saveOnly;

  /// No description provided for @js_resetForm.
  ///
  /// In en, this message translates to:
  /// **'Reset to default'**
  String get js_resetForm;

  /// No description provided for @rc_title.
  ///
  /// In en, this message translates to:
  /// **'Route control'**
  String get rc_title;

  /// No description provided for @rc_dynamicTitle.
  ///
  /// In en, this message translates to:
  /// **'Route control'**
  String get rc_dynamicTitle;

  /// No description provided for @rc_tripNotFoundMsg.
  ///
  /// In en, this message translates to:
  /// **'Route control needs an active trip.'**
  String get rc_tripNotFoundMsg;

  /// No description provided for @rc_incidentRoadBlock.
  ///
  /// In en, this message translates to:
  /// **'Road blockage'**
  String get rc_incidentRoadBlock;

  /// No description provided for @rc_incidentRoadBlockDesc.
  ///
  /// In en, this message translates to:
  /// **'Use this if a road on your route is blocked and you need an alternate way.'**
  String get rc_incidentRoadBlockDesc;

  /// No description provided for @rc_incidentDriver.
  ///
  /// In en, this message translates to:
  /// **'Vehicle trouble'**
  String get rc_incidentDriver;

  /// No description provided for @rc_incidentDriverDesc.
  ///
  /// In en, this message translates to:
  /// **'Use this if your vehicle has trouble and you need a slower or safer route.'**
  String get rc_incidentDriverDesc;

  /// No description provided for @rc_incidentBridge.
  ///
  /// In en, this message translates to:
  /// **'Bridge closed'**
  String get rc_incidentBridge;

  /// No description provided for @rc_incidentBridgeDesc.
  ///
  /// In en, this message translates to:
  /// **'A bridge on the route is closed. The detour may take longer than planned.'**
  String get rc_incidentBridgeDesc;

  /// No description provided for @rc_rerouted.
  ///
  /// In en, this message translates to:
  /// **'Rerouted'**
  String get rc_rerouted;

  /// No description provided for @rc_incident.
  ///
  /// In en, this message translates to:
  /// **'Issue'**
  String get rc_incident;

  /// No description provided for @rc_monitoring.
  ///
  /// In en, this message translates to:
  /// **'Active'**
  String get rc_monitoring;

  /// No description provided for @rc_monitoringOn.
  ///
  /// In en, this message translates to:
  /// **'Route check'**
  String get rc_monitoringOn;

  /// No description provided for @rc_monitoringDesc.
  ///
  /// In en, this message translates to:
  /// **'See how a road blockage, vehicle trouble, or closed bridge changes your estimated distance and time.'**
  String get rc_monitoringDesc;

  /// No description provided for @rc_checkIssue.
  ///
  /// In en, this message translates to:
  /// **'Check route issue'**
  String get rc_checkIssue;

  /// No description provided for @rc_checkIssueSub.
  ///
  /// In en, this message translates to:
  /// **'See estimated impact on your trip'**
  String get rc_checkIssueSub;

  /// No description provided for @rc_altSummary.
  ///
  /// In en, this message translates to:
  /// **'Est. +{km} km • +{min} min alternate route'**
  String rc_altSummary(String km, int min);

  /// No description provided for @rc_openAlert.
  ///
  /// In en, this message translates to:
  /// **'Open route alert'**
  String get rc_openAlert;

  /// No description provided for @rc_detected.
  ///
  /// In en, this message translates to:
  /// **'{label} reported'**
  String rc_detected(String label);

  /// No description provided for @rc_impactTitle.
  ///
  /// In en, this message translates to:
  /// **'Impact if rerouted'**
  String get rc_impactTitle;

  /// No description provided for @rc_duration.
  ///
  /// In en, this message translates to:
  /// **'Duration'**
  String get rc_duration;

  /// No description provided for @rc_timeBudget.
  ///
  /// In en, this message translates to:
  /// **'Time limit'**
  String get rc_timeBudget;

  /// No description provided for @rc_budgetFormula.
  ///
  /// In en, this message translates to:
  /// **'1.5x direct time'**
  String get rc_budgetFormula;

  /// No description provided for @rc_altRouteLine.
  ///
  /// In en, this message translates to:
  /// **'Alternate: {start} → Nelamangala → Doddaballapur → {end}.'**
  String rc_altRouteLine(String start, String end);

  /// No description provided for @rc_noFeasibleRoute.
  ///
  /// In en, this message translates to:
  /// **'No workable route found'**
  String get rc_noFeasibleRoute;

  /// No description provided for @rc_noFeasibleDesc.
  ///
  /// In en, this message translates to:
  /// **'The alternate route takes {newDur}, which is over the {budgetDur} limit. Keep the current route and reschedule affected stops.'**
  String rc_noFeasibleDesc(String newDur, String budgetDur);

  /// No description provided for @rc_keepCurrentRoute.
  ///
  /// In en, this message translates to:
  /// **'Keep current route'**
  String get rc_keepCurrentRoute;

  /// No description provided for @rc_keepCurrent.
  ///
  /// In en, this message translates to:
  /// **'Keep current'**
  String get rc_keepCurrent;

  /// No description provided for @rc_applying.
  ///
  /// In en, this message translates to:
  /// **'Applying…'**
  String get rc_applying;

  /// No description provided for @rc_acceptAlt.
  ///
  /// In en, this message translates to:
  /// **'Accept new route'**
  String get rc_acceptAlt;

  /// No description provided for @rc_dashedLineNote.
  ///
  /// In en, this message translates to:
  /// **'The dashed line shows the proposed detour.'**
  String get rc_dashedLineNote;

  /// No description provided for @rc_confirmedTitle.
  ///
  /// In en, this message translates to:
  /// **'New route confirmed'**
  String get rc_confirmedTitle;

  /// No description provided for @rc_confirmedMsg.
  ///
  /// In en, this message translates to:
  /// **'{tripId} now uses the new route ({km} km • {duration}).'**
  String rc_confirmedMsg(String tripId, int km, String duration);

  /// No description provided for @rc_confirmedSnack.
  ///
  /// In en, this message translates to:
  /// **'New route confirmed • +{km} km, +{min} min.'**
  String rc_confirmedSnack(String km, int min);

  /// No description provided for @rc_resetScenario.
  ///
  /// In en, this message translates to:
  /// **'Reset'**
  String get rc_resetScenario;

  /// No description provided for @rc_deviationAlert.
  ///
  /// In en, this message translates to:
  /// **'Route alert'**
  String get rc_deviationAlert;

  /// No description provided for @rc_backToDetails.
  ///
  /// In en, this message translates to:
  /// **'Back to trip details'**
  String get rc_backToDetails;

  /// No description provided for @rc_liveNotConnected.
  ///
  /// In en, this message translates to:
  /// **'Live road traffic monitoring is not connected yet.'**
  String get rc_liveNotConnected;

  /// No description provided for @postReqStep1Question.
  ///
  /// In en, this message translates to:
  /// **'What are you moving?'**
  String get postReqStep1Question;

  /// No description provided for @postReqStep2Question.
  ///
  /// In en, this message translates to:
  /// **'From where, to where?'**
  String get postReqStep2Question;

  /// No description provided for @postReqStep3Question.
  ///
  /// In en, this message translates to:
  /// **'When should we pick it up?'**
  String get postReqStep3Question;

  /// No description provided for @postReqReviewTitle.
  ///
  /// In en, this message translates to:
  /// **'Review & Send'**
  String get postReqReviewTitle;

  /// No description provided for @postReqYouPay.
  ///
  /// In en, this message translates to:
  /// **'You pay {amount}'**
  String postReqYouPay(String amount);

  /// No description provided for @postReqSeeDetails.
  ///
  /// In en, this message translates to:
  /// **'See details'**
  String get postReqSeeDetails;

  /// No description provided for @postReqMoreOptions.
  ///
  /// In en, this message translates to:
  /// **'More options'**
  String get postReqMoreOptions;

  /// No description provided for @postReqMoreOptionsHint.
  ///
  /// In en, this message translates to:
  /// **'Spoils quickly, vehicle type, share truck, notes'**
  String get postReqMoreOptionsHint;

  /// No description provided for @postReqToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get postReqToday;

  /// No description provided for @postReqTomorrow.
  ///
  /// In en, this message translates to:
  /// **'Tomorrow'**
  String get postReqTomorrow;

  /// No description provided for @postReqPickDate.
  ///
  /// In en, this message translates to:
  /// **'Pick a date'**
  String get postReqPickDate;

  /// No description provided for @postReqSwapLocations.
  ///
  /// In en, this message translates to:
  /// **'Swap places'**
  String get postReqSwapLocations;

  /// No description provided for @postReqSendRequest.
  ///
  /// In en, this message translates to:
  /// **'Send request'**
  String get postReqSendRequest;

  /// No description provided for @postReqDecreaseQty.
  ///
  /// In en, this message translates to:
  /// **'Decrease'**
  String get postReqDecreaseQty;

  /// No description provided for @postReqIncreaseQty.
  ///
  /// In en, this message translates to:
  /// **'Increase'**
  String get postReqIncreaseQty;

  /// No description provided for @postReqCatVegetables.
  ///
  /// In en, this message translates to:
  /// **'Vegetables'**
  String get postReqCatVegetables;

  /// No description provided for @postReqCatFruits.
  ///
  /// In en, this message translates to:
  /// **'Fruits'**
  String get postReqCatFruits;

  /// No description provided for @postReqCatGrain.
  ///
  /// In en, this message translates to:
  /// **'Grain'**
  String get postReqCatGrain;

  /// No description provided for @postReqCatDairy.
  ///
  /// In en, this message translates to:
  /// **'Milk & dairy'**
  String get postReqCatDairy;

  /// No description provided for @postReqCatOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get postReqCatOther;

  /// No description provided for @postReqItemNameOptional.
  ///
  /// In en, this message translates to:
  /// **'Item name (optional)'**
  String get postReqItemNameOptional;

  /// No description provided for @postReqRoutePreview.
  ///
  /// In en, this message translates to:
  /// **'Route preview'**
  String get postReqRoutePreview;

  /// No description provided for @phone_callDriver.
  ///
  /// In en, this message translates to:
  /// **'Call driver'**
  String get phone_callDriver;

  /// No description provided for @phone_callSender.
  ///
  /// In en, this message translates to:
  /// **'Call sender'**
  String get phone_callSender;

  /// No description provided for @phone_shareWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Share on WhatsApp'**
  String get phone_shareWhatsApp;

  /// No description provided for @phone_couldNotCall.
  ///
  /// In en, this message translates to:
  /// **'Could not open phone app.'**
  String get phone_couldNotCall;

  /// No description provided for @phone_couldNotWhatsApp.
  ///
  /// In en, this message translates to:
  /// **'Could not open WhatsApp.'**
  String get phone_couldNotWhatsApp;

  /// No description provided for @phone_whatsappLoadMessage.
  ///
  /// In en, this message translates to:
  /// **'RaahSetu load {id}: {goods} ({weightKg} kg) from {pickup} to {destination}.'**
  String phone_whatsappLoadMessage(
    String id,
    String goods,
    int weightKg,
    String pickup,
    String destination,
  );

  /// No description provided for @phone_whatsappTripMessage.
  ///
  /// In en, this message translates to:
  /// **'RaahSetu trip {id}: {start} to {end} ({km} km).'**
  String phone_whatsappTripMessage(String id, String start, String end, int km);

  /// No description provided for @postReqCatFlowers.
  ///
  /// In en, this message translates to:
  /// **'Flowers'**
  String get postReqCatFlowers;

  /// No description provided for @postReqStep1Helper.
  ///
  /// In en, this message translates to:
  /// **'Pick what you are sending and how much it weighs.'**
  String get postReqStep1Helper;

  /// No description provided for @postReqStep2Helper.
  ///
  /// In en, this message translates to:
  /// **'Choose the pickup and drop towns.'**
  String get postReqStep2Helper;

  /// No description provided for @postReqStep3Helper.
  ///
  /// In en, this message translates to:
  /// **'Pick your pickup day. Add extra options if needed.'**
  String get postReqStep3Helper;

  /// No description provided for @postReqReviewHelper.
  ///
  /// In en, this message translates to:
  /// **'Check your price and trip details before sending.'**
  String get postReqReviewHelper;

  /// No description provided for @postReqUnitKg.
  ///
  /// In en, this message translates to:
  /// **'kg'**
  String get postReqUnitKg;

  /// No description provided for @postReqUnitTonne.
  ///
  /// In en, this message translates to:
  /// **'tonne'**
  String get postReqUnitTonne;

  /// No description provided for @postReqChipOneTonne.
  ///
  /// In en, this message translates to:
  /// **'1 tonne'**
  String get postReqChipOneTonne;

  /// No description provided for @postReqSelectBothTowns.
  ///
  /// In en, this message translates to:
  /// **'Pick both pickup and drop towns to continue.'**
  String get postReqSelectBothTowns;

  /// No description provided for @postReqSuccessTitle.
  ///
  /// In en, this message translates to:
  /// **'Request sent!'**
  String get postReqSuccessTitle;

  /// No description provided for @postReqSuccessSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Nearby drivers can now see your load and respond.'**
  String get postReqSuccessSubtitle;

  /// No description provided for @postReqTrackMyRequest.
  ///
  /// In en, this message translates to:
  /// **'Track my request'**
  String get postReqTrackMyRequest;

  /// No description provided for @postReqViewRequest.
  ///
  /// In en, this message translates to:
  /// **'View request'**
  String get postReqViewRequest;

  /// No description provided for @postReqTodaySubtitle.
  ///
  /// In en, this message translates to:
  /// **'Ready for pickup today'**
  String get postReqTodaySubtitle;

  /// No description provided for @postReqTomorrowSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Schedule for tomorrow'**
  String get postReqTomorrowSubtitle;

  /// No description provided for @postReqPickDateSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose another day'**
  String get postReqPickDateSubtitle;

  /// No description provided for @mapFrom.
  ///
  /// In en, this message translates to:
  /// **'From'**
  String get mapFrom;

  /// No description provided for @mapTo.
  ///
  /// In en, this message translates to:
  /// **'To'**
  String get mapTo;

  /// No description provided for @mapDistanceAndTime.
  ///
  /// In en, this message translates to:
  /// **'{km} km, about {time}'**
  String mapDistanceAndTime(int km, String time);

  /// No description provided for @mapApproxRoute.
  ///
  /// In en, this message translates to:
  /// **'Showing approximate route'**
  String get mapApproxRoute;

  /// No description provided for @mapRecenter.
  ///
  /// In en, this message translates to:
  /// **'Recenter map'**
  String get mapRecenter;

  /// No description provided for @mapOsmAttribution.
  ///
  /// In en, this message translates to:
  /// **'© OpenStreetMap'**
  String get mapOsmAttribution;

  /// No description provided for @mapTapTownHint.
  ///
  /// In en, this message translates to:
  /// **'Tap a town on the map or below to set pickup and drop.'**
  String get mapTapTownHint;

  /// No description provided for @errorNotFound.
  ///
  /// In en, this message translates to:
  /// **'We could not find that trip. Please refresh and try again.'**
  String get errorNotFound;

  /// No description provided for @errorConflict.
  ///
  /// In en, this message translates to:
  /// **'This trip cannot be updated right now. Check its status and try again.'**
  String get errorConflict;

  /// No description provided for @errorInvalidInput.
  ///
  /// In en, this message translates to:
  /// **'Please check the numbers entered and try again.'**
  String get errorInvalidInput;

  /// No description provided for @tripFallbackLabel.
  ///
  /// In en, this message translates to:
  /// **'Trip'**
  String get tripFallbackLabel;

  /// No description provided for @tripDetail_tripIdLabel.
  ///
  /// In en, this message translates to:
  /// **'Trip ID'**
  String get tripDetail_tripIdLabel;

  /// No description provided for @dev_delayWhatsappMessage.
  ///
  /// In en, this message translates to:
  /// **'RaahSetu update for {route}: delayed due to {reason}.'**
  String dev_delayWhatsappMessage(String route, String reason);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'hi', 'kn'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'hi':
      return AppLocalizationsHi();
    case 'kn':
      return AppLocalizationsKn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
