// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Hindi (`hi`).
class AppLocalizationsHi extends AppLocalizations {
  AppLocalizationsHi([String locale = 'hi']) : super(locale);

  @override
  String get authMobile => 'मोबाइल नंबर';

  @override
  String get authGetOtp => 'ओटीपी पाएं';

  @override
  String get authEnterOtp => 'ओटीपी डालें';

  @override
  String get authOtpMismatch => 'ऊपर दिखाए गए छह अंक डालें।';

  @override
  String get authInvalidMobile =>
      '6, 7, 8 या 9 से शुरू होने वाला 10 अंकों का भारतीय मोबाइल नंबर डालें।';

  @override
  String get speechUnavailable =>
      'वॉइस पहचान उपलब्ध नहीं है। इंटरनेट या भाषा पैक जाँचें, भाषा बदलें या नीचे लिखें।';

  @override
  String get handoffStart => 'यात्रा शुरू करें';

  @override
  String get handoffFinish => 'यात्रा पूरी करें';

  @override
  String get pickupCode => 'पिकअप ओटीपी';

  @override
  String get deliveryCode => 'अंतिम डिलीवरी ओटीपी';

  @override
  String get demoCode => 'सिर्फ़ डेमो · SMS नहीं भेजा गया';

  @override
  String get codeInvalid => 'गलत ओटीपी। सही चार अंक डालें।';

  @override
  String get tripAllLoads => 'इस यात्रा के सभी शिपमेंट अपडेट होंगे।';

  @override
  String get driverShare => 'ड्राइवर का विवरण साझा करें';

  @override
  String get driverNameLabel => 'ड्राइवर';

  @override
  String get driverContact => 'ड्राइवर का फ़ोन';

  @override
  String get driverVehicle => 'वाहन';

  @override
  String get senderNumber => 'भेजने वाले का फ़ोन (वैकल्पिक)';

  @override
  String get senderHint =>
      'संपर्क चुनने के लिए खाली छोड़ें। भेजने से पहले नंबर जाँचें।';

  @override
  String get shareSmsError => 'मैसेज ऐप नहीं खुला। विवरण कॉपी करें।';

  @override
  String get copyDetails => 'विवरण कॉपी करें';

  @override
  String get micUnavailable =>
      'आवाज़ नहीं मिली। दूसरे ऐप या स्क्रीन शेयरिंग का माइक बंद करके फिर कोशिश करें या नीचे लिखें।';

  @override
  String get micPermission =>
      'माइक की अनुमति और वॉइस पहचान जाँचें, फिर कोशिश करें या लिखें।';

  @override
  String get appName => 'RaahSetu';

  @override
  String get loading => 'लोड हो रहा है…';

  @override
  String get retry => 'फिर कोशिश करें';

  @override
  String get cancel => 'रद्द करें';

  @override
  String get confirm => 'पक्का करें';

  @override
  String get close => 'बंद करें';

  @override
  String get back => 'पीछे';

  @override
  String get next => 'आगे बढ़ें';

  @override
  String get edit => 'बदलें';

  @override
  String get save => 'सेव करें';

  @override
  String get done => 'हो गया';

  @override
  String get yes => 'हाँ';

  @override
  String get no => 'नहीं';

  @override
  String get search => 'खोजें';

  @override
  String get clearSearch => 'खोज हटाएं';

  @override
  String get viewDetails => 'विवरण देखें';

  @override
  String get somethingWentWrong => 'कुछ गड़बड़ हो गई';

  @override
  String get errorNoInternet =>
      'इंटरनेट नहीं है। कनेक्शन देखकर फिर कोशिश करें।';

  @override
  String get errorServerBusy => 'सर्वर व्यस्त है। थोड़ी देर बाद कोशिश करें।';

  @override
  String get errorSessionExpired =>
      'आपका सत्र खत्म हो गया। कृपया फिर साइन इन करें।';

  @override
  String get errorNotAllowed =>
      'आपको यह करने की अनुमति नहीं है। सही खाते से साइन इन करें।';

  @override
  String get errorGeneric => 'कुछ गड़बड़ हो गई। फिर कोशिश करें।';

  @override
  String get languageTitle => 'अपनी भाषा चुनें';

  @override
  String get languageSubtitle => 'इसे बाद में प्रोफ़ाइल में बदल सकते हैं।';

  @override
  String get languageKannada => 'ಕನ್ನಡ';

  @override
  String get languageHindi => 'हिन्दी';

  @override
  String get languageEnglish => 'English';

  @override
  String get languageKannadaLabel => 'कन्नड़';

  @override
  String get languageHindiLabel => 'हिंदी';

  @override
  String get languageEnglishLabel => 'अंग्रेज़ी';

  @override
  String get profileLanguage => 'भाषा';

  @override
  String get changeLanguage => 'भाषा बदलें';

  @override
  String get navHome => 'होम';

  @override
  String get navRequests => 'अनुरोध';

  @override
  String get navExplore => 'लोड';

  @override
  String get navAlerts => 'सूचनाएं';

  @override
  String get navProfile => 'प्रोफ़ाइल';

  @override
  String get navDashboard => 'होम';

  @override
  String get navFindLoads => 'लोड खोजें';

  @override
  String get navMyTrips => 'यात्राएं';

  @override
  String get navEarnings => 'कमाई';

  @override
  String get statusWaiting => 'ड्राइवर का इंतज़ार';

  @override
  String get statusPooling => 'ट्रक साझा';

  @override
  String get statusMatched => 'ड्राइवर तय';

  @override
  String get statusInTransit => 'रास्ते में';

  @override
  String get statusDelivered => 'पहुँच गया';

  @override
  String get statusCancelled => 'रद्द';

  @override
  String get urgencyStandard => 'सामान्य';

  @override
  String get urgencyPriority => 'ज़रूरी';

  @override
  String get urgencyCritical => 'बहुत ज़रूरी';

  @override
  String get urgencyQuestion => 'यह सामान कितना ज़रूरी है?';

  @override
  String get categoryVegetables => 'सब्ज़ियाँ';

  @override
  String get categoryFruits => 'फल';

  @override
  String get categoryGrain => 'अनाज';

  @override
  String get categoryDairy => 'दूध और डेयरी';

  @override
  String get categoryFarm => 'खेती का सामान';

  @override
  String get categoryBuilding => 'निर्माण सामान';

  @override
  String get categoryPackaged => 'पैक किया सामान';

  @override
  String get categoryOther => 'अन्य';

  @override
  String get unitKilograms => 'किलोग्राम';

  @override
  String get unitQuintals => 'क्विंटल';

  @override
  String get unitTonnes => 'टन';

  @override
  String get unitPackages => 'पैकेज';

  @override
  String get unitCubicMetres => 'घन मीटर';

  @override
  String get unitKgShort => 'किग्रा';

  @override
  String get unitQuintalShort => 'क्विं';

  @override
  String get unitTonneShort => 'टन';

  @override
  String get unitPackageShort => 'पैक';

  @override
  String get unitCubicShort => 'घ.मी';

  @override
  String get vehicleAny => 'कोई भी वाहन';

  @override
  String get vehicleMiniTruck => 'मिनी ट्रक';

  @override
  String get vehiclePickup => 'पिकअप';

  @override
  String get vehicleTempo => 'टेंपो';

  @override
  String get vehicleFiveTonne => '5 टन ट्रक';

  @override
  String get vehicleContainer => 'बंद कंटेनर';

  @override
  String get vehicleTractor => 'ट्रैक्टर + ट्रेलर';

  @override
  String get welcomeTitle => 'कुछ भी भेजें।\nकहीं भी। समझदारी से।';

  @override
  String get welcomeSubtitle =>
      'व्यापार, किसानों और स्वतंत्र ट्रांसपोर्टरों को जोड़ने वाला स्मार्ट फ्रेट प्लेटफ़ॉर्म — हर वापसी यात्रा की खाली जगह भरता है।';

  @override
  String get welcomeAccountRequired => 'खाता ज़रूरी';

  @override
  String get welcomeRolePrompt => 'आप RaahSetu कैसे इस्तेमाल करेंगे?';

  @override
  String get welcomeRoleHelp =>
      'अंदर जाने के लिए भूमिका चुनें। प्रोफ़ाइल से कभी भी बदल सकते हैं।';

  @override
  String get welcomeRequesterTitle => 'मुझे सामान भेजना है';

  @override
  String get welcomeRequesterSubtitle =>
      'व्यापार, किसान, व्यापारी और गोदाम लोड पोस्ट करके पारदर्शी कीमत तुलना कर सकते हैं।';

  @override
  String get welcomeRequesterTag1 => 'लोड पोस्ट करें';

  @override
  String get welcomeRequesterTag2 => 'यात्रा ट्रैक करें';

  @override
  String get welcomeRequesterTag3 => 'ट्रक साझा करें और पैसे बचाएं';

  @override
  String get welcomePorterTitle => 'मैं माल वाहन चलाता हूँ';

  @override
  String get welcomePorterSubtitle =>
      'ट्रांसपोर्टर और फ्लीट मालिक अपनी यात्रा भरते हैं, साझा माल ढोते हैं और हर किलोमीटर पर ज़्यादा कमाते हैं।';

  @override
  String get welcomePorterTag1 => 'लोड खोजें';

  @override
  String get welcomePorterTag2 => 'रास्ता बेहतर करें';

  @override
  String get welcomePorterTag3 => 'वापसी माल';

  @override
  String get welcomeContinueRequester => 'अनुरोधकर्ता के रूप में आगे बढ़ें';

  @override
  String get welcomeContinuePorter => 'ट्रांसपोर्टर के रूप में आगे बढ़ें';

  @override
  String get welcomeSignIn => 'आगे बढ़ने के लिए साइन इन करें';

  @override
  String get welcomePrivacy => 'साइन-अप ज़रूरी नहीं • सारा डेटा उदाहरण के लिए';

  @override
  String get welcomeEmptyKm => '38 किमी बचत';

  @override
  String get welcomeSharedRoute => 'साझा रास्ते का उदाहरण';

  @override
  String get signIn => 'साइन इन';

  @override
  String get signInSubtitle => 'अपना ईमेल और पासवर्ड डालें।';

  @override
  String get email => 'ईमेल';

  @override
  String get password => 'पासवर्ड';

  @override
  String get signInButton => 'साइन इन';

  @override
  String get createAccount => 'खाता बनाएं';

  @override
  String get createAccountSubtitle => 'ईमेल और पासवर्ड से साइन अप करें।';

  @override
  String get passwordMin => 'पासवर्ड (कम से कम 6 अक्षर)';

  @override
  String get signUp => 'साइन अप';

  @override
  String get alreadyHaveAccount => 'पहले से खाता है? साइन इन करें';

  @override
  String get authInvalidEmail => 'मान्य ईमेल पता डालें।';

  @override
  String get authPasswordRequired => 'अपना पासवर्ड डालें।';

  @override
  String get authPasswordTooShort => 'पासवर्ड में कम से कम 6 अक्षर रखें।';

  @override
  String get authConnectionError =>
      'साइन इन सेवा से कनेक्ट नहीं हो सका। इंटरनेट कनेक्शन जाँचें और फिर कोशिश करें।';

  @override
  String get authInvalidCredentials => 'ईमेल या पासवर्ड गलत है।';

  @override
  String get authConfirmEmail =>
      'अपने इनबॉक्स में ईमेल की पुष्टि करें, फिर साइन इन करें।';

  @override
  String get authRateLimit =>
      'बहुत ज़्यादा कोशिशें हुईं। कुछ देर बाद फिर कोशिश करें।';

  @override
  String get authUnavailable =>
      'साइन इन सेवा अभी उपलब्ध नहीं है। कुछ देर बाद फिर कोशिश करें।';

  @override
  String get accountCreated =>
      'खाता बन गया। ईमेल पुष्टि चालू हो तो पुष्टि करें, फिर साइन इन करें।';

  @override
  String get completeProfile => 'अपनी प्रोफ़ाइल पूरी करें';

  @override
  String get completeProfileSubtitle => 'अपनी भूमिका चुनें और अपना नाम बताएं।';

  @override
  String get iAmA => 'मैं हूँ';

  @override
  String get shipperRequester => 'भेजने वाला (अनुरोधकर्ता)';

  @override
  String get transporterDriver => 'ट्रांसपोर्टर (ड्राइवर)';

  @override
  String get fullNameRequired => 'कृपया अपना नाम लिखें।';

  @override
  String get fullName => 'पूरा नाम *';

  @override
  String get phoneOptional => 'फोन नंबर (वैकल्पिक)';

  @override
  String get configNotReady => 'RaahSetu तैयार नहीं है';

  @override
  String get configHelp =>
      'ऐप की सेटिंग जाँचने के लिए अपनी तकनीकी टीम से कहें, फिर ऐप दोबारा इंस्टॉल करें।';

  @override
  String get selectLocationTitle => 'जगह चुनें';

  @override
  String get illustrativeLocations => 'बेंगलुरु ग्रामीण इलाके की उदाहरण जगहें।';

  @override
  String get searchMandiTown => 'मंडी, शहर या गोदाम खोजें';

  @override
  String noLocationMatches(String query) {
    return '“$query” से कोई जगह नहीं मिली.';
  }

  @override
  String get chooseLocationHint => 'जगह चुनें';

  @override
  String get selectDate => 'तारीख चुनें';

  @override
  String stepOf(int current, int total) {
    return 'चरण $current / $total';
  }

  @override
  String get pickupLocation => 'कहाँ से?';

  @override
  String get deliveryLocation => 'कहाँ तक?';

  @override
  String get selectPickupLocation => 'सामान उठाने की जगह चुनें';

  @override
  String get selectDeliveryLocation => 'सामान पहुँचाने की जगह चुनें';

  @override
  String get standard => 'सामान्य';

  @override
  String get shared => 'साझा';

  @override
  String get perishable => 'जल्दी खराब होता है';

  @override
  String get loadingMessage => 'लोड हो रहा है…';

  @override
  String get noInternetTitle => 'इंटरनेट नहीं';

  @override
  String get serverBusyTitle => 'सर्वर व्यस्त';

  @override
  String get sessionExpiredTitle => 'सत्र खत्म';

  @override
  String get notAllowedTitle => 'अनुमति नहीं';

  @override
  String get genericErrorTitle => 'कुछ गड़बड़ हो गई';

  @override
  String get locationTumakuru => 'तुमकुरु';

  @override
  String get locationHoskote => 'होसकोटे';

  @override
  String get locationBengaluru => 'बेंगलुरु';

  @override
  String get locationDevanahalli => 'देवनहल्ली';

  @override
  String get locationDoddaballapur => 'दोड्डबल्लापुर';

  @override
  String get locationNelamangala => 'नेलमंगला';

  @override
  String get locationChikkaballapur => 'चिक्कबल्लापुर';

  @override
  String get locationRamanagara => 'रामनगर';

  @override
  String get locationJigani => 'जिगनी';

  @override
  String get locationWhitefield => 'व्हाइटफील्ड';

  @override
  String get locationPeenya => 'पीन्या';

  @override
  String get locationBidadi => 'बिददी';

  @override
  String get locationMagadi => 'मागडी';

  @override
  String get introSendLoad => 'सामान भेजें';

  @override
  String get introDriverAccepts => 'ड्राइवर मान लेता है';

  @override
  String get introTrack => 'ट्रक ट्रैक करें';

  @override
  String get introSkip => 'छोड़ें';

  @override
  String get introNext => 'आगे';

  @override
  String get introStart => 'शुरू करें';

  @override
  String get splashTagline => 'हर लोड जोड़ें।\nहर यात्रा पूरी करें।';

  @override
  String get welcomeEmptyKmAvoided => '38 खाली किमी बचाए';

  @override
  String get authErrorGeneric =>
      'साइन इन नहीं हो सका। जानकारी देखकर फिर कोशिश करें।';

  @override
  String get authErrorSignUp =>
      'खाता नहीं बन सका। जानकारी देखकर फिर कोशिश करें।';

  @override
  String get routeNotFoundTitle => 'यह रास्ता कहीं नहीं जाता';

  @override
  String routeNotFoundMessage(String path) {
    return 'ऐप को “$path” नहीं मिला।';
  }

  @override
  String get goHome => 'ऐप होम पर जाएं';

  @override
  String get signOut => 'साइन आउट';

  @override
  String get notProvided => 'नहीं दिया';

  @override
  String get notSet => 'तय नहीं';

  @override
  String get personalInformation => 'व्यक्तिगत जानकारी';

  @override
  String get trips => 'यात्राएं';

  @override
  String get totalTrips => 'कुल यात्राएं';

  @override
  String get active => 'सक्रिय';

  @override
  String get account => 'खाता';

  @override
  String get security => 'सुरक्षा';

  @override
  String get termsConditions => 'नियम और शर्तें';

  @override
  String get securityComingSoon => 'सुरक्षा सेटिंग जल्द आएगी।';

  @override
  String get termsComingSoon => 'नियम और शर्तें जल्द आएंगी।';

  @override
  String get appTagline => 'रास्ता खोजता माल ढुलाई';

  @override
  String get configNotConfigured => 'RaahSetu कॉन्फ़िगर नहीं है';

  @override
  String get configSteps =>
      'env.example.json को env.json में कॉपी करें, SUPABASE_URL और SUPABASE_ANON_KEY भरें, फिर --dart-define-from-file=env.json से दोबारा बिल्ड करें। सिर्फ़ anon या publishable कुंजी इस्तेमाल करें; service_role कुंजी कभी नहीं।';

  @override
  String get porterHome_dashboardRefreshed => 'डैशबोर्ड रीफ़्रेश हो गया।';

  @override
  String porterHome_refreshFailed(String error) {
    return 'रीफ़्रेश विफल: $error';
  }

  @override
  String get porterHome_liveDataUnavailable => 'लाइव डेटा उपलब्ध नहीं';

  @override
  String get porterHome_helloPorter => 'नमस्ते, पोर्टर';

  @override
  String get porterHome_rolePorter => 'पोर्टर';

