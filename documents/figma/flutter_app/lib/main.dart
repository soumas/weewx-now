import "dart:async";

import "package:flutter/material.dart";
import "package:mobile_scanner/mobile_scanner.dart";

void main() => runApp(const WeeWxApp());

const navy = Color(0xFF172135);
const blue = Color(0xFF3B82F6);
const canvas = Color(0xFFF7F8FA);

class Station {
  const Station({
    required this.name,
    required this.place,
    required this.url,
    required this.temperature,
    required this.ageMinutes,
    required this.owner,
    required this.coordinates,
    required this.elevation,
    required this.hardware,
    required this.weewxVersion,
    required this.serverVersion,
    required this.timezone,
    this.online = true,
  });

  final String name;
  final String place;
  final String url;
  final double temperature;
  final int ageMinutes;
  final String owner;
  final String coordinates;
  final String elevation;
  final String hardware;
  final String weewxVersion;
  final String serverVersion;
  final String timezone;
  final bool online;

  bool get stale => ageMinutes > 120;
  String get timestamp => ageMinutes == 2 ? "Today, 14:42" : ageMinutes == 18 ? "Today, 14:26" : "Today, 11:57";
}

const stations = [
  Station(
    name: "Garden Station",
    place: "Freiburg, Germany",
    url: "https://weather.home:8080",
    temperature: 18.6,
    ageMinutes: 2,
    owner: "Martin Keller",
    coordinates: "47.9990° N, 7.8421° E",
    elevation: "278 m",
    hardware: "Davis Vantage Pro2",
    weewxVersion: "5.1.0",
    serverVersion: "nginx 1.26 · Debian 12",
    timezone: "Europe/Berlin",
  ),
  Station(
    name: "Forest Cabin",
    place: "Titisee, Germany",
    url: "https://cabin.local:8080",
    temperature: 12.4,
    ageMinutes: 18,
    owner: "Martin Keller",
    coordinates: "47.9022° N, 8.1541° E",
    elevation: "858 m",
    hardware: "Ecowitt GW1100",
    weewxVersion: "5.0.2",
    serverVersion: "Caddy 2.8 · Alpine Linux",
    timezone: "Europe/Berlin",
  ),
  Station(
    name: "Rooftop Lab",
    place: "Basel, Switzerland",
    url: "https://192.168.1.24:8080",
    temperature: 20.1,
    ageMinutes: 167,
    owner: "Climate Research Group",
    coordinates: "47.5596° N, 7.5886° E",
    elevation: "292 m",
    hardware: "Vaisala WXT536",
    weewxVersion: "4.10.2",
    serverVersion: "Apache 2.4 · Ubuntu 22.04",
    timezone: "Europe/Zurich",
    online: false,
  ),
];

class WeeWxApp extends StatelessWidget {
  const WeeWxApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "WeeWX Weather",
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: canvas,
        colorScheme: ColorScheme.fromSeed(seedColor: blue, surface: Colors.white),
        fontFamily: "Arial",
        cardTheme: const CardThemeData(
          color: Colors.white,
          elevation: 0,
          margin: EdgeInsets.zero,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.all(Radius.circular(18)),
            side: BorderSide(color: Color(0xFFE5E7EB)),
          ),
        ),
        inputDecorationTheme: const InputDecorationTheme(
          border: OutlineInputBorder(borderRadius: BorderRadius.all(Radius.circular(12))),
          contentPadding: EdgeInsets.symmetric(horizontal: 14, vertical: 14),
        ),
      ),
      home: const DashboardShell(),
    );
  }
}

class DashboardShell extends StatefulWidget {
  const DashboardShell({super.key});

  @override
  State<DashboardShell> createState() => _DashboardShellState();
}

class _DashboardShellState extends State<DashboardShell> {
  var _page = 0;
  var _stationIndex = 0;

  Station get station => stations[_stationIndex];

