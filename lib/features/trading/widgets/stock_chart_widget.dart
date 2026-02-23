import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';

class StockChartWidget extends StatelessWidget {
  final List<FlSpot> dataSpots;
  final bool isPositive;

  const StockChartWidget({
    super.key,
    required this.dataSpots,
    this.isPositive = true,
  });

  @override
  Widget build(BuildContext context) {
    final color = isPositive ? const Color(0xFF50C878) : const Color(0xFFFF6F61);
    final gradientColors = [
      color.withValues(alpha: 0.5),
      color.withValues(alpha: 0.0),
    ];

    return LineChart(
      LineChartData(
        gridData: FlGridData(
          show: false,
        ),
        titlesData: FlTitlesData(
          show: false,
        ),
        borderData: FlBorderData(
          show: false,
        ),
        lineBarsData: [
          LineChartBarData(
            spots: dataSpots,
            isCurved: true,
            color: color,
            barWidth: 2,
            isStrokeCapRound: true,
            dotData: FlDotData(
              show: false,
            ),
            belowBarData: BarAreaData(
              show: true,
              gradient: LinearGradient(
                colors: gradientColors,
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
              ),
            ),
          ),
        ],
        lineTouchData: LineTouchData(
          enabled: true,
          touchTooltipData: LineTouchTooltipData(
            getTooltipColor: (touchedSpot) => Colors.black87,
            getTooltipItems: (touchedSpots) {
              return touchedSpots.map((LineBarSpot touchedSpot) {
                return LineTooltipItem(
                  '\$${touchedSpot.y.toStringAsFixed(2)}',
                  const TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
                );
              }).toList();
            }
          ),
          handleBuiltInTouches: true,
        ),
      ),
    );
  }
}