  @override
  String get porterHome_readyForTrips => 'यात्राओं के लिए तैयार';

  @override
  String get porterHome_notifications => 'सूचनाएं';

  @override
  String get porterHome_earningsToday => 'आज की कमाई';

  @override
  String get porterHome_completedTrips => 'पूरी हुई यात्राएं';

  @override
  String get porterHome_utilisation => 'उपयोग';

  @override
  String get porterHome_upcomingTrips => 'आने वाली यात्राएं';

  @override
  String get porterHome_upcomingTripsSubtitle =>
      'नियुक्त और प्रगति पर की यात्राएं।';

  @override
  String get porterHome_viewAll => 'सभी देखें';

  @override
  String get porterHome_noUpcomingTrips => 'कोई आने वाली यात्रा नहीं';

  @override
  String get porterHome_noUpcomingTripsMessage =>
      'नियुक्तियां स्वीकारने के बाद यात्राएं यहाँ दिखेंगी।';

  @override
  String get porterHome_availableLoads => 'उपलब्ध लोड';

  @override
  String get porterHome_availableLoadsSubtitle =>
      'पोर्टर खोज रहे अनुरोधकर्ताओं द्वारा पोस्ट किए गए शिपमेंट।';

  @override
  String get porterHome_noAvailableLoads => 'कोई उपलब्ध लोड नहीं';

  @override
  String get porterHome_noAvailableLoadsMessage =>
      'आपके मार्ग से मेल खाने वाले लोड यहाँ दिखेंगे।';

  @override
  String get porterHome_liveDataTitle => 'लाइव डेटा';

  @override
  String get porterHome_liveDataMessage =>
      'लोड और यात्रा डेटा बैकएंड API से लोड होता है। मान लाइव हैं।';

  @override
  String get porterHome_acceptShipment => 'शिपमेंट स्वीकार करें';

  @override
  String porterHome_acceptShipmentMessage(
    String goodsType,
    String pickup,
    String destination,
  ) {
    return 'यह शिपमेंट स्वीकार करें: $pickup से $destination तक $goodsType?';
  }

  @override
  String get porterHome_accept => 'स्वीकार करें';

  @override
  String get porterHome_shipmentAccepted => 'शिपमेंट स्वीकार हो गया।';

  @override
  String porterHome_acceptShipmentFailed(Object error) {
    return 'शिपमेंट स्वीकार नहीं हो सका: $error';
  }

  @override
  String porterHome_completedCount(int count) {
    return '$count पूरी';
  }

  @override
  String get porterHome_yourJourneyToday => 'आज की आपकी यात्रा';

  @override
  String get porterHome_earnByMovingLoads => 'अपने रास्ते पर लोड ढोकर कमाएं।';

  @override
  String get porterHome_startNewTrip => 'नई यात्रा शुरू करें';

  @override
  String get porterHome_viewAllTrips => 'सभी यात्राएं देखें';

  @override
  String porterHome_tripStatus(String status) {
    return 'स्थिति: $status';
  }

  @override
  String porterHome_loadSummary(String goodsType, int quantity) {
    return 'लोड: $goodsType ($quantity किग्रा)';
  }

  @override
  String get porterHome_details => 'विवरण';

  @override
  String get porterHome_returnLoads => 'वापसी लोड';

  @override
  String get porterHome_earnings => 'कमाई';

  @override
  String get porterHome_returnMatchingNotConnected =>
      'वापसी लोड मिलान लाइव शिपमेंट डेटा से जुड़ा नहीं है।';

  @override
  String get porterHome_scanningReverseCorridor =>
      'रिवर्स कॉरिडोर स्कैन हो रहा है…';

  @override
  String get porterHome_findReturnCargo => 'वापसी माल खोजें';

  @override
  String get porterHome_noReturnLoadsFound => 'वापसी का कोई माल नहीं मिला।';

  @override
  String porterHome_returnMatchingUnavailable(Object error) {
    return 'वापसी लोड मिलान उपलब्ध नहीं: $error';
  }

  @override
  String porterHome_returnLoadAttached(String cargoName, String earnings) {
    return '$cargoName जुड़ गया • +$earnings उदाहरण के लिए।';
  }

  @override
  String get porterHome_capacityCheck => 'क्षमता जाँच';

  @override
  String porterHome_capacityCheckMessage(
    String cargoName,
    String weight,
    String volume,
    String compatibility,
  ) {
    return '$cargoName के लिए $weight और $volume चाहिए। $compatibility। छोटा वापसी लोड जोड़ें या जर्नी सेटअप में वाहन बदलें।';
  }

  @override
  String get porterHome_understood => 'समझ गया';

  @override
  String get porterHome_fillTheHomeLeg => 'घर वापसी चरण भरें';

  @override
  String porterHome_reverseCorridorScan(String from, String to) {
    return '$from → $to • रिवर्स कॉरिडोर स्कैन';
  }

  @override
  String get porterHome_autopilot => 'ऑटोपायलट';

  @override
  String get porterHome_noActiveTrip => 'कोई सक्रिय यात्रा नहीं';

  @override
  String get porterHome_noActiveTripMessage =>
      'आप अभी वापसी माल आरक्षित कर सकते हैं। यात्रा बनने तक अनुमानित कमाई केवल वापसी लोड से होगी।';

  @override
  String get porterHome_planAJourney => 'यात्रा योजना बनाएं';

  @override
  String get porterHome_markerDrop => 'ड्रॉप';

  @override
  String get porterHome_markerHome => 'घर';

  @override
  String get porterHome_projectedTourEarnings => 'अनुमानित टूर कमाई';

  @override
  String porterHome_attachedCount(int count) {
    return '$count जुड़े';
  }

  @override
  String porterHome_earningsBreakdown(
    String tripEarnings,
    String returnEarnings,
  ) {
    return '$tripEarnings यात्रा + $returnEarnings वापसी माल • उदाहरण के लिए';
  }

  @override
  String get porterHome_attachedReturnCargo => 'जुड़ा वापसी माल';

  @override
  String porterHome_cargoRoute(String cargoName, String route) {
    return '$cargoName • $route';
  }

  @override
  String get porterHome_returnOpportunities => 'वापसी अवसर';

  @override
  String porterHome_returnOpportunitiesSubtitle(int openCount) {
    return '$openCount खुले • आपके वाहन के अनुसार क्षमता जाँची गई';
  }

  @override
  String get porterHome_homeLegFull => 'घर वापसी चरण भरा है';

  @override
  String get porterHome_homeLegFullMessage =>
      'इस में हर वापसी अवसर जुड़ा हुआ है। कमाई देखें या कॉरिडोर देखने के लिए रूट नियंत्रण खोलें।';

  @override
  String get porterHome_reviewRouteControl => 'रूट नियंत्रण देखें';

  @override
  String get porterHome_viewEarnings => 'कमाई देखें';

  @override
  String get porterHome_returnMatchesMock =>
      'वापसी लोड मिलान नकली सुझाव हैं। माल जोड़ने से साझा यात्रा कमाई का अनुमान अपडेट होता है, लेकिन असली बुकिंग नहीं बनती।';

  @override
  String porterHome_extraDistanceTime(int extraKm, int extraMin) {
    return '+$extraKm किमी • +$extraMin मिनट';
  }

  @override
  String get porterHome_attachedToThisTour => 'इस टूर से जुड़ा है';

  @override
  String get porterHome_attachReturnLoad => 'वापसी लोड जोड़ें';

  @override
  String get porterHome_whyItDoesNotFit => 'यह क्यों फिट नहीं होता';

  @override
  String get porterHome_deviationAlert => 'मार्ग विचलन अलर्ट';

  @override
  String get porterHome_tripNotFound => 'यात्रा नहीं मिली';

  @override
  String get porterHome_tripNotFoundMessage =>
      'मार्ग विचलन अलर्ट के लिए सक्रिय यात्रा चाहिए। चुनने के लिए मेरी यात्राएं पर वापस जाएं।';

  @override
  String get porterHome_driverDeviationAlert =>
      'आप योजना वाले मार्ग से हट गए हैं';

  @override
  String get porterHome_tripDetails => 'यात्रा विवरण';

  @override
  String get porterHome_driverOffRoute => 'आप योजना वाले मार्ग से हट गए हैं';

  @override
  String get porterHome_deviationDetectedMessage =>
      'मार्ग बदलाव का पता चला। अतिरिक्त दूरी और समय अनुमानित हैं।';

  @override
  String get porterHome_assignedDriver => 'आपकी यात्रा';

  @override
  String porterHome_tripStatusLine(String route, String status) {
    return '$route • $status';
  }

  @override
  String get porterHome_reportedReason => 'बताया गया कारण';

  @override
  String get porterHome_reportedReasonSubtitle =>
      'यात्रा मार्ग समीक्षा में उपयोग होता है';

  @override
  String get porterHome_reasonTraffic => 'ट्रैफ़िक';

  @override
  String get porterHome_reasonRoadClosure => 'सड़क बंद';

  @override
  String get porterHome_reasonDriverError => 'गलत मोड़';

  @override
  String get porterHome_reasonUnknown => 'अन्य';

  @override
  String get porterHome_deviationBannerMessage =>
      'आप योजना वाले मार्ग पर वापस जा सकते हैं या नया मार्ग ले सकते हैं। नया मार्ग लेने से आपकी यात्रा की दूरी और समय अनुमान अपडेट हो जाता है।';

  @override
  String get porterHome_instructDriverToReturn => 'मार्ग पर वापस जाएं';

  @override
  String get porterHome_recordingDetour => 'नया मार्ग सेव हो रहा है...';

  @override
  String get porterHome_acceptDetour => 'नया मार्ग लें';

  @override
  String get porterHome_alertSentToDriver =>
      'भेजने वाले के साथ शेयर करने के लिए अपडेट तैयार है।';

  @override
  String get porterHome_sendAlertToDriver =>
      'देरी के बारे में भेजने वाले को बताएं';

  @override
  String get porterHome_deviationHandled => 'यात्रा अपडेट की गई';

  @override
  String get porterHome_deviationHandledMessage =>
      'आपकी यात्रा की दूरी और समय अनुमान अपडेट हो गए हैं। नई योजना देखने के लिए रूट व्यू खोलें।';

  @override
  String get porterHome_openRouteControl => 'रूट व्यू खोलें';

  @override
  String get porterHome_backToTrip => 'यात्रा पर वापस जाएं';

  @override
  String get porterHome_noLiveTracking => 'लाइव जीपीएस ट्रैकिंग जुड़ी नहीं है।';

  @override
  String porterHome_updateRouteFailed(String error) {
    return 'रूट अपडेट नहीं हो सका: $error';
  }

  @override
  String porterHome_detourAccepted(String route) {
    return 'नया मार्ग सेव हो गया है $route के लिए।';
  }

  @override
  String get porterHome_navigationNotConnected =>
      'लाइव जीपीएस नेविगेशन अभी जुड़ा नहीं है। सड़क के संकेतों या मैप का पालन करें।';

  @override
  String get porterHome_shipmentHidden => 'इस सत्र के लिए शिपमेंट छिपाया गया।';

  @override
  String get porterHome_undo => 'पूर्ववत करें';

  @override
  String get porterHome_loadBoardRefreshed => 'लोड बोर्ड रीफ़्रेश हो गया।';

  @override
  String get porterHome_loadBoard => 'लोड बोर्ड';

  @override
  String get porterHome_findLoads => 'लोड खोजें';

  @override
  String porterHome_availableLoadsCount(int count, int total) {
    return '$total उपलब्ध लोड में से $count';
  }

  @override
  String get porterHome_youArePaused => 'आप रुके हुए हैं';

  @override
  String get porterHome_youArePausedMessage =>
      'मौजूदा यात्राएं जारी रहेंगी, लेकिन नए अनुरोध सुझाए नहीं जाएंगे। अपनी प्रोफ़ाइल या डैशबोर्ड से उपलब्धता फिर चालू करें।';

  @override
  String get porterHome_searchCargoOrLocation => 'सामान या स्थान खोजें';

  @override
  String get porterHome_feedEmpty => 'आपका फ़ीड खाली है';

  @override
  String get porterHome_noLoadsMatchFilters =>
      'इन फ़िल्टर से कोई लोड नहीं मिलता';

  @override
  String get porterHome_feedEmptyMessage =>
      'इस समय कोई उपलब्ध लोड नहीं। बाद में देखें।';

  @override
  String get porterHome_clearSearchToWiden => 'परिणाम बढ़ाने के लिए खोज हटाएं।';

  @override
  String get porterHome_refreshLoadBoard => 'लोड बोर्ड रीफ़्रेश करें';

  @override
  String get porterHome_clearFilters => 'फ़िल्टर हटाएं';

  @override
  String porterHome_quantityKg(int quantity) {
    return '$quantity किग्रा';
  }

  @override
  String get porterHome_notForMe => 'मेरे लिए नहीं';

  @override
  String get porterHome_routeOptimizationNotConnected =>
      'रूट ऑप्टिमाइज़ेशन लाइव रूटिंग सेवा से जुड़ा नहीं है।';

  @override
  String get porterHome_tripsRefreshed => 'यात्राएं रीफ़्रेश हो गईं।';

  @override
  String get porterHome_porterWorkspace => 'पोर्टर कार्यक्षेत्र';

  @override
  String get porterHome_myTrips => 'मेरी यात्राएं';

  @override
  String porterHome_tripsSummary(int active, int completed, int total) {
    return '$active सक्रिय • $completed पूरी • $total कुल';
  }

  @override
  String get porterHome_filterAll => 'सभी';

  @override
  String get porterHome_filterActive => 'सक्रिय';

  @override
  String get porterHome_filterCompleted => 'पूरी';

  @override
  String get porterHome_filterCancelled => 'रद्द';

  @override
  String get porterHome_noTripsYet => 'अभी कोई यात्रा नहीं';

  @override
  String get porterHome_nothingInFilter => 'इस फ़िल्टर में कुछ नहीं';

  @override
  String get porterHome_acceptLoadToCreateTrip =>
      'अपनी पहली यात्रा बनाने के लिए लोड स्वीकार करें।';

  @override
  String get porterHome_chooseAnotherFilter =>
      'यात्राएं देखने के लिए दूसरा फ़िल्टर चुनें।';

  @override
  String get porterHome_showAll => 'सभी दिखाएं';

  @override
  String get porterHome_corridorTip =>
      'एक ही बार में पूरा कॉरिडोर बनाएं: ऑप्टिमाइज़र आपके समय और डिटेर बजट के भीतर तीन लोड तक जोड़ सकता है।';

  @override
  String get porterHome_optimise => 'ऑप्टिमाइज़ करें';

  @override
  String get porterHome_statusProposed => 'प्रस्तावित';

  @override
  String get porterHome_statusAccepted => 'स्वीकार किया गया';

  @override
  String get porterHome_statusInProgress => 'प्रगति पर';

  @override
  String get porterHome_statusCompleted => 'पूरा हुआ';

  @override
  String get porterHome_statusCancelled => 'रद्द किया गया';

  @override
  String porterHome_distanceKm(String distance) {
    return '$distance किमी';
  }

  @override
  String porterHome_weightKg(int weight) {
    return '$weight किग्रा';
  }

  @override
  String get porterHome_routePlanning => 'मार्ग योजना';

  @override
  String get porterHome_routeOptimizationNotConnectedYet =>
      'स्वचालित रूट ऑप्टिमाइज़ेशन अभी लाइव रूटिंग सेवा से जुड़ा नहीं है।';

  @override
  String get porterHome_browseLiveShipments => 'लाइव शिपमेंट देखें';

  @override
  String get porterTrips_periodThisWeek => 'इस सप्ताह';

  @override
  String get porterTrips_periodThisMonth => 'इस महीने';

  @override
  String get porterTrips_demoStatementMessage =>
      'स्टेटमेंट तैयार है। इस ऑफ़लाइन बिल्ड में कोई फ़ाइल नहीं लिखी जाती।';

  @override
  String get porterTrips_payoutSettings => 'भुगतान सेटिंग्स';

  @override
  String get porterTrips_payoutSettingsDemoNote =>
      'भुगतान केवल उदाहरण के लिए हैं। कोई पैसा नहीं भेजा जाता और कोई बैंक या UPI विवरण संग्रहीत नहीं होता।';

  @override
  String get porterTrips_bankAccountDemo => 'बैंक खाता •••• 4821';

  @override
  String get porterTrips_weeklySettlementIllustrative =>
      'साप्ताहिक सेटलमेंट • उदाहरणात्मक';

  @override
  String get porterTrips_upiDemo => 'UPI • mohan@raahsetu';

  @override
  String get porterTrips_instantPayoutFuture =>
      'भविष्य के संस्करण में तत्काल भुगतान';

  @override
  String get porterTrips_payoutSettingsReadOnly =>
      'इस में भुगतान सेटिंग्स केवल पढ़ने के लिए हैं।';

  @override
  String get porterTrips_porterWorkspace => 'पोर्टर कार्यक्षेत्र';

  @override
  String get porterTrips_earningsTitle => 'कमाई';

  @override
  String get porterTrips_earningsSubtitle =>
      'उदाहरणात्मक भुगतान, रूट बचत और रिटर्न-लोड आय।';

  @override
  String get porterTrips_thisWeekEarnings => 'इस सप्ताह की कमाई';

  @override
  String get porterTrips_thisMonthEarnings => 'इस महीने की कमाई';

  @override
  String porterTrips_tripsCount(int count) {
    return '$count यात्राएँ';
  }

  @override
  String porterTrips_grossPayoutSummary(String average) {
    return 'उदाहरणात्मक सकल भुगतान • प्रति यात्रा औसत $average';
  }

  @override
  String porterTrips_vsPreviousPeriod(String period) {
    return 'पिछले $period की तुलना में +12.4%';
  }

  @override
  String get porterTrips_demoCurrency => 'मुद्रा ₹';

  @override
  String get porterTrips_today => 'आज';

  @override
  String get porterTrips_illustrativePayout => 'उदाहरणात्मक भुगतान';