  void _showManager() {
    showDialog<void>(
      context: context,
      builder: (context) => ConnectionManager(
        selected: _stationIndex,
        onSelect: (index) => setState(() => _stationIndex = index),
        onAdd: () {
          Navigator.pop(context);
          showDialog<void>(
            context: context,
            barrierDismissible: false,
            builder: (_) => ConnectionWizard(
              onFinished: () {
                Navigator.pop(context);
                ScaffoldMessenger.of(this.context).showSnackBar(
                  const SnackBar(content: Text("WeeWX connection added")),
                );
              },
            ),
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final desktop = constraints.maxWidth >= 850;
        return Scaffold(
          appBar: AppBar(
            backgroundColor: Colors.white,
            surfaceTintColor: Colors.white,
            elevation: 0,
            leading: desktop ? const SizedBox.shrink() : null,
            leadingWidth: desktop ? 0 : null,
            title: PopupMenuButton<int>(
              initialValue: _stationIndex,
              onSelected: (value) => setState(() => _stationIndex = value),
              itemBuilder: (_) => [
                for (var i = 0; i < stations.length; i++)
                  PopupMenuItem(
                    value: i,
                    child: Row(
                      children: [
                        StatusDot(online: stations[i].online),
                        const SizedBox(width: 10),
                        Expanded(child: Text(stations[i].name)),
                        if (i == _stationIndex) const Icon(Icons.check, color: blue, size: 18),
                      ],
                    ),
                  ),
              ],
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const CircleAvatar(
                    radius: 18,
                    backgroundColor: Color(0xFFEFF6FF),
                    child: Icon(Icons.location_on_outlined, color: blue, size: 19),
                  ),
                  const SizedBox(width: 10),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text("WEATHER STATION", style: TextStyle(fontSize: 9, color: Colors.grey, letterSpacing: 1)),
                      Text(station.name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
                    ],
                  ),
                  const Icon(Icons.keyboard_arrow_down, color: Colors.grey),
                ],
              ),
            ),
            actions: [
              if (desktop)
                Padding(
                  padding: const EdgeInsets.only(right: 10),
                  child: Center(
                    child: Row(
                      children: [
                        StatusDot(online: station.online),
                        const SizedBox(width: 7),
                        Text(station.online ? "Connected" : "Connection lost", style: const TextStyle(fontSize: 12, color: Colors.grey)),
                      ],
                    ),
                  ),
                ),
              IconButton(onPressed: () {}, icon: const Icon(Icons.refresh, size: 20)),
              IconButton(onPressed: () {}, icon: const Icon(Icons.notifications_none, size: 20)),
              const SizedBox(width: 8),
            ],
          ),
          body: Row(
            children: [
              if (desktop)
                NavigationRail(
                  backgroundColor: navy,
                  selectedIndex: _page,
                  onDestinationSelected: (value) => value == 2 ? _showManager() : setState(() => _page = value),
                  labelType: NavigationRailLabelType.none,
                  leading: const Padding(
                    padding: EdgeInsets.only(bottom: 28),
                    child: CircleAvatar(backgroundColor: blue, child: Icon(Icons.cloud_outlined, color: Colors.white)),
                  ),
                  destinations: const [
                    NavigationRailDestination(icon: Icon(Icons.dashboard_outlined), selectedIcon: Icon(Icons.dashboard), label: Text("Current")),
                    NavigationRailDestination(icon: Icon(Icons.show_chart), label: Text("History")),
                    NavigationRailDestination(icon: Icon(Icons.settings_outlined), label: Text("Connections")),
                  ],
                  unselectedIconTheme: const IconThemeData(color: Color(0xFF94A3B8)),
                  selectedIconTheme: const IconThemeData(color: Colors.white),
                  indicatorColor: blue,
                ),
              Expanded(
                child: _page == 0
                    ? CurrentDashboard(station: station)
                    : HistoryDashboard(station: station),
              ),
            ],
          ),
          bottomNavigationBar: desktop
              ? null
              : NavigationBar(
                  selectedIndex: _page,
                  onDestinationSelected: (value) => value == 2 ? _showManager() : setState(() => _page = value),
                  destinations: const [
                    NavigationDestination(icon: Icon(Icons.dashboard_outlined), label: "Current"),
                    NavigationDestination(icon: Icon(Icons.show_chart), label: "History"),
                    NavigationDestination(icon: Icon(Icons.settings_outlined), label: "Stations"),
                  ],
                ),
        );
      },
    );
  }
}

