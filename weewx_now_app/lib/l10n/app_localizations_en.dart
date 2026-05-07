// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get addWeeWXStation => 'Add Station';

  @override
  String get weeWXStationUrl => 'Station web address';

  @override
  String get continuee => 'Continue';

  @override
  String get cancel => 'Cancel';

  @override
  String get close => 'Close';

  @override
  String get delete => 'Delete';

  @override
  String get checkStationUrl => 'Check web address';

  @override
  String get searchStation => 'Search for station';

  @override
  String get scanQrCode => 'scan QR code';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get unknownError => 'Unknown error';

  @override
  String get location => 'Location';

  @override
  String get webAddress => 'Web address';

  @override
  String get position => 'Position';

  @override
  String get operator => 'Operator';

  @override
  String get settings => 'Settings';

  @override
  String get language => 'Language';

  @override
  String get german => 'German';

  @override
  String get english => 'English';

  @override
  String get design => 'Design';

  @override
  String get dark => 'Dark';

  @override
  String get light => 'Light';

  @override
  String get automatic => 'Automatic';

  @override
  String get myStation => 'My station';

  @override
  String get myStations => 'My stations';

  @override
  String get deleteStationDialogHeader => 'Delete station?';

  @override
  String deleteStationDialogText(Object endpointname) {
    return 'Do you want to permanently delete the station \'$endpointname\'?';
  }

  @override
  String get addStationViaQrCodeDesc => 'I have the QR code of the station and would like to scan it now.';

  @override
  String get addStationVialviaUrlDesc => 'I have the web address of the station and would like to enter it manually.';

  @override
  String addStationCheckFailedDialogErrorOnCalling(Object url) {
    return 'Error calling $url';
  }

  @override
  String get addStationConfirmTitle => 'Confirm station';

  @override
  String get addStationConfirmUrlOK => 'The URL has been successfully verified.';

  @override
  String get addStationConfirmStationName => 'How should the station be named in your list?';

  @override
  String get addStationTitle => 'About the station';

  @override
  String get dioErrorTimeout => 'The connection timed out';

  @override
  String get dioErrorBadCertificate => 'Invalid certificate';

  @override
  String dioErrorBadResponse(Object statusCode, Object statusMessage) {
    return 'Serverresponse: $statusCode $statusMessage';
  }

  @override
  String get dioErrorConnectionError => 'The connection was aborted';

  @override
  String get dioErrorImpossible => 'Connection not possible. Please check the address and ensure that your device is connected to the internet.';

  @override
  String get timePeriodDay => 'Day';

  @override
  String get timePeriodWeek => 'Week';

  @override
  String get timePeriodMonth => 'Month';

  @override
  String get timePeriodYear => 'Year';
}