  @override
  String get porterTrips_totalTrips => 'कुल यात्राएँ';

  @override
  String get porterTrips_avgPerTrip => 'औसत / यात्रा';

  @override
  String get porterTrips_returnLoads => 'रिटर्न लोड';

  @override
  String get porterTrips_bonus => 'बोनस';

  @override
  String get porterTrips_dailyPayouts => 'दैनिक भुगतान';

  @override
  String get porterTrips_weeklyPayouts => 'साप्ताहिक भुगतान';

  @override
  String get porterTrips_tapBarHint =>
      'अवधि की तुलना करने के लिए बार लेबल टैप करें';

  @override
  String get porterTrips_earningsTrend => 'कमाई का रुझान';

  @override
  String get porterTrips_whereItComesFrom => 'यह कहाँ से आता है';

  @override
  String get porterTrips_demoSplitSubtitle =>
      'पारदर्शी विभाजन, वास्तविक सेटलमेंट नहीं';

  @override
  String get porterTrips_totalLabel => 'कुल';

  @override
  String get porterTrips_efficiencyTitle => 'दक्षता और रिटर्न-लोड प्रभाव';

  @override
  String get porterTrips_efficiencySubtitle =>
      'उपयोग और खाली-किलोमीटर बचत, सभी उदाहरणात्मक';

  @override
  String get porterTrips_vehicleCapacityUtilisation => 'वाहन क्षमता उपयोग';

  @override
  String porterTrips_bookedOfCapacity(String booked, String capacity) {
    return '$capacity क्षमता में से $booked बुक';
  }

  @override
  String get porterTrips_loadedDistance => 'लोड की गई दूरी';

  @override
  String get porterTrips_loadedDistanceHelper =>
      '1,500 कॉरिडोर किमी में से 1,020 किमी पर माल ढोया गया';

  @override
  String get porterTrips_emptyDistance => 'खाली दूरी';

  @override
  String get porterTrips_emptyDistanceHelper =>
      'ऑप्टिमाइज़ेशन से पहले 480 किमी बिना माल के चली';

  @override
  String get porterTrips_withVsWithoutTitle =>
      'रिटर्न-लोड ऑप्टिमाइज़ेशन के साथ बनाम बिना';

  @override
  String get porterTrips_outboundOnly => 'केवल आउटबाउंड';

  @override
  String get porterTrips_withReturnCargo => 'रिटर्न कार्गो के साथ';

  @override
  String porterTrips_projectedGain(String gain, String period, int km) {
    return 'अनुमानित लाभ $period में $gain • $km खाली किमी बचे';
  }

  @override
  String get porterTrips_downloadStatementDemo => 'स्टेटमेंट डाउनलोड करें ()';

  @override
  String get porterTrips_preparing => 'तैयार हो रहा है…';

  @override
  String get porterTrips_recentCompletedTrips => 'हाल की पूरी यात्राएँ';

  @override
  String get porterTrips_recentCompletedSubtitle =>
      'आपके वास्तविक पूरे किए गए यात्रा इतिहास से';

  @override
  String get porterTrips_viewAll => 'सभी देखें';

  @override
  String get porterTrips_noCompletedTrips => 'अभी तक कोई पूरी यात्रा नहीं';

  @override
  String get porterTrips_noCompletedTripsMessage =>
      'सेटलमेंट इतिहास, रूट कमाई और रिटर्न-लोड लाभ यहाँ देखने के लिए एक यात्रा पूरी करें।';

  @override
  String porterTrips_completedOn(String date) {
    return '$date को पूरा हुआ';
  }

  @override
  String get porterTrips_demoDisclaimer =>
      'सभी कमाई, दूरी और उपयोग आंकड़े उदाहरणात्मक मान हैं। कोई वास्तविक भुगतान, GPS या सेटलमेंट जुड़ा नहीं है।';

  @override
  String get porterTrips_tripPayouts => 'यात्रा भुगतान';

  @override
  String get porterTrips_returnLoadsSegment => 'रिटर्न लोड';

  @override
  String get porterTrips_bonuses => 'बोनस';

  @override
  String get porterTrips_earningsRefreshed => 'कमाई रीफ़्रेश की गई।';

  @override
  String get porterTrips_week => 'सप्ताह';

  @override
  String get porterTrips_month => 'महीना';

  @override
  String get porterTrips_tripDetailsTitle => 'यात्रा विवरण';

  @override
  String porterTrips_selfHealingUnavailable(String error) {
    return 'सेल्फ-हीलिंग उपलब्ध नहीं है: $error';
  }

  @override
  String get porterTrips_cannotReoptimise =>
      'इस यात्रा को फिर से ऑप्टिमाइज़ नहीं किया जा सकता।';

  @override
  String porterTrips_stopsResequenced(String duration) {
    return 'बाकी स्टॉप फिर से क्रमबद्ध किए गए • कुल $duration।';
  }

  @override
  String porterTrips_cancelTripTitle(String tripId) {
    return '$tripId रद्द करें?';
  }

  @override
  String get porterTrips_cancelTripMessage =>
      'यात्रा रुक जाएगी और इसकी शिपमेंट खुले फ्रेट फ़ीड में वापस चली जाएँगी।';

  @override
  String get porterTrips_cancelTripConfirm => 'यात्रा रद्द करें';

  @override
  String get porterTrips_keepTrip => 'यात्रा रखें';

  @override
  String get porterTrips_tripCancelled => 'यात्रा रद्द कर दी गई।';

  @override
  String porterTrips_couldNotCancelTrip(String error) {
    return 'यात्रा रद्द नहीं हो सकी: $error';
  }

  @override
  String get porterTrips_tripNotFound => 'यात्रा नहीं मिली';

  @override
  String get porterTrips_tripNotFoundMessage =>
      'यह यात्रा साझा स्थिति में नहीं है। दूसरी यात्रा चुनने के लिए My Trips पर वापस जाएँ।';

  @override
  String get porterTrips_copyTripId => 'यात्रा ID कॉपी करें';

  @override
  String porterTrips_tripIdCopied(String tripId) {
    return '$tripId कॉपी किया गया।';
  }

  @override
  String get porterTrips_tripActions => 'यात्रा क्रियाएँ';

  @override
  String get porterTrips_routeControl => 'रूट नियंत्रण';

  @override
  String get porterTrips_simulateDeviation => 'विचलन सिमुलेट करें';

  @override
  String porterTrips_vehicleCargoSummary(
    String vehicle,
    String vehicleNumber,
    int count,
  ) {
    return '$vehicle • $vehicleNumber • $count कार्गो';
  }

  @override
  String get porterTrips_routeNeedsSelfHealing =>
      'रूट को सेल्फ-हीलिंग की ज़रूरत है';

  @override
  String get porterTrips_routeNeedsSelfHealingMessage =>
      'रद्दीकरण के बाद कार्गो बदल गया। पूरे हो चुके स्टॉप स्थिर रखते हुए बाकी स्टॉप फिर से क्रमबद्ध करें।';

  @override
  String get porterTrips_reoptimiseNow => 'अभी फिर से ऑप्टिमाइज़ करें';

  @override
  String get porterTrips_earningsLabel => 'कमाई';

  @override
  String get porterTrips_illustrative => 'उदाहरणात्मक';

  @override
  String get porterTrips_distanceLabel => 'दूरी';

  @override
  String get porterTrips_cargoLabel => 'कार्गो';

  @override
  String get porterTrips_vehicleFill => 'वाहन भराव';

  @override
  String get porterTrips_weightUtilisation => 'वज़न उपयोग';

  @override
  String porterTrips_weightUtilisationHelper(int percent) {
    return 'कानूनी क्षमता का $percent%';
  }

  @override
  String get porterTrips_volumeUtilisation => 'आयतन उपयोग';

  @override
  String porterTrips_volumeUtilisationHelper(int percent) {
    return 'कार्गो बॉडी आयतन का $percent%';
  }

  @override
  String porterTrips_departureSummary(String departure, String duration) {
    return 'प्रस्थान $departure • $duration';
  }

  @override
  String get porterTrips_stopSequence => 'स्टॉप क्रम';

  @override
  String get porterTrips_stopSequenceSubtitle =>
      'समय सीमा में डिलीवरी से पहले पिकअप';

  @override
  String get porterTrips_illustrativeStop => 'उदाहरणात्मक स्टॉप';

  @override
  String porterTrips_stopCode(int sequence) {
    return 'S$sequence';
  }

  @override
  String get porterTrips_cargoOnThisTrip => 'इस यात्रा का कार्गो';

  @override
  String get porterTrips_cargoListComingSoon =>
      'API से कार्गो सूची जल्द आ रही है';

  @override
  String get porterTrips_noCargoAttached => 'कोई कार्गो जुड़ा नहीं';

  @override
  String get porterTrips_noCargoAttachedMessage =>
      'API बैकएंड से कार्गो विवरण अभी उपलब्ध नहीं है। इस यात्रा से जुड़ी शिपमेंट देखने के लिए बैकएंड कनेक्ट करें।';

  @override
  String get porterTrips_openDynamicRouteControl =>
      'डायनामिक रूट नियंत्रण खोलें';

  @override
  String get porterTrips_deviation => 'विचलन';

  @override
  String get porterTrips_selfHealRemainingStops => 'बाकी स्टॉप सेल्फ-हील करें';

  @override
  String get porterTrips_cancelThisTrip => 'इस यात्रा को रद्द करें';

  @override
  String get porterTrips_viewReturnLoads => 'रिटर्न लोड देखें';

  @override
  String get porterTrips_journeySetupTitle => 'यात्रा सेटअप';

  @override
  String porterTrips_enterField(String label) {
    return '$label दर्ज करें';
  }

  @override
  String porterTrips_enterValidField(String label) {
    return 'मान्य $label दर्ज करें';
  }

  @override
  String get porterTrips_chooseStartAndDestination =>
      'प्रारंभ और गंतव्य दोनों चुनें।';

  @override
  String get porterTrips_startDestinationDifferent =>
      'प्रारंभ और गंतव्य अलग-अलग शहर होने चाहिए।';

  @override
  String porterTrips_journeySaved(String distance) {
    return 'यात्रा सहेजी गई • $distance किमी सीधा।';
  }

  @override
  String porterTrips_couldNotSaveVehicleDetails(String error) {
    return 'वाहन विवरण सहेजा नहीं जा सका: $error';
  }

  @override
  String get porterTrips_journeyReset =>
      'यात्रा फ़ॉर्म कॉरिडोर पर रीसेट किया गया।';

  @override
  String get porterTrips_planDrivesOptimiser => 'यह योजना ऑप्टिमाइज़र चलाती है';

  @override
  String get porterTrips_planDrivesOptimiserMessage =>
      'आपका कॉरिडोर, प्रस्थान विंडो, वाहन क्षमता और डिटूर सीमा उम्मीदवार लोड की जाँच के लिए उपयोग होती है। सभी मान स्थानीय में रहते हैं।';

  @override
  String get porterTrips_corridor => 'कॉरिडोर';

  @override
  String get porterTrips_corridorSubtitle =>
      'यात्रा कहाँ से शुरू और कहाँ खत्म होती है';

  @override
  String get porterTrips_startLocation => 'प्रारंभ स्थान';

  @override
  String get porterTrips_selectJourneyStart => 'यात्रा प्रारंभ चुनें';

  @override
  String get porterTrips_destination => 'गंतव्य';

  @override
  String get porterTrips_selectJourneyDestination => 'यात्रा गंतव्य चुनें';

  @override
  String porterTrips_directDistanceKm(String distance) {
    return '$distance किमी सीधा';
  }

  @override
  String get porterTrips_departure => 'प्रस्थान';

  @override
  String get porterTrips_departureSubtitle =>
      'पिकअप विंडो इस समय के अनुसार जाँची जाती हैं';

  @override
  String get porterTrips_departureDate => 'प्रस्थान तिथि';

  @override
  String get porterTrips_departureTime => 'प्रस्थान समय';

  @override
  String get porterTrips_vehicleAndLimits => 'वाहन और सीमाएँ';

  @override
  String get porterTrips_vehicleAndLimitsSubtitle =>
      'क्षमता और डिटूर जाँच के लिए उपयोग';

  @override
  String get porterTrips_vehicleType => 'वाहन प्रकार';

  @override
  String porterTrips_vehicleTypeOption(String label, String capacity) {
    return '$label • $capacity किग्रा';
  }

  @override
  String get porterTrips_registrationNumber => 'पंजीकरण नंबर';

  @override
  String get porterTrips_enterRegistrationNumber => 'पंजीकरण नंबर दर्ज करें';

  @override
  String get porterTrips_capacityKg => 'क्षमता (किग्रा)';

  @override
  String get porterTrips_capacityM3 => 'क्षमता (मी³)';

  @override
  String get porterTrips_capacityInKg => 'किग्रा में क्षमता';

  @override
  String get porterTrips_capacityInM3 => 'मी³ में क्षमता';

  @override
  String get porterTrips_fuelType => 'ईंधन प्रकार';

  @override
  String get porterTrips_fuelDiesel => 'डीज़ल';

  @override
  String get porterTrips_fuelPetrol => 'पेट्रोल';

  @override
  String get porterTrips_fuelCng => 'CNG';

  @override
  String get porterTrips_fuelElectric => 'इलेक्ट्रिक';

  @override
  String get porterTrips_maximumDetour => 'अधिकतम डिटूर';

  @override
  String porterTrips_detourKm(int km) {
    return '$km किमी';
  }

  @override
  String get porterTrips_detourHelper =>
      'जो उम्मीदवार इस डिटूर से आगे यात्रा बढ़ाते हैं, उन्हें ऑप्टिमाइज़र अस्वीकार करता है।';

  @override
  String get porterTrips_routePreference => 'रूट प्राथमिकता';

  @override
  String get porterTrips_fastestRoute => 'सबसे तेज़ रूट';

  @override
  String get porterTrips_highwayPreferred => 'हाईवे प्राथमिकता';

  @override
  String get porterTrips_avoidCityCentre => 'शहर केंद्र से बचें';

  @override
  String porterTrips_preferredRouteDemo(String preference) {
    return '$preference • कॉरिडोर';
  }

  @override
  String get porterTrips_journeyTimeBudget => 'यात्रा-समय बजट';

  @override
  String get porterTrips_directRoadDistance => 'सीधी सड़क दूरी';

  @override
  String get porterTrips_directEta => 'सीधा ETA';

  @override
  String get porterTrips_maxRouteDuration => 'अधिकतम रूट अवधि';

  @override
  String get porterTrips_journeyTimeBudgetHelper =>
      'अधिकतम यात्रा-समय बजट = 1.5 × सीधा ETA। ऑप्टिमाइज़र इससे अधिक वाली किसी भी रूट योजना को अस्वीकार करता है।';

  @override
  String get porterTrips_resetToDemoCorridor => 'कॉरिडोर पर रीसेट करें';

  @override
  String get porterTrips_saveAndRunOptimiser => 'सहेजें और ऑप्टिमाइज़र चलाएँ';

  @override
  String get porterTrips_saving => 'सहेजा जा रहा है…';

  @override
  String get porterTrips_roadBlockage => 'सड़क अवरोध';

  @override
  String get porterTrips_driverFailure => 'ड्राइवर विफलता';

  @override
  String get porterTrips_bridgeCollapse => 'पुल ढहना';

  @override
  String get porterTrips_roadBlockageMessage =>
      'पेड़ गिरने और उपयोगिता कार्यों के कारण दोड्डाबल्लापुर क्रॉस-रोड बंद है। रूट को नेलमंगला के रास्ते मोड़ा गया है।';

  @override
  String get porterTrips_driverFailureMessage =>
      'नियुक्त ड्राइवर ने नेलमंगला के पास वाहन समस्या की सूचना दी है। हैंडओवर और संशोधित कॉरिडोर की आवश्यकता है।';

  @override
  String get porterTrips_bridgeCollapseMessage =>
      'कॉरिडोर में एक प्रमुख पुलिया ढह गई है। एकमात्र डिटूर यात्रा बजट से बहुत अधिक समय जोड़ता है।';

  @override
  String porterTrips_alternativeRouteConfirmedSnack(String km, int min) {
    return 'वैकल्पिक रूट पुष्टि हुआ • +$km किमी, +$min मिनट।';
  }

  @override
  String porterTrips_couldNotUpdateRoute(String error) {
    return 'रूट अपडेट नहीं हो सका: $error';
  }

  @override
  String get porterTrips_liveRouteMonitoringNotConnected =>
      'लाइव रूट मॉनिटरिंग कनेक्ट नहीं है।';

  @override
  String get porterTrips_routeControlTitle => 'डायनामिक रूट नियंत्रण';

  @override
  String get porterTrips_routeControlTripNotFoundMessage =>
      'रूट नियंत्रण के लिए साझा स्थिति से एक सक्रिय यात्रा चाहिए।';

  @override
  String porterTrips_tripSummary(
    String tripId,
    String vehicleNumber,
    String duration,
  ) {
    return '$tripId • $vehicleNumber • $duration';
  }

  @override
  String get porterTrips_rerouted => 'रूट बदला गया';

  @override
  String get porterTrips_incident => 'घटना';

  @override
  String get porterTrips_monitoring => 'निगरानी';

  @override
  String get porterTrips_corridorMonitoringOn => 'कॉरिडोर निगरानी चालू है';

  @override
  String get porterTrips_corridorMonitoringMessage =>
      'यह सक्रिय यात्रा में अवरोध, ड्राइवर विफलता या पुल ढहने की घटना जोड़ सकता है। नया रूट पुष्टि करने से पहले आप प्रभाव देखेंगे।';

  @override
  String get porterTrips_simulateAnIncident => 'घटना सिमुलेट करें';

  @override
  String get porterTrips_simulateIncidentSubtitle =>
      'दोनों परिदृश्य साझा यात्रा स्थिति अपडेट करते हैं';

  @override
  String porterTrips_incidentAlternative(String km, int min) {
    return '+$km किमी • +$min मिनट विकल्प';
  }