class CurrentDashboard extends StatelessWidget {
  const CurrentDashboard({super.key, required this.station});
  final Station station;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 1400),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              DashboardHeader(station: station, title: "Current weather"),
              const SizedBox(height: 20),
              LayoutBuilder(
                builder: (context, constraints) {
                  final wide = constraints.maxWidth >= 1180;
                  final weather = WeatherData(station: station);
                  const webcam = WebcamCard();
                  return wide
                      ? IntrinsicHeight(
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.stretch,
                            children: [
                              Expanded(flex: 7, child: WeatherData(station: station)),
                              const SizedBox(width: 18),
                              const Expanded(flex: 5, child: WebcamCard()),
                            ],
                          ),
                        )
                      : Column(children: [weather, const SizedBox(height: 18), webcam]);
                },
              ),
              const SizedBox(height: 18),
              const ResponsiveCards(),
              const SizedBox(height: 18),
              const ForecastCard(),
              const SizedBox(height: 20),
              Text("Powered by WeeWX · Data from ${station.name}", style: const TextStyle(fontSize: 11, color: Colors.grey)),
            ],
          ),
        ),
      ),
    );
  }
}

class DashboardHeader extends StatelessWidget {
  const DashboardHeader({super.key, required this.station, required this.title});
  final Station station;
  final String title;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 12,
      alignment: WrapAlignment.spaceBetween,
      crossAxisAlignment: WrapCrossAlignment.end,
      children: [
        SizedBox(
          width: 360,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Monday, June 16", style: TextStyle(color: Colors.grey, fontSize: 13)),
              const SizedBox(height: 4),
              Text(title, style: const TextStyle(fontSize: 28, fontWeight: FontWeight.w700)),
              const SizedBox(height: 5),
              Row(
                children: [
                  const Icon(Icons.location_on_outlined, size: 15, color: Colors.grey),
                  Text(station.place, style: const TextStyle(color: Colors.grey, fontSize: 13)),
                  TextButton.icon(
                    onPressed: () => showDialog<void>(context: context, builder: (_) => StationDetails(station: station)),
                    icon: const Icon(Icons.info_outline, size: 15),
                    label: const Text("Station details", style: TextStyle(fontSize: 12)),
                  ),
                ],
              ),
            ],
          ),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          decoration: BoxDecoration(
            color: station.stale ? const Color(0xFFFFFBEB) : Colors.white,
            border: Border.all(color: station.stale ? const Color(0xFFFDE68A) : const Color(0xFFE5E7EB)),
            borderRadius: BorderRadius.circular(13),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (station.stale) ...[
                const Icon(Icons.warning_amber_rounded, color: Color(0xFFD97706)),
                const SizedBox(width: 9),
              ],
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(station.stale ? "DATA MAY BE OUTDATED" : "WEATHER DATA", style: TextStyle(fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 1, color: station.stale ? const Color(0xFFD97706) : Colors.grey)),
                  Text("${station.timestamp} · ${station.ageMinutes} min ago", style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w600)),
                ],
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class WeatherData extends StatelessWidget {
  const WeatherData({super.key, required this.station});
  final Station station;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(26),
          decoration: BoxDecoration(
            gradient: const LinearGradient(colors: [Color(0xFF4289EF), Color(0xFF2770DC)]),
            borderRadius: BorderRadius.circular(22),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text("Outdoor temperature", style: TextStyle(color: Color(0xFFD7E9FF))),
              const SizedBox(height: 5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text("${station.temperature.toStringAsFixed(1)}°C", style: const TextStyle(color: Colors.white, fontSize: 52, fontWeight: FontWeight.w300)),
                  const Icon(Icons.cloud_outlined, color: Colors.white, size: 54),
                ],
              ),
              const Text("Partly cloudy", style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
              const Text("Feels like 18° · High 21° / Low 11°", style: TextStyle(color: Color(0xFFD7E9FF), fontSize: 12)),
            ],
          ),
        ),
        const SizedBox(height: 14),
        const GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 2.15,
          children: [
            Metric(icon: Icons.water_drop_outlined, label: "Humidity", value: "64%"),
            Metric(icon: Icons.air, label: "Wind", value: "8.4 km/h"),
            Metric(icon: Icons.speed, label: "Pressure", value: "1018 hPa"),
            Metric(icon: Icons.grain, label: "Rain today", value: "0.4 mm"),
          ],
        ),
      ],
    );
  }
}

