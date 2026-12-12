# WeeWX Weather — Flutter

Flutter implementation of the multi-station WeeWX dashboard. It includes:

- Responsive desktop, tablet, and mobile navigation
- Current-weather and history dashboards
- Station switching and detailed station metadata
- Webcam history with previous/next/latest controls and a four-hour timeline
- Connection management
- Add-connection wizard with URL entry, QR scanning, optional password, validation, detailed failure diagnostics, retry, edit, and ignore paths

## Run

Install Flutter 3.29 or newer, then:

```sh
cd flutter_app
flutter pub get
flutter run -d chrome
```

For native targets, generate any missing host folders once:

```sh
flutter create --platforms=android,ios,web .
flutter pub get
```

The dashboard currently uses representative station data. Replace the mock connection check in `ConnectionWizard._checkConnection` with the application’s WeeWX API client when the server contract is available.

QR scanning requires camera permission and, on web, a secure HTTPS origin or localhost.