  @override
  String get porterTrips_openDriverDeviationAlert =>
      'ड्राइवर विचलन अलर्ट खोलें';

  @override
  String porterTrips_incidentDetected(String label) {
    return '$label पाया गया';
  }

  @override
  String get porterTrips_impactIfRerouted => 'रूट बदलने पर प्रभाव';

  @override
  String get porterTrips_impactDistance => 'दूरी';

  @override
  String get porterTrips_impactDuration => 'अवधि';

  @override
  String get porterTrips_impactTimeBudget => 'समय बजट';

  @override
  String porterTrips_impactDistanceHelper(String km) {
    return '+$km किमी';
  }

  @override
  String porterTrips_impactDurationHelper(int min) {
    return '+$min मिनट';
  }

  @override
  String get porterTrips_timeBudgetHelper => '1.5 x सीधा ETA';

  @override
  String porterTrips_alternativeRouteSummary(String start, String end) {
    return 'वैकल्पिक: $start → नेलमंगला → दोड्डाबल्लापुर → $end। पुष्टि से पहले डिलीवरी विंडो फिर से जाँची जाती हैं।';
  }

  @override
  String get porterTrips_noFeasibleRouteFound => 'कोई संभव रूट नहीं मिला';

  @override
  String porterTrips_noFeasibleRouteMessage(String newDuration, String budget) {
    return 'वैकल्पिक रूट में $newDuration लगते हैं, जो $budget यात्रा-समय बजट (1.5 x सीधा ETA) से अधिक है। सभी डिलीवरी समय-सीमाएँ अब पूरी नहीं हो सकतीं, इसलिए RaahSetu इसे चुपचाप स्वीकार करने के बजाय योजना अस्वीकार करता है। वर्तमान रूट रखें और प्रभावित स्टॉप फिर से शेड्यूल करें।';
  }

  @override
  String get porterTrips_keepCurrentRoute => 'वर्तमान रूट रखें';

  @override
  String get porterTrips_keepCurrent => 'वर्तमान रखें';

  @override
  String get porterTrips_acceptAlternative => 'वैकल्पिक स्वीकार करें';

  @override
  String get porterTrips_applying => 'लागू हो रहा है…';

  @override
  String get porterTrips_detourIllustrativeNote =>
      'डैश वाली रेखा प्रस्तावित डिटूर है। यह उदाहरणात्मक है, लाइव सड़क बंदी नहीं।';

  @override
  String get porterTrips_alternativeRouteConfirmedTitle =>
      'वैकल्पिक रूट पुष्टि हुआ';

  @override
  String porterTrips_alternativeRouteConfirmedMessage(
    String tripId,
    String distance,
    String duration,
  ) {
    return '$tripId अब संशोधित कॉरिडोर का उपयोग करता है। अपडेट की गई दूरी: $distance किमी • $duration। अनुरोधकर्ता डैशबोर्ड इस बदलाव को दिखाता है।';
  }

  @override
  String get porterTrips_resetScenario => 'परिदृश्य रीसेट करें';

  @override
  String get porterTrips_deviationAlert => 'विचलन अलर्ट';

  @override
  String get porterTrips_backToTripDetails => 'यात्रा विवरण पर वापस जाएँ';

  @override
  String get porterTrips_routeControlDemoNote =>
      'रूट नियंत्रण एक निश्चित है। कोई GPS, ट्रैफ़िक फ़ीड या बाहरी रूटिंग सेवा कनेक्ट नहीं है।';

  @override
  String porterTrips_cargoCountChip(int count) {
    return '$count कार्गो';
  }

  @override
  String porterTrips_returnBonusChip(String amount) {
    return '+$amount रिटर्न';
  }

  @override
  String get postReqTitle => 'माल परिवहन अनुरोध पोस्ट करें';

  @override
  String get postReqStepCargo => 'सामान विवरण';

  @override
  String get postReqStepRoute => 'मार्ग और समय-सारणी';

  @override
  String get postReqStepPreferences => 'प्राथमिकताएँ';

  @override
  String get postReqStepReview => 'समीक्षा करें और प्रकाशित करें';

  @override
  String get postReqPublishing => 'अनुरोध प्रकाशित हो रहा है…';

  @override
  String get postReqPublishingSubtitle =>
      'आपका लोड साझा पोर्टर फ़ीड में जोड़ा जा रहा है।';

  @override
  String get postReqShipmentPublished => 'शिपमेंट प्रकाशित हो गया।';

  @override
  String get postReqTermsRequired =>
      'प्रकाशित करने से पहले कृपया उदाहरणात्मक मूल्य सूचना स्वीकार करें।';

  @override
  String get postReqDiscardTitle => 'क्या यह अनुरोध छोड़ दें?';

  @override
  String get postReqDiscardMessage =>
      'आपका ड्राफ़्ट केवल इसी स्क्रीन पर रखा जाता है। अभी छोड़ने पर आपके द्वारा दर्ज विवरण मिट जाएँगे।';

  @override
  String get postReqDiscardConfirm => 'ड्राफ़्ट छोड़ें';

  @override
  String get postReqKeepEditing => 'संपादन जारी रखें';

  @override
  String get postReqPickupRequired => 'जारी रखने के लिए पिकअप स्थान चुनें।';

  @override
  String get postReqDeliveryRequired => 'जारी रखने के लिए डिलीवरी स्थान चुनें।';

  @override
  String get postReqSameLocation =>
      'पिकअप और डिलीवरी अलग-अलग स्थान होने चाहिए।';

  @override
  String get postReqDistanceInvalid =>
      'मान्य मार्ग दूरी का अनुमान नहीं लगाया जा सका।';

  @override
  String get postReqPickupPast => 'पिकअप तिथि अतीत में नहीं हो सकती।';

  @override
  String get postReqDeadlineAfterPickup =>
      'डिलीवरी की समय-सीमा पिकअप तिथि के बाद होनी चाहिए।';

  @override
  String get postReqCargoCardTitle => 'आप क्या ले जा रहे हैं?';

  @override
  String get postReqCargoCardSubtitle =>
      'बुनियादी सामान विवरण सही वाहन चुनने में मदद करते हैं।';

  @override
  String get postReqCargoNameLabel => 'सामान का नाम';

  @override
  String get postReqCargoNameHint => 'जैसे टमाटर के क्रेट, मशीन के पुर्ज़े';

  @override
  String get postReqCargoNameRequired => 'सामान का नाम दर्ज करें।';

  @override
  String get postReqCargoNameMin => 'कम से कम 3 अक्षर इस्तेमाल करें।';

  @override
  String get postReqCargoCategoryLabel => 'सामान श्रेणी';

  @override
  String get postReqCategoryAgricultural => 'कृषि उपज';

  @override
  String get postReqCategoryRawMaterial => 'कच्चा माल';

  @override
  String get postReqCategoryIndustrial => 'औद्योगिक सामान';

  @override
  String get postReqCategoryFertiliser => 'उर्वरक और बीज';

  @override
  String get postReqCategoryConstruction => 'निर्माण सामग्री';

  @override
  String get postReqCategoryPackaged => 'पैकेज्ड सामान';

  @override
  String get postReqCategoryConsumer => 'उपभोक्ता उत्पाद';

  @override
  String get postReqCategoryOther => 'अन्य';

  @override
  String get postReqQuantityLabel => 'कितना?';

  @override
  String get postReqQuantityInvalid => '0 से अधिक मात्रा दर्ज करें।';

  @override
  String get postReqUnitLabel => 'इकाई';

  @override
  String get postReqTotalWeightLabel => 'कुल वज़न';

  @override
  String get postReqWeightInvalid => 'वज़न 0 किग्रा से अधिक होना चाहिए।';

  @override
  String get postReqWeightLimit => 'सीमा 15,000 किग्रा है।';

  @override
  String get postReqVolumeLabel => 'आयतन';

  @override
  String get postReqVolumeInvalid => 'आयतन 0 से अधिक होना चाहिए।';

  @override
  String get postReqSpecialHandlingLabel => 'विशेष हैंडलिंग (वैकल्पिक)';

  @override
  String get postReqSpecialHandlingHint =>
      'जैसे सूखा रखें, एक के ऊपर एक रख सकें, नाज़ुक';

  @override
  String get postReqPerishableCardTitle =>
      'खराब होने की संभावना और तात्कालिकता';

  @override
  String get postReqPerishableCardSubtitle =>
      'समय-संवेदनशील लोड को प्राथमिकता देने में की मदद करता है।';

  @override
  String get postReqPerishableCargo => 'जल्दी खराब होता है';

  @override
  String get postReqPerishableCargoSubtitle =>
      'फसल कटाई और शेल्फ-लाइफ विवरण जोड़ता है।';

  @override
  String get postReqHarvestLabel => 'कटाई / पैकिंग का समय';

  @override
  String get postReqHarvestHint => 'जैसे आज सुबह 6 बजे पैक किया';

  @override
  String get postReqShelfLifeLabel => 'शेल्फ लाइफ';

  @override
  String get postReqShelfLifeInvalid => 'शेल्फ लाइफ दर्ज करें।';

  @override
  String get postReqMaxTransitLabel => 'अधिकतम पारगमन';

  @override
  String get postReqMaxTransitInvalid => 'अधिकतम पारगमन दर्ज करें।';

  @override
  String get postReqHoursShort => 'घंटे';

  @override
  String get postReqUrgencyStandard => 'सामान्य';

  @override
  String get postReqUrgencyPriority => 'प्राथमिकता';

  @override
  String get postReqUrgencyCritical => 'बहुत ज़रूरी';

  @override
  String get postReqCargoInfoBanner =>
      'वज़न, आयतन और हैंडलिंग मान उदाहरणात्मक हैं और इस में केवल स्थानीय क्षमता मिलान के लिए उपयोग किए जाते हैं।';

  @override
  String get postReqRouteCheckTitle => 'मार्ग विवरण जाँचें';

  @override
  String get postReqPickupDeliveryTitle => 'पिकअप और डिलीवरी';

  @override
  String get postReqPickupDeliverySubtitle => 'दो अलग-अलग स्थान चुनें।';

  @override
  String get postReqPickupLocationLabel => 'पिकअप स्थान';

  @override
  String get postReqPickupLocationPicker => 'पिकअप स्थान चुनें';

  @override
  String get postReqDeliveryLocationLabel => 'डिलीवरी स्थान';

  @override
  String get postReqDeliveryLocationPicker => 'डिलीवरी स्थान चुनें';

  @override
  String postReqDistanceChip(int distance) {
    return '$distance किमी उदाहरणात्मक सड़क दूरी';
  }

  @override
  String get postReqMapEmpty =>
      'मार्ग का पूर्वावलोकन करने के लिए दोनों स्थान चुनें।';

  @override
  String get postReqScheduleTitle => 'यह कब जाना चाहिए?';

  @override
  String get postReqScheduleSubtitle =>
      'सभी समय-सारणियाँ उदाहरणात्मक हैं और बाद में संपादित की जा सकती हैं।';

  @override
  String get postReqPickupDateLabel => 'पिकअप तिथि';

  @override
  String get postReqPreferredWindow => 'पसंदीदा पिकअप समय';

  @override
  String get postReqWindowEarly => 'सुबह 7:00 – 10:00';

  @override
  String get postReqWindowMorning => 'सुबह 9:00 – दोपहर 12:00';

  @override
  String get postReqWindowAfternoon => 'दोपहर 12:00 – 3:00';

  @override
  String get postReqWindowEvening => 'दोपहर 3:00 – शाम 6:00';

  @override
  String get postReqDeliveryDeadlineLabel => 'डिलीवरी की समय-सीमा';

  @override
  String get postReqDeadlineNote =>
      'चुने गए दिन शाम 6:00 बजे समय-सीमा तय की गई है।';

  @override
  String get postReqFlexiblePickup => 'लचीला पिकअप';

  @override
  String get postReqFlexiblePickupSubtitle =>
      'पोर्टर को समय-अवधि के भीतर आने दें।';

  @override
  String get postReqMaxWaiting => 'अधिकतम प्रतीक्षा समय';

  @override
  String postReqWaitHours(int hours) {
    return '$hours घंटे';
  }

  @override
  String get postReqRouteInfoBanner =>
      'सड़क दूरियों का अनुमान एक छोटे मैट्रिक्स से लगाया जाता है। कोई लाइव GPS, ट्रैफ़िक सेवा या जियोकोडिंग उपयोग नहीं की जाती।';

  @override
  String get postReqVehicleCardTitle => 'वाहन और निर्देश';

  @override
  String get postReqVehicleCardSubtitle =>
      'परिवहनकर्ता के लिए वैकल्पिक प्राथमिकताएँ।';

  @override
  String get postReqVehiclePreferenceLabel => 'वाहन प्राथमिकता';

  @override
  String get postReqVehicleAny => 'कोई भी उपलब्ध वाहन';

  @override
  String get postReqVehicleMiniTruck => 'मिनी ट्रक';

  @override
  String get postReqVehiclePickup => 'पिकअप';

  @override
  String get postReqVehicleTempo => 'टेम्पो';

  @override
  String get postReqVehicleFiveTonne => '5-टन ट्रक';

  @override
  String get postReqVehicleContainer => 'बंद कंटेनर';

  @override
  String get postReqVehicleTractor => 'ट्रैक्टर + ट्रेलर';

  @override
  String get postReqInstructionsLabel => 'पोर्टर के लिए निर्देश (वैकल्पिक)';

  @override
  String get postReqInstructionsHint =>
      'गेट का समय, लोडिंग सहायता, स्टैकिंग नोट्स, संपर्क विवरण…';

  @override
  String get postReqBudgetLabel => 'लक्ष्य बजट (वैकल्पिक)';

  @override
  String get postReqBudgetHelper => 'अनुमान इस मान तक सीमित नहीं है।';

  @override
  String get postReqBudgetInvalid => 'कम से कम ₹500 का बजट दर्ज करें।';

  @override
  String get postReqPoolingCardTitle => 'ट्रक साझा करें और पैसे बचाएं';

  @override
  String get postReqPoolingCardSubtitle =>
      'जगह साझा करें और बचत आपको वापस दें।';

  @override
  String get postReqAllowPooled => 'पूल किए गए लोड की अनुमति दें';

  @override
  String get postReqAllowPooledSubtitle =>
      'आस-पास के आंशिक लोड आपके कॉरिडोर में शामिल होकर आपकी कीमत कम कर सकते हैं।';

  @override
  String get postReqExpectedDiscount => 'अपेक्षित साझा छूट';

  @override
  String get postReqAllowStops => 'अतिरिक्त पड़ाव की अनुमति दें';

  @override
  String get postReqAllowStopsSubtitle =>
      'आपके मार्ग को साझा करने वाले पिकअप या डिलीवरी सक्षम करता है।';

  @override
  String postReqSavingsSummary(String dedicated, String pooled, String saved) {
    return 'समर्पित यात्रा $dedicated → पूल किया गया $pooled. इस उदाहरण में आप $saved बचाते हैं।';
  }

  @override
  String get postReqNoPoolInfoBanner =>
      'इस अनुरोध का मूल्य समर्पित यात्रा के रूप में लगाया जाएगा। पिकअप से पहले अनुरोध संपादित करके आप बाद में पूलिंग सक्षम कर सकते हैं।';

  @override
  String get postReqPoolInfoBanner =>
      'पूलिंग, छूट और अतिरिक्त-पड़ाव तर्क स्थानीय नियमों के साथ अनुकरण किए जाते हैं। ये किसी लाइव मिलान इंजन का प्रतिनिधित्व नहीं करते।';

  @override
  String get postReqCargoSummary => 'सामान सारांश';

  @override
  String get postReqCargoDetailLabel => 'सामान';

  @override
  String get postReqCategoryDetailLabel => 'श्रेणी';

  @override
  String get postReqQuantityDetailLabel => 'मात्रा';

  @override
  String postReqQuantityValue(String quantity, String unit, String weight) {
    return '$quantity $unit • $weight';
  }

  @override
  String get postReqVolumeDetailLabel => 'आयतन';

  @override
  String postReqVolumeValue(String volume) {
    return '$volume घन मी';
  }

  @override
  String get postReqHandlingDetailLabel => 'हैंडलिंग';

  @override
  String get postReqStandardHandling => 'मानक हैंडलिंग';

  @override
  String get postReqUrgencyDetailLabel => 'तात्कालिकता';

  @override
  String get postReqPerishableDetailLabel => 'जल्द खराब होने वाला';

  @override
  String postReqPerishableValue(String shelfLife, String maxTransit) {
    return '$shelfLife घं॰ शेल्फ लाइफ • अधिकतम $maxTransit घं॰ पारगमन';
  }

  @override
  String get postReqPickupDetailLabel => 'पिकअप';

  @override
  String get postReqDeliveryDetailLabel => 'डिलीवरी';

  @override
  String get postReqNotSelected => 'चयनित नहीं';

  @override
  String get postReqDistanceDetailLabel => 'दूरी';

  @override
  String postReqDistanceValue(int distance) {
    return '$distance किमी (उदाहरणात्मक)';
  }

  @override
  String postReqPickupScheduleValue(String date, String window) {
    return '$date • $window';
  }

  @override
  String get postReqDeadlineDetailLabel => 'समय-सीमा';

  @override
  String get postReqFlexibilityDetailLabel => 'लचीलापन';

  @override
  String postReqFlexibleValue(int hours) {
    return 'लचीला • $hours घं॰ तक प्रतीक्षा';
  }

  @override
  String get postReqFixedPickup => 'निश्चित पिकअप समय';

  @override
  String get postReqVehicleDetailLabel => 'वाहन';

  @override
  String get postReqPoolingDetailLabel => 'पूलिंग';

  @override
  String postReqPoolingEnabledValue(int discount) {
    return 'सक्षम • $discount% लक्ष्य छूट';
  }

  @override
  String get postReqDedicatedTrip => 'समर्पित यात्रा';

  @override
  String get postReqAdditionalStopsDetailLabel => 'अतिरिक्त पड़ाव';