class Metric extends StatelessWidget {
  const Metric({super.key, required this.icon, required this.label, required this.value});
  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          children: [
            CircleAvatar(backgroundColor: const Color(0xFFEFF6FF), child: Icon(icon, color: blue, size: 19)),
            const SizedBox(width: 10),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(label, style: const TextStyle(fontSize: 11, color: Colors.grey)),
                  Text(value, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class WebcamCard extends StatefulWidget {
  const WebcamCard({super.key});

  @override
  State<WebcamCard> createState() => _WebcamCardState();
}

class _WebcamCardState extends State<WebcamCard> {
  double _frame = 24;

  String get time {
    final minutes = 10 * _frame.round();
    final total = 10 * 60 + 42 + minutes;
    return "${(total ~/ 60).toString().padLeft(2, "0")}:${(total % 60).toString().padLeft(2, "0")}";
  }

  @override
  Widget build(BuildContext context) {
    final latest = _frame == 24;
    return Card(
      clipBehavior: Clip.antiAlias,
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(15),
            child: Row(
              children: [
                const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Station webcam", style: TextStyle(fontWeight: FontWeight.w700)), Text("Garden view · 10 min intervals", style: TextStyle(fontSize: 11, color: Colors.grey))])),
                IconButton(tooltip: "Previous", onPressed: _frame > 0 ? () => setState(() => _frame--) : null, icon: const Icon(Icons.chevron_left)),
                IconButton(tooltip: "Next", onPressed: !latest ? () => setState(() => _frame++) : null, icon: const Icon(Icons.chevron_right)),
                FilledButton.tonalIcon(onPressed: !latest ? () => setState(() => _frame = 24) : null, icon: const Icon(Icons.refresh, size: 16), label: const Text("Latest")),
              ],
            ),
          ),
          Stack(
            alignment: Alignment.bottomLeft,
            children: [
              Image.asset("assets/images/garden-webcam.png", width: double.infinity, height: 250, fit: BoxFit.cover, color: latest ? null : Colors.grey.withOpacity(.12), colorBlendMode: BlendMode.saturation),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(15),
                decoration: const BoxDecoration(gradient: LinearGradient(begin: Alignment.bottomCenter, end: Alignment.topCenter, colors: [Colors.black87, Colors.transparent])),
                child: Text("Garden Station · Today, $time", style: const TextStyle(color: Colors.white, fontSize: 12)),
              ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(15, 12, 15, 10),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("IMAGE TIMELINE · $time", style: const TextStyle(fontSize: 10, fontWeight: FontWeight.w700)), const Text("4 hours", style: TextStyle(fontSize: 10, color: Colors.grey))]),
                Slider(value: _frame, min: 0, max: 24, divisions: 24, onChanged: (value) => setState(() => _frame = value)),
                const Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text("10:42", style: TextStyle(fontSize: 10, color: Colors.grey)), Text("12:42", style: TextStyle(fontSize: 10, color: Colors.grey)), Text("14:42 · Latest", style: TextStyle(fontSize: 10, color: blue))]),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class ResponsiveCards extends StatelessWidget {
  const ResponsiveCards({super.key});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(builder: (context, constraints) {
      final horizontal = constraints.maxWidth > 800;
      const chart = SimplePanel(title: "Temperature today", subtitle: "Hourly observations and forecast", child: SizedBox(height: 155, child: CustomPaint(painter: TemperaturePainter())));
      const sun = SimplePanel(title: "Sun & moon", subtitle: "13h 58m daylight", child: SizedBox(height: 155, child: Center(child: Text("05:28  ─────  ☀  ─────  21:26", style: TextStyle(color: Color(0xFFF59E0B), fontWeight: FontWeight.w600)))));
      return horizontal ? const Row(crossAxisAlignment: CrossAxisAlignment.start, children: [Expanded(flex: 2, child: chart), SizedBox(width: 18), Expanded(child: sun)]) : const Column(children: [chart, SizedBox(height: 18), sun]);
    });
  }
}

class SimplePanel extends StatelessWidget {
  const SimplePanel({super.key, required this.title, required this.subtitle, required this.child});
  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(title, style: const TextStyle(fontWeight: FontWeight.w700)), Text(subtitle, style: const TextStyle(fontSize: 11, color: Colors.grey)), const SizedBox(height: 12), child]),
    ),
  );
}

