import 'package:fl_chart/fl_chart.dart';
import 'package:shadcn_flutter/shadcn_flutter.dart';
import 'package:weewx_now_app/src/features/station/ui/dashboard_title.dart';
import 'package:weewx_now_app/src/features/station/ui/main_screen_content_wrapper.dart';
import 'package:weewx_now_app/src/features/station/ui/outdated_card.dart';

class WeatherHistoryDashboard extends StatelessWidget {
  const new({super.key});

  static const double _chartMinY = 16;
  static const double _chartMaxY = 24;
  static const double _pressureMin = 1012;
  static const double _pressureMax = 1020;

  double pressureToChartY(double pressure) {
    return _chartMinY + (pressure - _pressureMin) / (_pressureMax - _pressureMin) * (_chartMaxY - _chartMinY);
  }

  static double _chartYToPressure(double chartY) {
    return _pressureMin + (chartY - _chartMinY) / (_chartMaxY - _chartMinY) * (_pressureMax - _pressureMin);
  }

  @override
  Widget build(BuildContext context) {
    final temperatureSpots = const [FlSpot(0, 18.2), FlSpot(2, 18.8), FlSpot(4, 20.1), FlSpot(6, 21.4), FlSpot(8, 20.7), FlSpot(10, 19.5), FlSpot(12, 18.9)];
    final pressureValues = const [1018.2, 1017.8, 1017.1, 1016.4, 1015.9, 1016.7, 1017.5];
    final pressureSpots = [for (var index = 0; index < pressureValues.length; index++) FlSpot(index * 2, pressureToChartY(pressureValues[index]))];

    return MainScreenContentWrapper(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DashboardTitle(title: 'Weather history', recordDate: DateTime.now(), fetchDate: DateTime.now()),
          OutdatedCard(),
          Card(
            child: SizedBox(
              height: 160,
              child: LineChart(
                LineChartData(
                  minX: 0,
                  maxX: 12,
                  minY: _chartMinY,
                  maxY: _chartMaxY,
                  clipData: const FlClipData.all(),
                  gridData: FlGridData(
                    show: true,
                    drawVerticalLine: false,
                    horizontalInterval: 2,
                    getDrawingHorizontalLine: (value) => FlLine(color: Colors.gray.withValues(alpha: 0.25), strokeWidth: 1),
                  ),
                  borderData: FlBorderData(show: false),
                  titlesData: FlTitlesData(
                    topTitles: const AxisTitles(sideTitles: SideTitles(showTitles: false)),
                    rightTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 2,
                        reservedSize: 58,
                        getTitlesWidget: (value, meta) => SideTitleWidget(
                          meta: meta,
                          child: Text('${_chartYToPressure(value).round()}', style: const TextStyle(fontSize: 11)),
                        ),
                      ),
                    ),
                    bottomTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 3,
                        reservedSize: 28,
                        getTitlesWidget: (value, meta) => SideTitleWidget(meta: meta, child: Text('${value.toInt()} h')),
                      ),
                    ),
                    leftTitles: AxisTitles(
                      sideTitles: SideTitles(
                        showTitles: true,
                        interval: 2,
                        reservedSize: 46,
                        getTitlesWidget: (value, meta) => SideTitleWidget(meta: meta, child: Text('${value.toInt()}°C')),
                      ),
                    ),
                  ),
                  lineTouchData: LineTouchData(
                    touchTooltipData: LineTouchTooltipData(
                      getTooltipColor: (spot) => Colors.black,
                      getTooltipItems: (touchedSpots) => touchedSpots
                          .map(
                            (spot) => spot.barIndex == 0
                                ? LineTooltipItem('${temperatureSpots[spot.spotIndex].y.toStringAsFixed(1)} °C', const TextStyle(color: Colors.white))
                                : LineTooltipItem('${_chartYToPressure(spot.y).toStringAsFixed(1)} hPa', const TextStyle(color: Colors.white)),
                          )
                          .toList(),
                    ),
                  ),
                  lineBarsData: [
                    LineChartBarData(
                      spots: temperatureSpots,
                      isCurved: true,
                      barWidth: 3,
                      color: const Color(0xFFE67E22),
                      dotData: const FlDotData(show: false),
                      belowBarData: BarAreaData(show: true, color: const Color(0x33E67E22)),
                    ),
                    LineChartBarData(spots: pressureSpots, isCurved: true, barWidth: 3, color: const Color(0xFF4A90D9), dotData: const FlDotData(show: false)),
                  ],
                ),
                duration: const Duration(milliseconds: 150),
                curve: Curves.linear,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