  @override
  String get postReqAllowed => 'अनुमत';

  @override
  String get postReqNotAllowed => 'अनुमत नहीं';

  @override
  String get postReqBudgetDetailLabel => 'बजट';

  @override
  String get postReqNoTargetBudget => 'कोई लक्ष्य बजट नहीं';

  @override
  String get postReqInstructionsDetailLabel => 'निर्देश';

  @override
  String get postReqPriceEstimateTitle => 'उदाहरणात्मक मूल्य अनुमान';

  @override
  String get postReqPriceEstimateShared =>
      'अंतिम पोर्टर मिलान से पहले साझा-मार्ग अनुमान।';

  @override
  String get postReqPriceEstimateDedicated =>
      'अंतिम पोर्टर मिलान से पहले समर्पित-यात्रा अनुमान।';

  @override
  String get postReqBaseHandling => 'आधार हैंडलिंग';

  @override
  String get postReqDistanceShare => 'दूरी हिस्सा';

  @override
  String get postReqWeightShare => 'वज़न हिस्सा';

  @override
  String get postReqAdditionalStopsPrice => 'अतिरिक्त पड़ाव';

  @override
  String get postReqDetourContribution => 'चक्कर योगदान';

  @override
  String get postReqSharedLoadDiscount => 'साझा-लोड छूट';

  @override
  String get postReqEstimatedTotal => 'अनुमानित कुल';

  @override
  String postReqSavingsLine(String amount) {
    return 'इस उदाहरण में समर्पित यात्रा की तुलना में $amount बचाएँ।';
  }

  @override
  String get postReqTerms =>
      'मैं समझता हूँ कि RaahSetu एक प्रदर्शन ऐप है। कीमतें, मार्ग, परिवहनकर्ता की उपलब्धता और ट्रैकिंग उदाहरणात्मक हैं और कोई वास्तविक बुकिंग नहीं बनाई जाती।';

  @override
  String get postReqPublishRequest => 'अनुरोध प्रकाशित करें';

  @override
  String get reqHome_account => 'खाता';

  @override
  String get reqHome_active => 'सक्रिय';