class TemperaturePainter extends CustomPainter {
  const TemperaturePainter();
  @override
  void paint(Canvas canvas, Size size) {
    final grid = Paint()..color = const Color(0xFFE5E7EB)..strokeWidth = 1;
    for (var i = 1; i < 4; i++) {
      canvas.drawLine(Offset(0, size.height * i / 4), Offset(size.width, size.height * i / 4), grid);
    }
    final path = Path()..moveTo(0, size.height * .75);
    for (var i = 1; i <= 12; i++) {
      path.lineTo(size.width * i / 12, size.height * (.72 - .32 * (i < 7 ? i / 7 : (12 - i) / 6)));
    }
    canvas.drawPath(path, Paint()..color = const Color(0xFFF59E0B)..style = PaintingStyle.stroke..strokeWidth = 3..strokeCap = StrokeCap.round);
  }
  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}

class ForecastCard extends StatelessWidget {
  const ForecastCard({super.key});
  @override
  Widget build(BuildContext context) => Card(
    child: Padding(
      padding: const EdgeInsets.all(20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text("Next hours", style: TextStyle(fontWeight: FontWeight.w700)),
          const SizedBox(height: 18),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: List.generate(6, (i) => Column(children: [Text(i == 0 ? "Now" : "${i + 11}:00", style: const TextStyle(fontSize: 10, color: Colors.grey)), const SizedBox(height: 8), Icon(i > 3 ? Icons.grain : Icons.wb_sunny_outlined, color: i > 3 ? blue : Colors.amber), Text("${19 + (i < 3 ? i : 5 - i)}°", style: const TextStyle(fontWeight: FontWeight.w700))])),
          ),
        ],
      ),
    ),
  );
}

class HistoryDashboard extends StatelessWidget {
  const HistoryDashboard({super.key, required this.station});
  final Station station;
  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    padding: const EdgeInsets.all(24),
    child: Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 1400),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            DashboardHeader(station: station, title: "Weather history"),
            const SizedBox(height: 20),
            const SimplePanel(title: "Temperature · 7 days", subtitle: "Average 17.8°C · High 22.4°C", child: SizedBox(height: 260, child: CustomPaint(painter: TemperaturePainter()))),
            const SizedBox(height: 18),
            const SimplePanel(title: "Period summary", subtitle: "Compared with previous 7 days", child: Column(children: [ListTile(title: Text("Highest"), trailing: Text("22.4°C")), ListTile(title: Text("Lowest"), trailing: Text("8.7°C")), ListTile(title: Text("Total rain"), trailing: Text("12.8 mm"))])),
          ],
        ),
      ),
    ),
  );
}

