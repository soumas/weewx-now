import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_de.dart';
import 'app_localizations_en.dart';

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
  AppLocalizations(String locale) : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate = _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates = <LocalizationsDelegate<dynamic>>[
    delegate,
    GlobalMaterialLocalizations.delegate,
    GlobalCupertinoLocalizations.delegate,
    GlobalWidgetsLocalizations.delegate,
  ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('de'),
    Locale('en')
  ];

  /// No description provided for @addWeeWXStation.
  ///
  /// In en, this message translates to:
  /// **'Add Station'**
  String get addWeeWXStation;

  /// No description provided for @weeWXStationUrl.
  ///
  /// In en, this message translates to:
  /// **'Station web address'**
  String get weeWXStationUrl;

  /// No description provided for @continuee.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continuee;

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @delete.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get delete;

  /// No description provided for @checkStationUrl.
  ///
  /// In en, this message translates to:
  /// **'Check web address'**
  String get checkStationUrl;

  /// No description provided for @searchStation.
  ///
  /// In en, this message translates to:
  /// **'Search for station'**
  String get searchStation;

  /// No description provided for @scanQrCode.
  ///
  /// In en, this message translates to:
  /// **'scan QR code'**
  String get scanQrCode;

  /// No description provided for @comingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon'**
  String get comingSoon;

  /// No description provided for @unknownError.
  ///
  /// In en, this message translates to:
  /// **'Unknown error'**
  String get unknownError;

  /// No description provided for @location.
  ///
  /// In en, this message translates to:
  /// **'Location'**
  String get location;

  /// No description provided for @webAddress.
  ///
  /// In en, this message translates to:
  /// **'Web address'**
  String get webAddress;

  /// No description provided for @position.
  ///
  /// In en, this message translates to:
  /// **'Position'**
  String get position;

  /// No description provided for @operator.
  ///
  /// In en, this message translates to:
  /// **'Operator'**
  String get operator;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @language.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get language;

  /// No description provided for @german.
  ///
  /// In en, this message translates to:
  /// **'German'**
  String get german;

  /// No description provided for @english.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get english;

  /// No description provided for @design.
  ///
  /// In en, this message translates to:
  /// **'Design'**
  String get design;

  /// No description provided for @dark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get dark;

  /// No description provided for @light.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get light;

  /// No description provided for @automatic.
  ///
  /// In en, this message translates to:
  /// **'Automatic'**
  String get automatic;

  /// No description provided for @myStation.
  ///
  /// In en, this message translates to:
  /// **'My station'**
  String get myStation;

  /// No description provided for @myStations.
  ///
  /// In en, this message translates to:
  /// **'My stations'**
  String get myStations;

  /// No description provided for @deleteStationDialogHeader.
  ///
  /// In en, this message translates to:
  /// **'Delete station?'**
  String get deleteStationDialogHeader;

  /// No description provided for @deleteStationDialogText.
  ///
  /// In en, this message translates to:
  /// **'Do you want to permanently delete the station \'{endpointname}\'?'**
  String deleteStationDialogText(Object endpointname);

  /// No description provided for @addStationViaQrCodeDesc.
  ///
  /// In en, this message translates to:
  /// **'I have the QR code of the station and would like to scan it now.'**
  String get addStationViaQrCodeDesc;

  /// No description provided for @addStationVialviaUrlDesc.
  ///
  /// In en, this message translates to:
  /// **'I have the web address of the station and would like to enter it manually.'**
  String get addStationVialviaUrlDesc;

  /// No description provided for @addStationCheckFailedDialogErrorOnCalling.
  ///
  /// In en, this message translates to:
  /// **'Error calling {url}'**
  String addStationCheckFailedDialogErrorOnCalling(Object url);

  /// No description provided for @addStationConfirmTitle.
  ///
  /// In en, this message translates to:
  /// **'Confirm station'**
  String get addStationConfirmTitle;

  /// No description provided for @addStationConfirmUrlOK.
  ///
  /// In en, this message translates to:
  /// **'The URL has been successfully verified.'**
  String get addStationConfirmUrlOK;

  /// No description provided for @addStationConfirmStationName.
  ///
  /// In en, this message translates to:
  /// **'How should the station be named in your list?'**
  String get addStationConfirmStationName;

  /// No description provided for @addStationTitle.
  ///
  /// In en, this message translates to:
  /// **'About the station'**
  String get addStationTitle;

  /// No description provided for @dioErrorTimeout.
  ///
  /// In en, this message translates to:
  /// **'The connection timed out'**
  String get dioErrorTimeout;

  /// No description provided for @dioErrorBadCertificate.
  ///
  /// In en, this message translates to:
  /// **'Invalid certificate'**
  String get dioErrorBadCertificate;

  /// No description provided for @dioErrorBadResponse.
  ///
  /// In en, this message translates to:
  /// **'Serverresponse: {statusCode} {statusMessage}'**
  String dioErrorBadResponse(Object statusCode, Object statusMessage);

  /// No description provided for @dioErrorConnectionError.
  ///
  /// In en, this message translates to:
  /// **'The connection was aborted'**
  String get dioErrorConnectionError;

  /// No description provided for @dioErrorImpossible.
  ///
  /// In en, this message translates to:
  /// **'Connection not possible. Please check the address and ensure that your device is connected to the internet.'**
  String get dioErrorImpossible;

  /// No description provided for @timePeriodDay.
  ///
  /// In en, this message translates to:
  /// **'Day'**
  String get timePeriodDay;

  /// No description provided for @timePeriodWeek.
  ///
  /// In en, this message translates to:
  /// **'Week'**
  String get timePeriodWeek;

  /// No description provided for @timePeriodMonth.
  ///
  /// In en, this message translates to:
  /// **'Month'**
  String get timePeriodMonth;

  /// No description provided for @timePeriodYear.
  ///
  /// In en, this message translates to:
  /// **'Year'**
  String get timePeriodYear;
}

class _AppLocalizationsDelegate extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) => <String>['de', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {


  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'de': return AppLocalizationsDe();
    case 'en': return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.'
  );
}
