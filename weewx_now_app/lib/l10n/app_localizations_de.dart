// ignore: unused_import
import 'package:intl/intl.dart' as intl;
import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for German (`de`).
class AppLocalizationsDe extends AppLocalizations {
  AppLocalizationsDe([String locale = 'de']) : super(locale);

  @override
  String get addWeeWXStation => 'Station hinzufügen';

  @override
  String get weeWXStationUrl => 'Station Internetadresse';

  @override
  String get continuee => 'Weiter';

  @override
  String get cancel => 'Abbrechen';

  @override
  String get close => 'Schließen';

  @override
  String get delete => 'Löschen';

  @override
  String get checkStationUrl => 'Internetadresse prüfen';

  @override
  String get searchStation => 'Station suchen';

  @override
  String get scanQrCode => 'QR Code scannen';

  @override
  String get comingSoon => 'Coming soon';

  @override
  String get unknownError => 'Unbekannter Fehler';

  @override
  String get location => 'Standort';

  @override
  String get webAddress => 'Internetadresse';

  @override
  String get position => 'Position';

  @override
  String get operator => 'Betreiber';

  @override
  String get settings => 'Einstellungen';

  @override
  String get language => 'Sprache';

  @override
  String get german => 'Deutsch';

  @override
  String get english => 'Englisch';

  @override
  String get design => 'Design';

  @override
  String get dark => 'Dunkel';

  @override
  String get light => 'Hell';

  @override
  String get automatic => 'Automatisch';

  @override
  String get myStation => 'Meine Station';

  @override
  String get myStations => 'Meine Stationen';

  @override
  String get deleteStationDialogHeader => 'Station löschen?';

  @override
  String deleteStationDialogText(Object endpointname) {
    return 'Möchten Sie die Station \'$endpointname\' endgültig löschen?';
  }

  @override
  String get addStationViaQrCodeDesc => 'Ich habe den QR Code der Station und möchte ihn jetzt scannen.';

  @override
  String get addStationVialviaUrlDesc => 'Ich habe die Internetadresse der Station und möchte sie manuell eingeben.';

  @override
  String addStationCheckFailedDialogErrorOnCalling(Object url) {
    return 'Fehler beim Aufruf von $url';
  }

  @override
  String get addStationConfirmTitle => 'Station bestätigen';

  @override
  String get addStationConfirmUrlOK => 'Die URL wurde erfolgreich geprüft';

  @override
  String get addStationConfirmStationName => 'Wie soll die Station in Ihrer Liste heißen?';

  @override
  String get addStationTitle => 'Über die Station';

  @override
  String get dioErrorTimeout => 'Das Zeitlimit für den Verbindungsaufbau ist abgelaufen.';

  @override
  String get dioErrorBadCertificate => 'Ungültiges Zertifikat';

  @override
  String dioErrorBadResponse(Object statusCode, Object statusMessage) {
    return 'Serverantwort: $statusCode $statusMessage';
  }

  @override
  String get dioErrorConnectionError => 'Der Verbindungsaufbau wurde abgebrochen.';

  @override
  String get dioErrorImpossible => 'Verbindung nicht möglich. Bitte überprüfen Sie die Adresse und stellen Sie sicher, dass Ihr Gerät mit dem Internet verbunden ist.';

  @override
  String get timePeriodDay => 'Tag';

  @override
  String get timePeriodWeek => 'Woche';

  @override
  String get timePeriodMonth => 'Monat';

  @override
  String get timePeriodYear => 'Jahr';
}