class StationDetails extends StatelessWidget {
  const StationDetails({super.key, required this.station});
  final Station station;
  @override
  Widget build(BuildContext context) {
    final values = {
      "Owner": station.owner,
      "Location": station.place,
      "Coordinates": station.coordinates,
      "Elevation": station.elevation,
      "Hardware": station.hardware,
      "Timezone": station.timezone,
      "WeeWX version": station.weewxVersion,
      "Web server": station.serverVersion,
      "Endpoint": station.url,
      "Archive interval": "5 minutes",
    };
    return AlertDialog(
      title: Row(children: [const CircleAvatar(backgroundColor: navy, child: Icon(Icons.dns_outlined, color: Colors.white)), const SizedBox(width: 12), Expanded(child: Text(station.name)), StatusDot(online: station.online)]),
      content: SizedBox(
        width: 520,
        child: SingleChildScrollView(
          child: Column(
            children: values.entries.map((entry) => ListTile(dense: true, contentPadding: EdgeInsets.zero, title: Text(entry.key, style: const TextStyle(fontSize: 11, color: Colors.grey)), subtitle: Text(entry.value, style: const TextStyle(fontWeight: FontWeight.w600)))).toList(),
          ),
        ),
      ),
      actions: [TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close"))],
    );
  }
}

class ConnectionManager extends StatelessWidget {
  const ConnectionManager({super.key, required this.selected, required this.onSelect, required this.onAdd});
  final int selected;
  final ValueChanged<int> onSelect;
  final VoidCallback onAdd;
  @override
  Widget build(BuildContext context) => AlertDialog(
    title: const Text("WeeWX connections"),
    content: SizedBox(
      width: 500,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Align(alignment: Alignment.centerLeft, child: Text("Manage weather stations connected to your dashboard.", style: TextStyle(fontSize: 13, color: Colors.grey))),
          const SizedBox(height: 14),
          for (var i = 0; i < stations.length; i++)
            Card(
              color: i == selected ? const Color(0xFFEFF6FF) : Colors.white,
              child: ListTile(
                onTap: () { onSelect(i); Navigator.pop(context); },
                leading: const Icon(Icons.dns_outlined),
                title: Text(stations[i].name),
                subtitle: Text(stations[i].url),
                trailing: StatusDot(online: stations[i].online),
              ),
            ),
        ],
      ),
    ),
    actions: [
      TextButton(onPressed: () => Navigator.pop(context), child: const Text("Close")),
      FilledButton.icon(onPressed: onAdd, icon: const Icon(Icons.add), label: const Text("Add WeeWX connection")),
    ],
  );
}

enum WizardStep { details, scanning, checking, failure, success }

class ConnectionWizard extends StatefulWidget {
  const ConnectionWizard({super.key, required this.onFinished});
  final VoidCallback onFinished;
  @override
  State<ConnectionWizard> createState() => _ConnectionWizardState();
}

class _ConnectionWizardState extends State<ConnectionWizard> {
  final _url = TextEditingController();
  final _password = TextEditingController();
  var _step = WizardStep.details;
  var _qrMode = false;
  var _protected = false;
  String? _error;

  @override
  void dispose() {
    _url.dispose();
    _password.dispose();
    super.dispose();
  }

  Future<void> _checkConnection() async {
    final uri = Uri.tryParse(_url.text.trim());
    if (uri == null || !uri.hasScheme || !uri.hasAuthority) {
      setState(() => _error = "Enter a complete URL beginning with http:// or https://.");
      return;
    }
    if (_protected && _password.text.length < 4) {
      setState(() => _error = "Enter the server password before checking the connection.");
      return;
    }
    setState(() { _error = null; _step = WizardStep.checking; });
    await Future<void>.delayed(const Duration(milliseconds: 1400));
    if (!mounted) return;
    final fails = RegExp("offline|invalid|fail|unreachable", caseSensitive: false).hasMatch(_url.text);
    setState(() => _step = fails ? WizardStep.failure : WizardStep.success);
  }