  @override
  String reqHome_activeShipmentCount(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count सक्रिय शिपमेंट',
      one: '1 सक्रिय शिपमेंट',
    );
    return '$_temp0';
  }

  @override
  String get reqHome_activeShipments => 'सक्रिय शिपमेंट';

  @override
  String get reqHome_additionalNotes => 'अतिरिक्त नोट्स';

  @override
  String get reqHome_allHaveTransporters =>
      'आपके सभी शिपमेंट के लिए पहले से ट्रांसपोर्टर हैं।';

  @override
  String get reqHome_availableShipments => 'उपलब्ध शिपमेंट';

  @override
  String get reqHome_availableShipmentsSubtitle =>
      'आपके द्वारा पोस्ट किए गए या आपके कॉरिडोर में उपलब्ध शिपमेंट।';

  @override
  String get reqHome_backToRequest => 'अनुरोध पर वापस जाएं';

  @override
  String get reqHome_base => 'आधार';

  @override
  String get reqHome_baseHandling => 'आधार प्रबंधन';

  @override
  String get reqHome_baseHandlingFormula =>
      'लोडिंग, दस्तावेज़ीकरण और समन्वय के लिए निश्चित आधार।';

  @override
  String get reqHome_cancelShipment => 'शिपमेंट रद्द करें';

  @override
  String get reqHome_cancelShipmentMessage =>
      'क्या आप वाकई यह शिपमेंट रद्द करना चाहते हैं? यह क्रिया पूर्ववत नहीं की जा सकती।';

  @override
  String get reqHome_cargoDetails => 'कार्गो विवरण';

  @override
  String get reqHome_cargoDetailsSubtitle =>
      'बदलाव उदाहरणात्मक कीमत की पुनर्गणना करते हैं।';

  @override
  String get reqHome_clearFilters => 'फ़िल्टर साफ़ करें';

  @override
  String get reqHome_commonQuestions => 'सामान्य प्रश्न';

  @override
  String get reqHome_compareAndAssign => 'तुलना करें और असाइन करें';

  @override
  String get reqHome_comparePrices => 'कीमतों की तुलना करें';

  @override
  String get reqHome_copyEstimate => 'अनुमान कॉपी करें';

  @override
  String reqHome_couldNotUpdateShipment(String error) {
    return 'शिपमेंट अपडेट नहीं हो सका: $error';
  }

  @override
  String get reqHome_dashboardRefreshed => 'डैशबोर्ड रीफ़्रेश हो गया।';

  @override
  String get reqHome_dedicated => 'विशेष';

  @override
  String get reqHome_delivered => 'पहुँच गया';

  @override
  String get reqHome_details => 'विवरण';

  @override
  String get reqHome_editRequest => 'अनुरोध संपादित करें';

  @override
  String reqHome_editShipmentId(String id) {
    return '$id संपादित करें';
  }

  @override
  String get reqHome_editingClosed => 'संपादन बंद है';

  @override
  String get reqHome_editingClosedMessage =>
      'केवल लंबित या प्रस्तावित अनुरोध ही संपादित किए जा सकते हैं। इस रिकॉर्ड के लिए नीचे दिए गए फ़ील्ड केवल पढ़ने के लिए हैं।';

  @override
  String reqHome_estimateClipboard(
    String id,
    String goodsType,
    String pickup,
    String destination,
    String total,
  ) {
    return '$id • $goodsType • $pickup → $destination • $total (उदाहरणात्मक)';
  }

  @override
  String get reqHome_estimateNotFound => 'अनुमान नहीं मिला';

  @override
  String get reqHome_estimateSummaryCopied => 'अनुमान सारांश कॉपी हो गया।';

  @override
  String get reqHome_everyLineCalculated =>
      'हर पंक्ति आपके लोड से स्थानीय रूप से गणना की जाती है।';

  @override
  String get reqHome_exploreShipments => 'शिपमेंट देखें';

  @override
  String get reqHome_faqRealQuoteAnswer =>
      'नहीं। कीमत एक सरल सूत्र से बनाई जाती है और किसी ट्रांसपोर्टर, बाज़ार दर या भुगतान प्रणाली से नहीं आती।';

  @override
  String get reqHome_faqRealQuoteQuestion => 'क्या यह वास्तविक कीमत है?';

  @override
  String get reqHome_faqTollsAnswer =>
      'नहीं। टोल, कर, लोडिंग मज़दूरी, प्रतीक्षा शुल्क और वापसी यात्रा की लागत इस उदाहरणात्मक सूत्र से बाहर हैं।';

  @override
  String get reqHome_faqTollsQuestion =>
      'क्या टोल और प्रतीक्षा शुल्क शामिल हैं?';

  @override
  String get reqHome_filterAll => 'सभी';

  @override
  String get reqHome_filterCancelled => 'रद्द';

  @override
  String get reqHome_filterInTransit => 'रास्ते में';

  @override
  String get reqHome_filterMatched => 'मिलान हुआ';

  @override
  String get reqHome_filterWaiting => 'प्रतीक्षारत';

  @override
  String get reqHome_findTransporters => 'ट्रांसपोर्टर खोजें';

  @override
  String get reqHome_fourSimpleSteps => '4 आसान चरण';

  @override
  String get reqHome_fullEditSupportMessage =>
      'पूर्ण संपादन समर्थन के लिए बैकएंड PATCH एंडपॉइंट आवश्यक है। यह फ़ॉर्म अपडेट अनुरोध भेजता है; बैकएंड द्वारा प्रोसेस होने पर बदलाव लागू होते हैं।';

  @override
  String get reqHome_fullName => 'पूरा नाम';

  @override
  String get reqHome_goodsType => 'सामान का प्रकार';

  @override
  String get reqHome_goodsTypeMinLength => 'कम से कम 3 अक्षर दर्ज करें।';

  @override
  String get reqHome_heroSubtitle =>
      'लोड पोस्ट करें, पारदर्शी कीमतों की तुलना करें और हर यात्रा के लिए लाइव मैप देखें।';

  @override
  String get reqHome_heroTitle => 'आज आपको क्या भेजना है?';

  @override
  String get reqHome_illustrative => 'उदाहरणात्मक';

  @override
  String get reqHome_illustrativeFormulaMessage =>
      'यह एक उदाहरणात्मक सूत्र है, वास्तविक माल ढुलाई कीमत नहीं। इसमें टोल, कर, प्रतीक्षा शुल्क या लाइव बाज़ार दरें शामिल नहीं हैं।';

  @override
  String get reqHome_knowEveryRupee => 'हर रुपये का हिसाब जानें';

  @override
  String get reqHome_liveData => 'लाइव डेटा';

  @override
  String get reqHome_liveDataUnavailable => 'लाइव डेटा उपलब्ध नहीं है';

  @override
  String get reqHome_location => 'स्थान';

  @override
  String get reqHome_myRequests => 'मेरे अनुरोध';

  @override
  String get reqHome_nextShipmentAppears =>
      'लोड पोस्ट करने के बाद आपका अगला शिपमेंट यहाँ दिखाई देगा।';

  @override
  String get reqHome_noActiveShipment => 'कोई सक्रिय शिपमेंट नहीं';

  @override
  String reqHome_noRequestMatches(String query) {
    return '\"$query\" से कोई अनुरोध मेल नहीं खाता। दूसरा सामान नाम या स्थान आज़माएँ।';
  }

  @override
  String get reqHome_noRequestsFound => 'कोई अनुरोध नहीं मिला';

  @override
  String get reqHome_noRequestsInFilter =>
      'इस फ़िल्टर में अभी कोई अनुरोध नहीं है।';

  @override
  String get reqHome_noShipmentsYet => 'अभी कोई शिपमेंट नहीं';

  @override
  String get reqHome_notProvided => 'प्रदान नहीं किया गया';

  @override
  String get reqHome_notSet => 'सेट नहीं है';

  @override
  String get reqHome_notesHint => 'जो भी ट्रांसपोर्टर को पता होना चाहिए';

  @override
  String get reqHome_notifications => 'सूचनाएं';

  @override
  String get reqHome_perishable => 'जल्दी खराब होता है';

  @override
  String get reqHome_personalInformation => 'व्यक्तिगत जानकारी';

  @override
  String get reqHome_phone => 'फ़ोन';

  @override
  String get reqHome_postFreightRequest => 'माल ढुलाई अनुरोध पोस्ट करें';

  @override
  String get reqHome_postFreightRequestTooltip => 'माल ढुलाई अनुरोध पोस्ट करें';

  @override
  String get reqHome_postLoadToStart =>
      'शिपमेंट शुरू करने के लिए लोड पोस्ट करें।';

  @override
  String get reqHome_postRequest => 'अनुरोध पोस्ट करें';

  @override
  String get reqHome_postShipmentForBreakdown =>
      'कीमत का विवरण देखने के लिए शिपमेंट पोस्ट करें।';

  @override
  String get reqHome_postSimilarLoad => 'मिलता-जुलता लोड पोस्ट करें';

  @override
  String get reqHome_priceBreakdown => 'कीमत का विवरण';

  @override
  String get reqHome_priceDetails => 'कीमत विवरण';

  @override
  String get reqHome_profile => 'प्रोफ़ाइल';

  @override
  String get reqHome_quickActions => 'त्वरित क्रियाएँ';

  @override
  String get reqHome_quickActionsSubtitle =>
      'अगली खेप के लिए आपको जो चाहिए, सब कुछ।';

  @override
  String reqHome_recalculatedFrom(String weight) {
    return '$weight पेलोड से पुनर्गणना की गई।';
  }

  @override
  String reqHome_refreshFailed(String error) {
    return 'रीफ़्रेश विफल: $error';
  }

  @override
  String get reqHome_requestNoLongerAvailable => 'यह अनुरोध अब उपलब्ध नहीं है।';

  @override
  String get reqHome_requestNotAvailableEdit =>
      'यह अनुरोध अब संपादन के लिए उपलब्ध नहीं है।';

  @override
  String get reqHome_requestNotFound => 'अनुरोध नहीं मिला';

  @override
  String get reqHome_requester => 'अनुरोधकर्ता';

  @override
  String get reqHome_requesterWorkspace => 'अनुरोधकर्ता कार्यक्षेत्र';

  @override
  String get reqHome_requestsLoadedFromApi =>
      'अनुरोध बैकएंड API से लोड होते हैं। अपने शिपमेंट देखने के लिए बैकएंड से कनेक्ट करें।';

  @override
  String get reqHome_requestsRefreshed => 'API से अनुरोध रीफ़्रेश हो गए।';

  @override
  String reqHome_requestsSummary(int total, int active, int delivered) {
    return '$total माल ढुलाई अनुरोध • $active सक्रिय • $delivered पहुँच गए';
  }

  @override
  String get reqHome_saveChanges => 'बदलाव सहेजें';

  @override
  String get reqHome_saved => 'बचत';

  @override
  String get reqHome_savingChanges => 'बदलाव सहेजे जा रहे हैं…';

  @override
  String get reqHome_searchCargoHint => 'सामान, अनुरोध ID या स्थान खोजें';

  @override
  String get reqHome_security => 'सुरक्षा';

  @override
  String get reqHome_securityComingSoon => 'सुरक्षा सेटिंग्स जल्द आ रही हैं।';

  @override
  String get reqHome_shipmentCancellationRequested =>
      'शिपमेंट रद्द करने का अनुरोध किया गया।';

  @override
  String get reqHome_shipmentDataLive =>
      'शिपमेंट डेटा बैकएंड API से लोड होता है। मान लाइव हैं।';

  @override
  String get reqHome_shipmentUpdated => 'शिपमेंट अपडेट हो गया।';

  @override
  String get reqHome_shipments => 'शिपमेंट';

  @override
  String get reqHome_shipmentsAppearHere =>
      'पोस्ट करने के बाद आपके शिपमेंट यहाँ दिखाई देंगे।';

  @override
  String get reqHome_signOut => 'साइन आउट';

  @override
  String get reqHome_signOutTooltip => 'साइन आउट';

  @override
  String get reqHome_termsComingSoon => 'नियम और शर्तें जल्द आ रही हैं।';

  @override
  String get reqHome_termsConditions => 'नियम और शर्तें';

  @override
  String get reqHome_total => 'कुल';

  @override
  String get reqHome_totalShipments => 'कुल शिपमेंट';

  @override
  String get reqHome_track => 'ट्रैक करें';

  @override
  String get reqHome_updatedPriceEstimate => 'अपडेट किया गया कीमत अनुमान';

  @override
  String get reqHome_viewActiveShipments => 'अपने सक्रिय शिपमेंट देखें।';

  @override
  String get reqHome_viewDetails => 'विवरण देखें';

  @override
  String get reqHome_weight => 'वजन';

  @override
  String get reqHome_weightAboveZero => 'वजन 0 से अधिक होना चाहिए।';

  @override
  String reqHome_weightKg(String weight) {
    return '$weight किग्रा';
  }

  @override
  String get reqHome_weightLimit => 'सीमा 15,000 किग्रा है।';

  @override
  String get reqHome_weightShare => 'वजन हिस्सा';

  @override
  String reqHome_weightShareFormula(String weight) {
    return '$weight किग्रा × प्रति किग्रा ₹2.2 प्रबंधन कारक।';
  }

  @override
  String get reqHome_whyPayThisAmount => 'मैं यह राशि क्यों दे रहा हूँ?';

  @override
  String get reqHome_yourEstimate => 'आपका अनुमान';

  @override
  String get reqHome_yourShipments => 'आपके शिपमेंट';

  @override
  String get sharedUi_businessProfile => 'व्यवसाय प्रोफ़ाइल';

  @override
  String get sharedUi_porterProfile => 'पोर्टर प्रोफ़ाइल';

  @override
  String get sharedUi_save => 'सेव करें';

  @override
  String get sharedUi_chooseBaseLocationBeforeSaving =>
      'सेव करने से पहले आधार स्थान चुनें।';

  @override
  String get sharedUi_profileSaved => 'प्रोफ़ाइल सेव हो गई।';

  @override
  String sharedUi_couldNotSaveProfile(String error) {
    return 'प्रोफ़ाइल सेव नहीं हो सकी: $error';
  }

  @override
  String get sharedUi_requesterProfileChangesNote =>
      'बदलाव आपका नाम हर खुली अनुरोध और पोर्टर लोड बोर्ड पर अपडेट करेंगे।';

  @override
  String get sharedUi_porterProfileChangesNote =>
      'बदलाव सक्रिय यात्राओं और अनुरोधकर्ता ट्रांसपोर्टर सूची में आपके वाहन विवरण अपडेट करेंगे।';

  @override
  String get sharedUi_contactDetails => 'संपर्क विवरण';

  @override
  String get sharedUi_personalDetails => 'व्यक्तिगत विवरण';

  @override
  String get sharedUi_savedToYourRaahSetuAccount =>
      'आपके RaahSetu खाते में सेव किया गया';

  @override
  String get sharedUi_fullName => 'पूरा नाम';

  @override
  String get sharedUi_enterYourName => 'अपना नाम दर्ज करें';

  @override
  String get sharedUi_businessOrFarmName => 'व्यवसाय या फार्म का नाम';

  @override
  String get sharedUi_enterBusinessName => 'व्यवसाय का नाम दर्ज करें';

  @override
  String get sharedUi_phoneNumber => 'फ़ोन नंबर';

  @override
  String get sharedUi_phoneHint => '+91 98450 00000';

  @override
  String get sharedUi_enterPhoneNumber => 'फ़ोन नंबर दर्ज करें';

  @override
  String get sharedUi_enterValidPhoneNumber =>
      '10 अंकों का फ़ोन नंबर दर्ज करें';

  @override
  String get sharedUi_businessCategory => 'व्यवसाय श्रेणी';

  @override
  String get sharedUi_baseLocation => 'आधार स्थान';

  @override
  String get sharedUi_selectYourBaseLocation => 'अपना आधार स्थान चुनें';

  @override
  String get sharedUi_vehicle => 'वाहन';

  @override
  String get sharedUi_capacityChecksNote =>
      'क्षमता जांच इन आंकड़ों का उपयोग करती है';

  @override
  String get sharedUi_vehicleType => 'वाहन प्रकार';

  @override
  String sharedUi_vehicleTypeOption(String label, String capacityKg) {
    return '$label • $capacityKg kg';
  }

  @override
  String get sharedUi_registrationNumber => 'पंजीकरण नंबर';

  @override
  String get sharedUi_registrationHint => 'KA 05 MN 4821';

  @override
  String get sharedUi_enterRegistrationNumber => 'पंजीकरण नंबर दर्ज करें';

  @override
  String get sharedUi_capacityKg => 'क्षमता (kg)';

  @override
  String get sharedUi_enterCapacityKg => 'kg में क्षमता दर्ज करें';

  @override
  String get sharedUi_enterValidCapacityKg => 'मान्य kg क्षमता दर्ज करें';

  @override
  String get sharedUi_capacityM3 => 'क्षमता (m³)';

  @override
  String get sharedUi_enterCapacityM3 => 'm³ में क्षमता दर्ज करें';

  @override
  String get sharedUi_enterValidCapacityM3 => 'मान्य m³ क्षमता दर्ज करें';

  @override
  String get sharedUi_fuelType => 'ईंधन प्रकार';

  @override
  String get sharedUi_fuelDiesel => 'डीज़ल';

  @override
  String get sharedUi_fuelPetrol => 'पेट्रोल';

  @override
  String get sharedUi_fuelCng => 'CNG';

  @override
  String get sharedUi_fuelElectric => 'इलेक्ट्रिक';

  @override
  String get sharedUi_cargoBodyDimensions => 'कार्गो बॉडी आयाम';

  @override
  String get sharedUi_dimensionsHint => '9 ft × 5.5 ft × 5 ft';

  @override
  String get sharedUi_enterBodyDimensions => 'बॉडी आयाम दर्ज करें';

  @override
  String get sharedUi_requesterProfileFooterNote =>
      'आपके इनिशियल और व्यवसाय का नाम अपने आप दोबारा गणना किए जाते हैं। मौजूदा अनुरोध अपने मूल कार्गो विवरण रखते हैं।';

  @override
  String get sharedUi_porterProfileFooterNote =>
      'वाहन क्षमता बदलाव भविष्य की ऑप्टिमाइज़र रन में दिखेंगे। मौजूदा यात्राएँ अपनी दर्ज क्षमता रखती हैं।';

  @override
  String get sharedUi_saving => 'सेव हो रहा है…';

  @override
  String get sharedUi_saveChanges => 'बदलाव सेव करें';

  @override
  String get sharedUi_cancel => 'रद्द करें';

  @override
  String get sharedUi_notificationsAll => 'सभी';

  @override
  String get sharedUi_notificationsUnread => 'अपठित';

  @override
  String get sharedUi_porterNotifications => 'पोर्टर सूचनाएँ';

  @override
  String get sharedUi_requesterNotifications => 'अनुरोधकर्ता सूचनाएँ';

  @override
  String get sharedUi_markAllRead => 'सभी पढ़ा हुआ चिह्नित करें';

  @override
  String get sharedUi_allAlertsMarkedAsRead =>
      'सभी अलर्ट पढ़े हुए चिह्नित कर दिए गए।';

  @override
  String get sharedUi_porterAlertsMarkedAsRead =>
      'सभी पोर्टर अलर्ट पढ़े हुए चिह्नित कर दिए गए।';

  @override
  String get sharedUi_requesterAlertsMarkedAsRead =>
      'सभी अनुरोधकर्ता अलर्ट पढ़े हुए चिह्नित कर दिए गए।';

  @override
  String get sharedUi_notificationsRefreshed => 'सूचनाएँ रीफ़्रेश हो गईं।';

  @override
  String get sharedUi_porterWorkspace => 'पोर्टर वर्कस्पेस';

  @override
  String get sharedUi_requesterWorkspace => 'अनुरोधकर्ता वर्कस्पेस';

  @override
  String get sharedUi_notifications => 'सूचनाएँ';

  @override
  String get sharedUi_allCaughtUp => 'आप पूरी तरह अपडेट हैं।';

  @override
  String sharedUi_unreadUpdates(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'आपकी गतिविधि में $count अपठित अपडेट हैं।',
      one: 'आपकी गतिविधि में $count अपठित अपडेट है।',
    );
    return '$_temp0';
  }

  @override
  String get sharedUi_markAll => 'सभी चिह्नित करें';

  @override
  String sharedUi_allCount(int count) {
    return 'सभी ($count)';
  }

  @override
  String sharedUi_unreadCount(int count) {
    return 'अपठित ($count)';
  }

  @override
  String get sharedUi_porter => 'पोर्टर';

  @override
  String get sharedUi_requester => 'अनुरोधकर्ता';

  @override
  String get sharedUi_noNewNotifications => 'कोई नई सूचना नहीं';

  @override
  String get sharedUi_nothingInThisFilter => 'इस फ़िल्टर में कुछ नहीं';

  @override
  String get sharedUi_noNotificationsMessage =>
      'मैचिंग, पूलिंग, रूट और भुगतान अपडेट उपयोग करते समय यहाँ दिखेंगे।';

  @override
  String get sharedUi_filterReadMessage =>
      'पहले पढ़ी हुई सूचनाएँ देखने के लिए वापस सभी पर जाएँ।';

  @override
  String get sharedUi_showAll => 'सभी दिखाएँ';

  @override
  String get sharedUi_demoNotificationsNote =>
      'सूचनाएँ रिपॉज़िटरी द्वारा स्थानीय रूप से बनाई जाती हैं। कोई पुश सेवा जुड़ी नहीं है।';

  @override
  String get sharedUi_tapToOpen => 'खोलने के लिए टैप करें';

  @override
  String get sharedUi_read => 'पढ़ा हुआ';

  @override
  String get sharedUi_shared => 'साझा';

  @override
  String get sharedUi_perishable => 'जल्दी खराब होता है';

  @override
  String sharedUi_sharedEstimateSave(String amount) {
    return 'साझा अनुमान • $amount बचत';
  }

  @override
  String get sharedUi_illustrativeEstimate => 'उदाहरणात्मक अनुमान';

  @override
  String sharedUi_cargoCount(int count) {
    return '$count कार्गो';
  }

  @override
  String sharedUi_distanceKm(String distance) {
    return '$distance km';
  }

  @override
  String get sharedUi_completedEarningsIllustrative =>
      'पूर्ण कमाई • उदाहरणात्मक';

  @override
  String get sharedUi_expectedEarningsIllustrative =>
      'अपेक्षित कमाई • उदाहरणात्मक';

  @override
  String get sharedUi_reoptimisationAvailable => 'री-ऑप्टिमाइज़ेशन उपलब्ध';

  @override
  String get sharedUi_cargoChangedMessage =>
      'कार्गो बदल गया है। बाकी स्टॉप के लिए सेल्फ-हीलिंग रूट तैयार है।';

  @override
  String sharedUi_kgFree(String kg) {
    return '$kg kg खाली';
  }

  @override
  String sharedUi_minAway(int minutes) {
    return '$minutes मिनट दूर';
  }

  @override
  String sharedUi_tripsCount(int count) {
    return '$count यात्राएँ';
  }

  @override
  String sharedUi_yearsCount(int count) {
    return '$count वर्ष';
  }

  @override
  String sharedUi_ratingTripsExperience(int trips, int years) {
    return '• $trips यात्राएँ • $years वर्ष';
  }

  @override
  String sharedUi_durationMinutes(int minutes) {
    return '$minutes मिनट';
  }

  @override
  String sharedUi_durationHours(int hours) {
    return '$hoursघं';
  }

  @override
  String sharedUi_durationHoursMinutes(int hours, int minutes) {
    return '$hoursघं $minutesमि';
  }

  @override
  String get sharedUi_illustrativeMap => 'उदाहरणात्मक मानचित्र';

  @override
  String get sharedUi_start => 'शुरू';

  @override
  String get sharedUi_pickup => 'पिकअप';

  @override
  String get sharedUi_delivery => 'डिलीवरी';

  @override
  String get sharedUi_end => 'अंत';

  @override
  String get sharedUi_blocked => 'अवरुद्ध';

  @override
  String get reqDetail_aboutSimulationMessage =>
      'यह स्क्रीन मार्ग पर लाइव ट्रिप की प्रगति और अनुमानित आगमन समय दिखाती है।';

  @override
  String get reqDetail_aboutSimulationTitle => 'लाइव ट्रैकिंग के बारे में';

  @override
  String get reqDetail_allTransporters => 'सभी ड्राइवर';

  @override
  String get reqDetail_arrivedAtDestination => 'गंतव्य पर पहुंच गया';

  @override
  String reqDetail_arrivedDetails(String destination, String time) {
    return '$destination पर $time बजे पहुंचा';
  }

  @override
  String reqDetail_arrivingIn(String duration) {
    return '$duration में पहुंचेगा';
  }

  @override
  String get reqDetail_assign => 'नियुक्त करें';

  @override
  String reqDetail_assignFailed(String driver, String error) {
    return '$driver को नियुक्त नहीं किया जा सका: $error';
  }

  @override
  String reqDetail_assignPorterConfirmMessage(
    String vehicleType,
    String regNumber,
    String requestId,
  ) {
    return 'क्या $vehicleType ($regNumber) को अनुरोध $requestId के लिए नियुक्त करें?';
  }

  @override
  String reqDetail_assignPorterQuestion(String driver) {
    return 'क्या $driver को नियुक्त करें?';
  }

  @override
  String reqDetail_assignPorterTitle(String driver) {
    return '$driver';
  }

  @override
  String get reqDetail_assignToLoad => 'लोड के लिए नियुक्त करें';

  @override
  String get reqDetail_assignTransporter => 'ड्राइवर नियुक्त करें';

  @override
  String get reqDetail_available => 'उपलब्ध';

  @override
  String get reqDetail_availableToJoin => 'साझा करने के लिए उपलब्ध';

  @override
  String get reqDetail_bodyType => 'वाहन का प्रकार';

  @override
  String get reqDetail_callDriver => 'ड्राइवर को कॉल करें';

  @override
  String get reqDetail_callSimulatedMessage =>
      'इस ड्राइवर का फ़ोन नंबर अभी उपलब्ध नहीं है।';

  @override
  String get reqDetail_callTransporterTitle => 'ड्राइवर को कॉल करें';

  @override
  String get reqDetail_cancelDialogMessage =>
      'क्या आप वाकई इस अनुरोध को रद्द करना चाहते हैं? इसे वापस नहीं लिया जा सकता।';

  @override
  String reqDetail_cancelDialogTitle(String requestId) {
    return 'अनुरोध $requestId रद्द करें?';
  }

  @override
  String reqDetail_cancelFailed(String error) {
    return 'अनुरोध रद्द नहीं किया जा सका: $error';
  }

  @override
  String get reqDetail_cancelRequest => 'अनुरोध रद्द करें';

  @override
  String get reqDetail_cancelledBannerMessage =>
      'यह अनुरोध रद्द कर दिया गया है और अब सक्रिय नहीं है।';

  @override
  String get reqDetail_cancelledBannerTitle => 'अनुरोध रद्द';

  @override
  String get reqDetail_cancelledByRequester => 'भेजने वाले ने रद्द किया';

  @override
  String reqDetail_capacitySummary(String weightKg, String volumeM3) {
    return '$weightKg किग्रा खाली • $volumeM3 m³';
  }

  @override
  String get reqDetail_cargoAccepted => 'सामान स्वीकार किया गया';

  @override
  String get reqDetail_cargoDetails => 'सामान का विवरण';

  @override
  String get reqDetail_checkpoints => 'चेकपॉइंट्स';

  @override
  String get reqDetail_chooseOpenRequest => 'एक खुला अनुरोध चुनें';

  @override
  String get reqDetail_closed => 'बंद';

  @override
  String get reqDetail_closedRequestMessage =>
      'यह अनुरोध पहले ही बंद या पूरा हो चुका है।';

  @override
  String reqDetail_copiedToClipboard(String requestId) {
    return '$requestId क्लिपबोर्ड पर कॉपी किया गया';
  }

  @override
  String get reqDetail_copyRequestId => 'अनुरोध ID कॉपी करें';

  @override
  String get reqDetail_currentLocation => 'वर्तमान स्थान';

  @override
  String get reqDetail_delivered => 'डिलीवर हो गया';

  @override
  String get reqDetail_deliveredBannerMessage =>
      'आपका सामान सुरक्षित रूप से पहुंचा दिया गया है।';

  @override
  String reqDetail_deliveredTo(String destination) {
    return '$destination पर डिलीवर किया गया';
  }

  @override
  String get reqDetail_deliveryDeadline => 'डिलीवरी की तारीख';

  @override
  String reqDetail_demoTripReached(String town) {
    return '$town पहुंचा';
  }

  @override
  String get reqDetail_destination => 'उतारने का स्थान';

  @override
  String get reqDetail_details => 'विवरण';

  @override
  String reqDetail_due(String deadline) {
    return 'नियत तिथि $deadline';
  }

  @override
  String get reqDetail_editRequest => 'अनुरोध संपादित करें';

  @override
  String reqDetail_etaDetails(String time, String km) {
    return 'अनुमानित समय $time ($km किमी बाकी)';
  }

  @override
  String get reqDetail_experience => 'अनुभव';

  @override
  String get reqDetail_exploreLoads => 'साझा लोड और ड्राइवर';

  @override
  String get reqDetail_exploreSubtitle =>
      'पैसे बचाने के लिए ट्रक साझा करें या ड्राइवर चुनें।';

  @override
  String get reqDetail_findTransporters => 'ड्राइवर खोजें';

  @override
  String get reqDetail_fitsTonPlus => '1+ टन क्षमता';

  @override
  String get reqDetail_freeCapacity => 'खाली जगह';

  @override
  String get reqDetail_goods => 'सामान';

  @override
  String get reqDetail_goodsType => 'सामान का प्रकार';

  @override
  String get reqDetail_illustrativeEstimate => 'अनुमानित कीमत';

  @override
  String get reqDetail_issueCannotReachDriver =>
      'ड्राइवर से संपर्क नहीं हो पा रहा है';

  @override
  String get reqDetail_issueCargoDamaged => 'सामान क्षतिग्रस्त हुआ है';

  @override
  String get reqDetail_issueDriverDelayed => 'ड्राइवर देरी से आ रहा है';

  @override
  String reqDetail_issueNoted(String issue, String requestId) {
    return '$requestId के लिए समस्या दर्ज की गई ($issue)';
  }

  @override
  String get reqDetail_issueOffRoute => 'ड्राइवर तय मार्ग से हट गया है';

  @override
  String get reqDetail_issueOther => 'अन्य समस्या';

  @override
  String get reqDetail_joinPool => 'ट्रक साझा करें';

  @override
  String reqDetail_joinPoolMessage(String pickup, String destination) {
    return 'क्या $pickup से $destination तक ट्रक साझा करने का अनुरोध करें?';
  }

  @override
  String get reqDetail_joinPoolQuestion => 'क्या यह ट्रक साझा करें?';

  @override
  String get reqDetail_keepRequest => 'अनुरोध रखें';

  @override
  String get reqDetail_live => 'लाइव';

  @override
  String get reqDetail_liveDataMessage =>
      'सर्वर से लाइव लोड और ड्राइवर दिखाए जा रहे हैं।';

  @override
  String get reqDetail_liveDataTitle => 'लाइव डेटा';

  @override
  String get reqDetail_liveTracking => 'लाइव ट्रैकिंग';

  @override
  String get reqDetail_marketplace => 'उपलब्ध ड्राइवर';

  @override
  String get reqDetail_movingAlongCorridor => 'तय मार्ग पर चल रहा है';

  @override
  String get reqDetail_next => 'अगला';

  @override
  String reqDetail_noPooledMatch(String query) {
    return '\"$query\" से मेल खाने वाला कोई साझा ट्रक नहीं मिला';
  }

  @override
  String get reqDetail_noSharedLoadsMessage =>
      'अपने रास्ते जाने वाले ट्रकों के लिए बाद में जांचें।';

  @override
  String get reqDetail_noSharedLoadsTitle => 'अभी कोई साझा ट्रक नहीं';

  @override
  String get reqDetail_noTransportersMatchMessage =>
      'फ़िल्टर या खोज शब्द हटाकर देखें।';

  @override
  String get reqDetail_noTransportersMatchTitle => 'कोई ड्राइवर नहीं मिला';

  @override
  String get reqDetail_notes => 'नोट्स';

  @override
  String get reqDetail_onTrip => 'यात्रा पर';

  @override
  String get reqDetail_open => 'खुला';

  @override
  String get reqDetail_partLoadOnly => 'आंशिक लोड';

  @override
  String get reqDetail_pending => 'बाकी है';

  @override
  String reqDetail_pendingDeadline(String deadline) {
    return '$deadline तक अपेक्षित';
  }

  @override
  String get reqDetail_perishable => 'जल्दी खराब होता है';

  @override
  String get reqDetail_pickup => 'पिकअप';

  @override
  String get reqDetail_pickupAndDelivery => 'पिकअप और डिलीवरी';

  @override
  String reqDetail_pickupSimulated(String pickup) {
    return '$pickup से उठाया गया';
  }

  @override
  String get reqDetail_pickupTime => 'पिकअप का समय';

  @override
  String reqDetail_pooledLoadsCount(String count) {
    return '$count साझा';
  }

  @override
  String get reqDetail_poolingUnsupported =>
      'इस लोड के लिए साझा करना अभी उपलब्ध नहीं है।';

  @override
  String reqDetail_porterAssigned(String driver, String requestId) {
    return '$requestId के लिए $driver को नियुक्त किया गया';
  }

  @override
  String get reqDetail_porterProfilesApi =>
      'ड्राइवर प्रोफ़ाइल सर्वर से लोड की गई हैं।';

  @override
  String get reqDetail_porterProfilesApiShort => 'लाइव ड्राइवर सूची';

  @override
  String get reqDetail_postRequestFirst =>
      'ड्राइवर नियुक्त करने के लिए पहले लोड अनुरोध पोस्ट करें।';

  @override
  String reqDetail_postedBy(String shipper, String time) {
    return '$shipper द्वारा पोस्ट किया गया • $time';
  }

  @override
  String get reqDetail_priceBreakdown => 'कीमत का विवरण';

  @override
  String get reqDetail_priceEstimate => 'अनुमानित कीमत';

  @override
  String reqDetail_progressPercent(String percent) {
    return '$percent% पूरा हुआ';
  }

  @override
  String reqDetail_proofOfDeliveryMessage(String requestId) {
    return 'अनुरोध $requestId की डिलीवरी की पुष्टि हो गई है।';
  }

  @override
  String get reqDetail_proofOfDeliveryTitle => 'डिलीवरी रसीद';

  @override
  String get reqDetail_rating => 'रेटिंग';

  @override
  String get reqDetail_recently => 'हाल ही में';

  @override
  String get reqDetail_replaySimulation => 'ट्रैकिंग रीफ़्रेश करें';

  @override
  String get reqDetail_reportAnIssue => 'समस्या की रिपोर्ट करें';

  @override
  String get reqDetail_reportIssue => 'समस्या रिपोर्ट करें';

  @override
  String get reqDetail_reportIssueDemoMessage =>
      'हमें बताने के लिए नीचे दी गई समस्या चुनें।';

  @override
  String get reqDetail_requestActions => 'कार्रवाई';

  @override
  String get reqDetail_requestCancelled => 'अनुरोध रद्द किया गया';

  @override
  String get reqDetail_requestDetails => 'अनुरोध विवरण';

  @override
  String get reqDetail_requestNotFoundMessage => 'यह अनुरोध नहीं मिल सका।';

  @override
  String get reqDetail_requestNotFoundTitle => 'अनुरोध नहीं मिला';

  @override
  String get reqDetail_route => 'मार्ग';

  @override
  String reqDetail_routeWeightSummary(
    String pickup,
    String destination,
    String weightKg,
  ) {
    return '$pickup → $destination • $weightKg किग्रा';
  }

  @override
  String get reqDetail_searchHint => 'शहर या ड्राइवर खोजें';

  @override
  String get reqDetail_shareLink => 'ट्रैकिंग साझा करें';

  @override
  String get reqDetail_shareTruckMessage =>
      'पैसे बचाने के लिए एक ही रास्ते के अन्य लोड के साथ ट्रक की जगह साझा करें।';

  @override
  String get reqDetail_shareTruckTitle => 'ट्रक साझा करें';

  @override
  String get reqDetail_shipmentCancelled => 'अनुरोध रद्द';

  @override
  String get reqDetail_shipmentNotFoundTitle => 'अनुरोध नहीं मिला';

  @override
  String get reqDetail_shipmentNotTrackable =>
      'ड्राइवर नियुक्त होने के बाद ट्रैकिंग शुरू होती है।';

  @override
  String get reqDetail_shipmentTimeline => 'ट्रिप की प्रगति';

  @override
  String get reqDetail_simulated => 'लाइव';

  @override
  String get reqDetail_simulatedArrival => 'अनुमानित आगमन';

  @override
  String get reqDetail_simulatedLiveTrip => 'ट्रिप चल रही है';

  @override
  String reqDetail_simulatedProofGenerated(String town) {
    return '$town पर डिलीवर किया गया';
  }

  @override
  String get reqDetail_simulationRunning => 'ट्रैकिंग सक्रिय है';

  @override
  String get reqDetail_thousandKgFree => '1000+ किग्रा खाली';

  @override
  String get reqDetail_timelineBeingTransported => 'आपका सामान रास्ते में है।';

  @override
  String get reqDetail_timelineCargoInTransit => 'रास्ते में है';

  @override
  String get reqDetail_timelineCargoPickedUp => 'सामान उठा लिया गया है';

  @override
  String get reqDetail_timelineInTransit => 'रास्ते में';

  @override
  String get reqDetail_timelinePickupScheduled => 'पिकअप तय हो गया है';

  @override
  String get reqDetail_timelineRequestPublished => 'अनुरोध पोस्ट किया गया';

  @override
  String get reqDetail_timelineShipperPosted => 'आपका लोड अनुरोध लाइव है।';

  @override
  String get reqDetail_timelineTransportedSuccessfully =>
      'सुरक्षित रूप से पहुंचाया गया।';

  @override
  String get reqDetail_timelineTransporterAssigned => 'ड्राइवर नियुक्त';

  @override
  String get reqDetail_timelineTransporterMatched =>
      'एक ड्राइवर ने आपका लोड स्वीकार किया है।';

  @override
  String get reqDetail_timelineVisibleToPorters =>
      'आस-पास के ड्राइवर आपका लोड देख सकते हैं।';

  @override
  String get reqDetail_timelineWaitingForTransporter => 'ड्राइवर का इंतज़ार';

  @override
  String get reqDetail_trackShipment => 'लोड ट्रैक करें';

  @override
  String get reqDetail_trackingLinkCopied => 'ट्रैकिंग विवरण कॉपी किया गया';

  @override
  String reqDetail_trackingLinkFor(String requestId) {
    return '$requestId के लिए ट्रैकिंग लिंक';
  }

  @override
  String reqDetail_transportersCount(String count) {
    return '$count ड्राइवर';
  }

  @override
  String get reqDetail_tripDetails => 'ट्रिप का विवरण';

  @override
  String get reqDetail_tripsDone => 'पूरी हुई ट्रिप्स';

  @override
  String get reqDetail_understandWeightEstimate =>
      'देखें कि कीमत की गणना कैसे की जाती है';

  @override
  String get reqDetail_urgency => 'तात्कालिकता';

  @override
  String get reqDetail_usualCorridors => 'सामान्य मार्ग';

  @override
  String get reqDetail_vehiclePreference => 'वाहन';

  @override
  String get reqDetail_viewProfile => 'प्रोफ़ाइल देखें';

  @override
  String get reqDetail_viewReceipt => 'रसीद देखें';

  @override
  String reqDetail_waitingForPickup(String pickup) {
    return '$pickup पर पिकअप का इंतज़ार';
  }

  @override
  String get reqDetail_weight => 'वज़न';

  @override
  String reqDetail_weightKg(String weightKg) {
    return '$weightKg किग्रा';
  }

  @override
  String get reqDetail_within30Min => '30 मिनट में';

  @override
  String reqDetail_years(String years) {
    return '$years वर्ष';
  }

  @override
  String get opt_title => 'मार्ग योजना';

  @override
  String get opt_notConnected =>
      'स्वचालित मार्ग योजना अभी लाइव रूटिंग सेवा से जुड़ी नहीं है।';

  @override
  String get opt_browseLoads => 'लाइव लोड देखें';

  @override
  String get dev_title => 'मार्ग चेतावनी';

  @override
  String get dev_headerTitle => 'मार्ग चेतावनी';

  @override
  String get dev_tripNotFound => 'ट्रिप नहीं मिली';

  @override
  String get dev_tripNotFoundMsg =>
      'मार्ग चेतावनी के लिए सक्रिय ट्रिप की आवश्यकता है। चुनने के लिए ट्रिप्स पर वापस जाएं।';

  @override
  String get dev_tripDetails => 'ट्रिप का विवरण';

  @override
  String get dev_offRouteHeading => 'आप तय मार्ग से बाहर हैं';

  @override
  String dev_detectedDetails(String time, String tripId) {
    return '$time बजे अपडेट • $tripId';
  }

  @override
  String get dev_assignedDriver => 'आपकी ट्रिप';

  @override
  String dev_tripStatusLine(String tripId, String status) {
    return '$tripId • $status';
  }

  @override
  String get dev_reportedReason => 'आपने मार्ग क्यों छोड़ा?';

  @override
  String get dev_reasonSubtitle => 'कारण चुनें ताकि भेजने वाले को पता रहे।';

  @override
  String get dev_reasonTraffic => 'ट्रैफ़िक';

  @override
  String get dev_reasonRoadClosure => 'सड़क बंद';

  @override
  String get dev_reasonDriverError => 'गलत मोड़';

  @override
  String get dev_reasonUnknown => 'अन्य';

  @override
  String get dev_infoMessage =>
      'आप तय मार्ग पर लौट सकते हैं या नया मार्ग चुन सकते हैं। नया मार्ग चुनने से आपकी ट्रिप की अनुमानित दूरी और समय अपडेट हो जाता है।';

  @override
  String get dev_instructReturn => 'तय मार्ग पर लौटें';

  @override
  String get dev_recordingDetour => 'नया मार्ग सहेजा जा रहा है...';

  @override
  String get dev_acceptDetour => 'नया मार्ग चुनें';

  @override
  String get dev_alertSent => 'भेजने वाले के साथ साझा करने के लिए तैयार।';

  @override
  String get dev_sendAlert => 'भेजने वाले को देरी की सूचना दें';

  @override
  String get dev_handledTitle => 'मार्ग अपडेट हो गया';

  @override
  String get dev_handledMessage =>
      'आपकी ट्रिप की अनुमानित दूरी और समय अपडेट हो गया है। नया प्लान देखने के लिए मार्ग व्यू खोलें।';

  @override
  String get dev_openRouteControl => 'मार्ग व्यू खोलें';

  @override
  String get dev_backToTrip => 'ट्रिप पर वापस जाएं';

  @override
  String dev_detourAccepted(String tripId) {
    return '$tripId के लिए नया मार्ग सहेजा गया।';
  }

  @override
  String dev_updateRouteFailed(String error) {
    return 'मार्ग अपडेट नहीं किया जा सका: $error';
  }

  @override
  String get dev_liveNavNotConnected =>
      'लाइव GPS नेविगेशन अभी जुड़ा नहीं है। सड़क संकेतों या मानचित्र का पालन करें।';

  @override
  String get dev_noLiveTrackingNote => 'लाइव GPS ट्रैकिंग अभी जुड़ी नहीं है।';

  @override
  String get findLoads_eyebrow => 'लोड बोर्ड';

  @override
  String get findLoads_title => 'लोड खोजें';

  @override
  String findLoads_availableCount(int filtered, int total) {
    return '$total में से $filtered उपलब्ध लोड';
  }

  @override
  String get findLoads_pausedTitle => 'आप रुके हुए हैं';

  @override
  String get findLoads_pausedMessage =>
      'मौजूदा ट्रिप जारी रहेंगी, लेकिन नए लोड नहीं सुझाए जाएंगे। प्रोफ़ाइल या होम में उपलब्धता फिर से चालू करें।';

  @override
  String get findLoads_searchHint => 'सामान या स्थान खोजें';

  @override
  String get findLoads_feedEmpty => 'अभी कोई लोड नहीं है';

  @override
  String get findLoads_noMatch => 'इन फ़िल्टर से कोई लोड मेल नहीं खाता';

  @override
  String get findLoads_feedEmptyMsg => 'नए लोड के लिए बाद में जांचें।';

  @override
  String get findLoads_noMatchMsg => 'अधिक लोड देखने के लिए खोज हटाएं।';

  @override
  String get findLoads_refreshBoard => 'लोड बोर्ड रीफ़्रेश करें';

  @override
  String get findLoads_clearFilters => 'फ़िल्टर हटाएं';

  @override
  String get findLoads_boardRefreshed => 'लोड बोर्ड रीफ़्रेश हो गया।';

  @override
  String get findLoads_hiddenSession => 'लोड अभी के लिए छिपा दिया गया।';

  @override
  String get findLoads_undo => 'वापस लें';

  @override
  String get findLoads_notForMe => 'मेरे लिए नहीं';

  @override
  String get trips_eyebrow => 'ड्राइवर कार्यक्षेत्र';

  @override
  String get trips_title => 'मेरी ट्रिप्स';

  @override
  String trips_summary(int active, int completed, int total) {
    return '$active सक्रिय • $completed पूर्ण • $total कुल';
  }

  @override
  String get trips_filterAll => 'सभी';

  @override
  String get trips_filterActive => 'सक्रिय';

  @override
  String get trips_filterCompleted => 'पूर्ण';

  @override
  String get trips_filterCancelled => 'रद्द';

  @override
  String get trips_refreshed => 'ट्रिप्स रीफ़्रेश हो गईं।';

  @override
  String get trips_noTripsYet => 'अभी कोई ट्रिप नहीं';

  @override
  String get trips_nothingInFilter => 'इस फ़िल्टर में कुछ नहीं';

  @override
  String get trips_acceptFirstLoad =>
      'अपनी पहली ट्रिप शुरू करने के लिए एक लोड स्वीकार करें।';

  @override
  String get trips_chooseAnotherFilter =>
      'ट्रिप्स देखने के लिए दूसरा फ़िल्टर चुनें।';

  @override
  String get trips_showAll => 'सभी दिखाएं';

  @override
  String get trips_combineLoadsNote =>
      'एक ही ट्रिप में अधिक कमाने के लिए एक ही रास्ते पर तीन लोड तक ले जाएं।';

  @override
  String get trips_planRoute => 'मार्ग योजना';

  @override
  String get trips_statusProposed => 'प्रस्तावित';

  @override
  String get trips_statusAccepted => 'स्वीकृत';

  @override
  String get trips_statusInProgress => 'रास्ते में';

  @override
  String get trips_statusCompleted => 'पूर्ण';

  @override
  String get trips_statusCancelled => 'रद्द';

  @override
  String tripDetail_selfHealUnavailable(String error) {
    return 'मार्ग अपडेट उपलब्ध नहीं है: $error';
  }

  @override
  String get tripDetail_cannotReoptimise =>
      'इस ट्रिप का क्रम बदला नहीं जा सकता।';

  @override
  String tripDetail_stopsResequenced(String duration) {
    return 'शेष स्टॉप अपडेट किए गए • कुल $duration।';
  }

  @override
  String tripDetail_cancelConfirmTitle(String tripId) {
    return '$tripId रद्द करें?';
  }

  @override
  String get tripDetail_cancelConfirmMessage =>
      'ट्रिप रुक जाएगी और इसके लोड खुले लोड बोर्ड पर वापस आ जाएंगे।';

  @override
  String get tripDetail_cancelTrip => 'ट्रिप रद्द करें';

  @override
  String get tripDetail_keepTrip => 'ट्रिप रखें';

  @override
  String get tripDetail_tripCancelled => 'ट्रिप रद्द कर दी गई।';

  @override
  String tripDetail_cancelFailed(String error) {
    return 'ट्रिप रद्द नहीं की जा सकी: $error';
  }

  @override
  String get tripDetail_tripNotFoundMsg =>
      'यह ट्रिप नहीं मिल सकी। दूसरी चुनने के लिए ट्रिप्स पर वापस जाएं।';

  @override
  String get tripDetail_copyTripId => 'ट्रिप ID कॉपी करें';

  @override
  String tripDetail_copied(String tripId) {
    return '$tripId कॉपी किया गया।';
  }

  @override
  String get tripDetail_tripActions => 'ट्रिप कार्रवाई';

  @override
  String get tripDetail_routeControl => 'मार्ग नियंत्रण';

  @override
  String get tripDetail_reportRouteIssue => 'मार्ग परिवर्तन रिपोर्ट';

  @override
  String tripDetail_vehicleCargoSummary(
    String vehicle,
    String number,
    int count,
  ) {
    return '$vehicle • $number • $count सामान';
  }

  @override
  String get tripDetail_needsUpdateTitle => 'मार्ग अपडेट आवश्यक है';

  @override
  String get tripDetail_needsUpdateMessage =>
      'रद्द होने के बाद सामान बदल गया। पूरे हुए स्टॉप को स्थिर रखते हुए शेष स्टॉप अपडेट करें।';

  @override
  String get tripDetail_updateNow => 'अभी स्टॉप अपडेट करें';

  @override
  String get tripDetail_estimated => 'अनुमानित';

  @override
  String get tripDetail_distance => 'दूरी';

  @override
  String get tripDetail_cargo => 'सामान';

  @override
  String get tripDetail_vehicleFill => 'वाहन भराव';

  @override
  String get tripDetail_weightUsed => 'उपयोग किया गया वज़न';

  @override
  String tripDetail_weightCapacityHelper(int percent) {
    return 'वाहन क्षमता का $percent%';
  }

  @override
  String get tripDetail_volumeUsed => 'उपयोग की गई जगह';

  @override
  String tripDetail_volumeCapacityHelper(int percent) {
    return 'वाहन की जगह का $percent%';
  }

  @override
  String tripDetail_departureLine(String date, String duration) {
    return 'प्रस्थान $date • $duration';
  }

  @override
  String get tripDetail_stopSequence => 'स्टॉप क्रम';

  @override
  String get tripDetail_outboundTab => 'जाने की यात्रा';

  @override
  String get tripDetail_returnJourneyTab => 'आपकी वापसी यात्रा';

  @override
  String get tripDetail_returnJourneyEmpty =>
      'अभी कोई लाभदायक वापसी-लोड मार्ग उपलब्ध नहीं है।';

  @override
  String get tripDetail_returnJourneyOptional =>
      'यह वापसी मार्ग वैकल्पिक है। पूरी योजना स्वीकार करने के बाद ही लोड असाइन होंगे।';

  @override
  String get tripDetail_returnJourneyAdded =>
      'वापसी के लोड इस यात्रा में जोड़ दिए गए हैं।';

  @override
  String get tripDetail_returnJourneyAccept => 'वापसी यात्रा स्वीकार करें';

  @override
  String get tripDetail_returnJourneyProfit => 'अनुमानित वापसी लाभ';

  @override
  String get tripDetail_returnJourneyStops => 'अनुकूलित वापसी स्टॉप';

  @override
  String get tripDetail_pickupStop => 'पिकअप';

  @override
  String get tripDetail_deliveryStop => 'डिलीवरी';

  @override
  String get tripDetail_stopSequenceSubtitle => 'डिलीवरी से पहले पिकअप';

  @override
  String get tripDetail_scheduledStop => 'योजनाबद्ध स्टॉप';

  @override
  String get tripDetail_cargoOnTrip => 'इस ट्रिप पर सामान';

  @override
  String get tripDetail_cargoListSubtitle => 'इस ट्रिप से जुड़े लोड';

  @override
  String get tripDetail_noCargoAttached => 'कोई सामान नहीं जुड़ा';

  @override
  String get tripDetail_noCargoAttachedMsg =>
      'इस ट्रिप से जुड़े स्वीकृत लोड यहां दिखाई देंगे।';

  @override
  String get tripDetail_openRouteControl => 'मार्ग नियंत्रण खोलें';

  @override
  String get tripDetail_routeChange => 'मार्ग परिवर्तन';

  @override
  String get tripDetail_updateRemainingStops => 'शेष स्टॉप अपडेट करें';

  @override
  String get tripDetail_cancelThisTrip => 'यह ट्रिप रद्द करें';

  @override
  String get tripDetail_viewReturnLoads => 'वापसी लोड देखें';

  @override
  String get match_title => 'मेल खाने वाले ड्राइवर';

  @override
  String get match_notAvailable => 'यह अनुरोध अब मिलान के लिए उपलब्ध नहीं है।';

  @override
  String match_driversFit(int count) {
    return '$count ड्राइवर इस लोड के लिए उपयुक्त हैं';
  }

  @override
  String get match_driversFitMsg =>
      'जगह और पहुंचने का समय सर्वर से लाइव है। ड्राइवर नियुक्त करने पर दोनों स्क्रीन अपडेट हो जाती हैं।';

  @override
  String get match_nearbyDrivers => 'आस-पास के ड्राइवर';

  @override
  String match_shownCount(int count) {
    return '$count दिखाए गए';
  }

  @override
  String get match_bestOverall => 'सबसे अच्छा';

  @override
  String get match_fitsCapacity => 'पर्याप्त जगह';

  @override
  String get match_nearestFirst => 'सबसे नज़दीकी पहले';

  @override
  String get match_noDriverFits => 'अभी कोई ड्राइवर उपयुक्त नहीं';

  @override
  String match_noDriverFitsMsg(int weightKg) {
    return 'आस-पास का कोई भी वाहन अभी $weightKg किग्रा नहीं ले जा सकता। सबसे अच्छा विकल्प आज़माएं।';
  }

  @override
  String get match_showAllDrivers => 'सभी ड्राइवर दिखाएं';

  @override
  String get match_fitsLoad => 'इस लोड के लिए उपयुक्त';

  @override
  String get match_capacityShort => 'पर्याप्त जगह नहीं';

  @override
  String get match_estimatedValue => 'अनुमानित कीमत';

  @override
  String get match_tooSmall => 'बहुत छोटा';

  @override
  String get match_liveMatchingTitle => 'लाइव मिलान';

  @override
  String get match_liveMatchingMsg =>
      'रेटिंग और पहुंचने का समय आपको अपने लोड के लिए सही ड्राइवर चुनने में मदद करता है।';

  @override
  String get match_assigningDriver => 'ड्राइवर नियुक्त किया जा रहा है…';

  @override
  String get match_syncingDashboards => 'दोनों स्क्रीन अपडेट की जा रही हैं।';

  @override
  String get match_confirmAssignment => 'ड्राइवर की पुष्टि करें';

  @override
  String get js_title => 'यात्रा सेटअप';

  @override
  String js_enterField(String label) {
    return '$label दर्ज करें';
  }

  @override
  String js_enterValidField(String label) {
    return 'सही $label दर्ज करें';
  }

  @override
  String get js_chooseStartDest => 'शुरुआती और गंतव्य दोनों स्थान चुनें।';

  @override
  String get js_differentTowns => 'शुरुआती और गंतव्य शहर अलग होने चाहिए।';

  @override
  String js_couldNotSaveVehicle(String error) {
    return 'वाहन विवरण सहेजा नहीं जा सका: $error';
  }

  @override
  String js_journeySaved(int km) {
    return 'यात्रा सहेजी गई • $km किमी सीधी।';
  }

  @override
  String get js_formReset => 'यात्रा फ़ॉर्म रीसेट हो गया।';

  @override
  String get js_bannerTitle => 'यह योजना लोड मिलाने में मदद करती है';

  @override
  String get js_bannerMsg =>
      'ऑप्टिमाइज़र आपके शुरुआती स्थान, प्रस्थान समय और वाहन क्षमता के आधार पर व्यवहार्य मल्टी-लोड यात्राएँ सुझाता है।';

  @override
  String get js_routeSection => 'मार्ग';

  @override
  String get js_routeSubtitle =>
      'गंतव्य से यात्रा की समय-सीमा का अनुमान लगाया जाता है';

  @override
  String get js_startLocation => 'शुरुआती स्थान';

  @override
  String get js_selectStart => 'शुरुआती स्थान चुनें';

  @override
  String get js_destination => 'गंतव्य';

  @override
  String get js_selectDest => 'गंतव्य चुनें';

  @override
  String js_kmDirect(int km) {
    return '$km किमी सीधा';
  }

  @override
  String get js_departureSection => 'प्रस्थान';

  @override
  String get js_departureSubtitle => 'पिकअप समय की जांच इस समय से की जाती है';

  @override
  String get js_departureDate => 'प्रस्थान की तारीख';

  @override
  String get js_departureTime => 'प्रस्थान का समय';

  @override
  String get js_vehicleSection => 'वाहन और सीमाएं';

  @override
  String get js_vehicleSubtitle =>
      'ट्रक की जगह और अतिरिक्त दूरी जांचने के लिए उपयोग किया जाता है';

  @override
  String get js_vehicleType => 'वाहन का प्रकार';

  @override
  String js_vehicleOption(String label, int kg) {
    return '$label • $kg किग्रा';
  }

  @override
  String get js_regNumber => 'पंजीकरण संख्या';

  @override
  String get js_enterRegNumber => 'पंजीकरण संख्या दर्ज करें';

  @override
  String get js_capacityKg => 'क्षमता (किग्रा)';

  @override
  String get js_capacityKgField => 'किग्रा में क्षमता';

  @override
  String get js_capacityM3 => 'जगह (m³)';

  @override
  String get js_capacityM3Field => 'm³ में जगह';

  @override
  String get js_fuelType => 'ईंधन का प्रकार';

  @override
  String get js_fuelDiesel => 'डीज़ल';

  @override
  String get js_fuelPetrol => 'पेट्रोल';

  @override
  String get js_fuelCng => 'सीएनजी';

  @override
  String get js_fuelElectric => 'इलेक्ट्रिक';

  @override
  String get js_maxDetour => 'अतिरिक्त दूरी सीमा';

  @override
  String js_kmLabel(int km) {
    return '$km किमी';
  }

  @override
  String get js_detourHelper =>
      'इस दूरी से अधिक जोड़ने वाले लोड छोड़ दिए जाते हैं।';

  @override
  String get js_routePref => 'मार्ग प्राथमिकता';

  @override
  String get js_prefFastest => 'सबसे तेज़ मार्ग';

  @override
  String get js_prefHighway => 'राजमार्ग पसंद';

  @override
  String get js_prefAvoidCity => 'शहर का केंद्र टालें';

  @override
  String get js_timeBudgetTitle => 'यात्रा समय सीमा';

  @override
  String get js_directDistance => 'सीधी सड़क दूरी';

  @override
  String get js_directEta => 'सीधा यात्रा समय';

  @override
  String get js_maxDuration => 'अधिकतम यात्रा समय';

  @override
  String get js_timeBudgetNote =>
      'अधिकतम यात्रा समय सीधे यात्रा समय का 1.5 गुना है।';

  @override
  String get js_saveNote =>
      'सहेजने पर ऑप्टिमाइज़र प्रस्तावित यात्राएँ दिखाता है। लोड केवल यात्रा स्वीकार करने के बाद बुक होते हैं।';

  @override
  String get js_saving => 'सहेजा जा रहा है…';

  @override
  String get js_findRoute => 'मार्ग सहेजें और लोड खोजें';

  @override
  String get js_saveOnly => 'केवल यात्रा सहेजें';

  @override
  String get js_resetForm => 'डिफ़ॉल्ट पर रीसेट करें';

  @override
  String get rc_title => 'मार्ग नियंत्रण';

  @override
  String get rc_dynamicTitle => 'मार्ग नियंत्रण';

  @override
  String get rc_tripNotFoundMsg =>
      'मार्ग नियंत्रण के लिए सक्रिय ट्रिप आवश्यक है।';

  @override
  String get rc_incidentRoadBlock => 'सड़क अवरोध';

  @override
  String get rc_incidentRoadBlockDesc =>
      'यदि आपके मार्ग की सड़क बंद है और वैकल्पिक रास्ता चाहिए तो इसे चुनें।';

  @override
  String get rc_incidentDriver => 'वाहन समस्या';

  @override
  String get rc_incidentDriverDesc =>
      'यदि आपके वाहन में कोई समस्या है और धीमा या सुरक्षित मार्ग चाहिए तो इसे चुनें।';

  @override
  String get rc_incidentBridge => 'पुल बंद';

  @override
  String get rc_incidentBridgeDesc =>
      'मार्ग पर एक पुल बंद है। वैकल्पिक मार्ग में तय समय से अधिक लग सकता है।';

  @override
  String get rc_rerouted => 'मार्ग बदला गया';

  @override
  String get rc_incident => 'समस्या';

  @override
  String get rc_monitoring => 'सक्रिय';

  @override
  String get rc_monitoringOn => 'मार्ग जांच';

  @override
  String get rc_monitoringDesc =>
      'देखें कि सड़क अवरोध, वाहन समस्या या बंद पुल आपकी अनुमानित दूरी और समय को कैसे बदलता है।';

  @override
  String get rc_checkIssue => 'मार्ग समस्या जांचें';

  @override
  String get rc_checkIssueSub => 'अपनी ट्रिप पर अनुमानित प्रभाव देखें';

  @override
  String rc_altSummary(String km, int min) {
    return 'अनुमानित +$km किमी • +$min मिनट वैकल्पिक मार्ग';
  }

  @override
  String get rc_openAlert => 'मार्ग चेतावनी खोलें';

  @override
  String rc_detected(String label) {
    return '$label की सूचना मिली';
  }

  @override
  String get rc_impactTitle => 'मार्ग बदलने पर प्रभाव';

  @override
  String get rc_duration => 'अवधि';

  @override
  String get rc_timeBudget => 'समय सीमा';

  @override
  String get rc_budgetFormula => '1.5x सीधा समय';

  @override
  String rc_altRouteLine(String start, String end) {
    return 'वैकल्पिक: $start → नेलमंगला → दोड्डबल्लापुर → $end।';
  }

  @override
  String get rc_noFeasibleRoute => 'कोई उपयुक्त मार्ग नहीं मिला';

  @override
  String rc_noFeasibleDesc(String newDur, String budgetDur) {
    return 'वैकल्पिक मार्ग में $newDur लगते हैं, जो $budgetDur की सीमा से अधिक है। वर्तमान मार्ग रखें और प्रभावित स्टॉप का समय बदलें।';
  }

  @override
  String get rc_keepCurrentRoute => 'वर्तमान मार्ग रखें';

  @override
  String get rc_keepCurrent => 'वर्तमान रखें';

  @override
  String get rc_applying => 'लागू हो रहा है…';

  @override
  String get rc_acceptAlt => 'नया मार्ग स्वीकार करें';

  @override
  String get rc_dashedLineNote =>
      'बिंदुदार रेखा प्रस्तावित वैकल्पिक मार्ग दिखाती है।';

  @override
  String get rc_confirmedTitle => 'नया मार्ग पुष्ट';

  @override
  String rc_confirmedMsg(String tripId, int km, String duration) {
    return '$tripId अब नए मार्ग का उपयोग करता है ($km किमी • $duration)।';
  }

  @override
  String rc_confirmedSnack(String km, int min) {
    return 'नया मार्ग पुष्ट • +$km किमी, +$min मिनट।';
  }

  @override
  String get rc_resetScenario => 'रीसेट करें';

  @override
  String get rc_deviationAlert => 'मार्ग चेतावनी';

  @override
  String get rc_backToDetails => 'ट्रिप विवरण पर वापस जाएं';

  @override
  String get rc_liveNotConnected =>
      'लाइव सड़क ट्रैफ़िक निगरानी अभी जुड़ी नहीं है।';

  @override
  String get postReqStep1Question => 'आप क्या भेज रहे हैं?';

  @override
  String get postReqStep2Question => 'कहां से, कहां तक?';

  @override
  String get postReqStep3Question => 'पिकअप कब करना है?';

  @override
  String get postReqReviewTitle => 'समीक्षा करें और भेजें';

  @override
  String postReqYouPay(String amount) {
    return 'आपका भुगतान $amount';
  }

  @override
  String get postReqSeeDetails => 'विवरण देखें';

  @override
  String get postReqMoreOptions => 'अधिक विकल्प';

  @override
  String get postReqMoreOptionsHint =>
      'जल्दी खराब होने वाला, वाहन, ट्रक साझा करना, नोट्स';

  @override
  String get postReqToday => 'आज';

  @override
  String get postReqTomorrow => 'कल';

  @override
  String get postReqPickDate => 'तारीख चुनें';

  @override
  String get postReqSwapLocations => 'स्थान बदलें';

  @override
  String get postReqSendRequest => 'अनुरोध भेजें';

  @override
  String get postReqDecreaseQty => 'कम करें';

  @override
  String get postReqIncreaseQty => 'बढ़ाएं';

  @override
  String get postReqCatVegetables => 'सब्ज़ियां';

  @override
  String get postReqCatFruits => 'फल';

  @override
  String get postReqCatGrain => 'अनाज';

  @override
  String get postReqCatDairy => 'दूध और डेयरी';

  @override
  String get postReqCatOther => 'अन्य';

  @override
  String get postReqItemNameOptional => 'सामान का नाम (वैकल्पिक)';

  @override
  String get postReqRoutePreview => 'मार्ग पूर्वावलोकन';

  @override
  String get phone_callDriver => 'ड्राइवर को कॉल करें';

  @override
  String get phone_callSender => 'भेजने वाले को कॉल करें';

  @override
  String get phone_shareWhatsApp => 'WhatsApp पर साझा करें';

  @override
  String get phone_couldNotCall => 'फ़ोन ऐप नहीं खुल सका।';

  @override
  String get phone_couldNotWhatsApp => 'WhatsApp नहीं खुल सका।';

  @override
  String phone_whatsappLoadMessage(
    String id,
    String goods,
    int weightKg,
    String pickup,
    String destination,
  ) {
    return 'RaahSetu लोड $id: $pickup से $destination तक $goods ($weightKg किग्रा)।';
  }

  @override
  String phone_whatsappTripMessage(
    String id,
    String start,
    String end,
    int km,
  ) {
    return 'RaahSetu ट्रिप $id: $start से $end ($km किमी)।';
  }

  @override
  String get postReqCatFlowers => 'फूल';

  @override
  String get postReqStep1Helper =>
      'चुनें कि आप क्या भेज रहे हैं और उसका वजन कितना है।';

  @override
  String get postReqStep2Helper => 'पिकअप और ड्रॉप के शहर चुनें।';

  @override
  String get postReqStep3Helper =>
      'पिकअप का दिन चुनें। जरूरत हो तो और विकल्प जोड़ें।';

  @override
  String get postReqReviewHelper =>
      'भेजने से पहले अपना किराया और यात्रा विवरण जांच लें।';

  @override
  String get postReqUnitKg => 'किलो';

  @override
  String get postReqUnitTonne => 'टन';

  @override
  String get postReqChipOneTonne => '1 टन';

  @override
  String get postReqSelectBothTowns =>
      'आगे बढ़ने के लिए पिकअप और ड्रॉप दोनों शहर चुनें।';

  @override
  String get postReqSuccessTitle => 'अनुरोध भेज दिया गया!';

  @override
  String get postReqSuccessSubtitle =>
      'पास के ड्राइवर अब आपका लोड देख सकते हैं और जवाब दे सकते हैं।';

  @override
  String get postReqTrackMyRequest => 'मेरा अनुरोध ट्रैक करें';

  @override
  String get postReqViewRequest => 'अनुरोध देखें';

  @override
  String get postReqTodaySubtitle => 'आज पिकअप के लिए तैयार';

  @override
  String get postReqTomorrowSubtitle => 'कल के लिए तय करें';

  @override
  String get postReqPickDateSubtitle => 'कोई दूसरा दिन चुनें';

  @override
  String get mapFrom => 'यहाँ से';

  @override
  String get mapTo => 'यहाँ तक';

  @override
  String mapDistanceAndTime(int km, String time) {
    return '$km किमी, लगभग $time';
  }

  @override
  String get mapApproxRoute => 'अनुमानित मार्ग दिखाया जा रहा है';

  @override
  String get mapRecenter => 'मानचित्र रीसेंटर करें';

  @override
  String get mapOsmAttribution => '© OpenStreetMap';

  @override
  String get mapTapTownHint =>
      'पिकअप और ड्रॉप चुनने के लिए मानचित्र या नीचे किसी शहर पर टैप करें।';

  @override
  String get errorNotFound =>
      'यह ट्रिप नहीं मिली। कृपया रीफ़्रेश करें और फिर से कोशिश करें।';

  @override
  String get errorConflict =>
      'यह ट्रिप अभी अपडेट नहीं हो सकती। इसकी स्थिति जांचें और फिर से कोशिश करें।';

  @override
  String get errorInvalidInput =>
      'कृपया दर्ज किए गए नंबर जांचें और फिर से कोशिश करें।';

  @override
  String get tripFallbackLabel => 'ट्रिप';

  @override
  String get tripDetail_tripIdLabel => 'ट्रिप ID';

  @override
  String dev_delayWhatsappMessage(String route, String reason) {
    return '$route के लिए RaahSetu अपडेट: $reason के कारण देरी हुई है।';
  }
}