  @override
  Widget build(BuildContext context) => Dialog(
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: 680, maxHeight: 760),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(24, 22, 16, 16),
            child: Row(
              children: [
                const Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("NEW CONNECTION", style: TextStyle(color: blue, fontSize: 9, fontWeight: FontWeight.w700, letterSpacing: 1.5)), Text("Add WeeWX server", style: TextStyle(fontSize: 21, fontWeight: FontWeight.w700)), Text("Connect this dashboard to another weather station.", style: TextStyle(fontSize: 12, color: Colors.grey))])),
                IconButton(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(child: SingleChildScrollView(padding: const EdgeInsets.all(24), child: _body())),
          if (_step != WizardStep.scanning && _step != WizardStep.checking) ...[
            const Divider(height: 1),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  if (_step == WizardStep.failure)
                    TextButton(onPressed: widget.onFinished, child: const Text("Ignore failure & add anyway"))
                  else
                    TextButton(onPressed: () => Navigator.pop(context), child: const Text("Cancel")),
                  const Spacer(),
                  if (_step == WizardStep.failure) ...[
                    OutlinedButton(onPressed: () => setState(() => _step = WizardStep.details), child: const Text("Change parameters")),
                    const SizedBox(width: 8),
                    FilledButton.icon(onPressed: _checkConnection, icon: const Icon(Icons.refresh), label: const Text("Check again")),
                  ] else if (_step == WizardStep.details)
                    FilledButton.icon(onPressed: _checkConnection, icon: const Icon(Icons.arrow_forward), label: const Text("Check connection"))
                  else if (_step == WizardStep.success)
                    FilledButton.icon(onPressed: widget.onFinished, icon: const Icon(Icons.add), label: const Text("Add weather station")),
                ],
              ),
            ),
          ],
        ],
      ),
    ),
  );

  Widget _body() {
    switch (_step) {
      case WizardStep.details:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SegmentedButton<bool>(
              segments: const [ButtonSegment(value: false, icon: Icon(Icons.link), label: Text("Enter URL")), ButtonSegment(value: true, icon: Icon(Icons.qr_code), label: Text("Scan QR code"))],
              selected: {_qrMode},
              onSelectionChanged: (value) => setState(() => _qrMode = value.first),
            ),
            const SizedBox(height: 22),
            if (!_qrMode)
              TextField(controller: _url, keyboardType: TextInputType.url, decoration: const InputDecoration(labelText: "Server URL", hintText: "https://weather.example.com", prefixIcon: Icon(Icons.link)))
            else
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(30),
                decoration: BoxDecoration(color: canvas, border: Border.all(color: const Color(0xFFCBD5E1)), borderRadius: BorderRadius.circular(16)),
                child: Column(children: [const Icon(Icons.qr_code_scanner, size: 48, color: blue), const SizedBox(height: 10), const Text("Scan the server QR code", style: TextStyle(fontWeight: FontWeight.w700)), const Text("The QR code should contain the complete WeeWX URL.", style: TextStyle(fontSize: 12, color: Colors.grey)), const SizedBox(height: 14), FilledButton(onPressed: () => setState(() => _step = WizardStep.scanning), child: const Text("Open camera"))]),
              ),
            const SizedBox(height: 18),
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              secondary: const Icon(Icons.lock_outline),
              title: const Text("Password protected", style: TextStyle(fontWeight: FontWeight.w600)),
              subtitle: const Text("Enable if this server requires a password"),
              value: _protected,
              onChanged: (value) => setState(() => _protected = value),
            ),
            if (_protected) TextField(controller: _password, obscureText: true, decoration: const InputDecoration(labelText: "Server password", prefixIcon: Icon(Icons.lock_outline))),
            if (_error != null) Padding(padding: const EdgeInsets.only(top: 14), child: Text(_error!, style: const TextStyle(color: Colors.red, fontSize: 12))),
          ],
        );
      case WizardStep.scanning:
        return Column(
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: SizedBox(
                height: 360,
                child: MobileScanner(
                  onDetect: (capture) {
                    final value = capture.barcodes.isEmpty ? null : capture.barcodes.first.rawValue;
                    if (value != null) setState(() { _url.text = value; _qrMode = false; _step = WizardStep.details; });
                  },
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Text("Point the camera at the WeeWX server QR code", style: TextStyle(fontSize: 12, color: Colors.grey)),
            TextButton(onPressed: () => setState(() { _qrMode = false; _step = WizardStep.details; }), child: const Text("Enter URL manually instead")),
          ],
        );
      case WizardStep.checking:
        return const SizedBox(height: 320, child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [CircularProgressIndicator(), SizedBox(height: 22), Text("Checking connection", style: TextStyle(fontSize: 19, fontWeight: FontWeight.w700)), Text("Contacting the server and verifying the WeeWX API.", style: TextStyle(color: Colors.grey))])));
      case WizardStep.failure:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Row(children: [CircleAvatar(backgroundColor: Color(0xFFFEF2F2), child: Icon(Icons.warning_amber_rounded, color: Colors.red)), SizedBox(width: 12), Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text("Connection check failed", style: TextStyle(fontSize: 18, fontWeight: FontWeight.w700)), Text("The server did not respond within 10 seconds.", style: TextStyle(color: Colors.grey))]))]),
            const SizedBox(height: 20),
            Card(child: Column(children: [DiagnosticRow("URL format", "Valid", true), DiagnosticRow("Server address", Uri.tryParse(_url.text)?.host ?? "Unknown", true), const DiagnosticRow("HTTPS connection", "Timed out", false), const DiagnosticRow("WeeWX API", "Could not be checked", false), DiagnosticRow("Authentication", _protected ? "Credentials supplied" : "Not supplied", true)])),
            const SizedBox(height: 14),
            const Card(color: canvas, child: Padding(padding: EdgeInsets.all(16), child: Text("What you can try\n\n• Check that the URL and port are correct.\n• Confirm the WeeWX server is running and reachable.\n• Check firewall, VPN, certificate, and authentication settings.", style: TextStyle(fontSize: 12, height: 1.5)))),
          ],
        );
      case WizardStep.success:
        return SizedBox(height: 340, child: Center(child: Column(mainAxisSize: MainAxisSize.min, children: [const CircleAvatar(radius: 38, backgroundColor: Color(0xFFECFDF5), child: Icon(Icons.check, color: Colors.green, size: 36)), const SizedBox(height: 18), const Text("Connection verified", style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700)), const Text("The WeeWX server responded successfully.", style: TextStyle(color: Colors.grey)), const SizedBox(height: 18), Text(_url.text, style: const TextStyle(fontWeight: FontWeight.w600))])));
    }
  }
}

class DiagnosticRow extends StatelessWidget {
  const DiagnosticRow(this.label, this.value, this.okay, {super.key});
  final String label;
  final String value;
  final bool okay;
  @override
  Widget build(BuildContext context) => ListTile(dense: true, title: Text(label, style: const TextStyle(fontSize: 12)), trailing: Row(mainAxisSize: MainAxisSize.min, children: [Icon(okay ? Icons.check : Icons.close, size: 15, color: okay ? Colors.green : Colors.red), const SizedBox(width: 5), Text(value, style: TextStyle(fontSize: 12, color: okay ? Colors.black87 : Colors.red))]));
}

class StatusDot extends StatelessWidget {
  const StatusDot({super.key, required this.online});
  final bool online;
  @override
  Widget build(BuildContext context) => Container(width: 8, height: 8, decoration: BoxDecoration(shape: BoxShape.circle, color: online ? Colors.green : Colors.grey));
}
