import 'package:fl_chart/fl_chart.dart';
import 'package:flutter/material.dart';

class PriceChart extends StatelessWidget {
  const PriceChart({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 80, // تصغير الحجم ليكون خفيفًا
      child: LineChart(
        LineChartData(
          backgroundColor: Colors.transparent,
          gridData: const FlGridData(show: false), // إخفاء الخطوط الداخلية
          titlesData: const FlTitlesData(show: false), // إخفاء العناوين
          borderData: FlBorderData(show: false), // إخفاء الحدود
          lineBarsData: [
            LineChartBarData(
              spots: [
                const FlSpot(0, 1),
                const FlSpot(1, 1.5),
                const FlSpot(2, 1.2),
                const FlSpot(3, 2),
                const FlSpot(4, 1.8),
                const FlSpot(5, 2.2),
                const FlSpot(6, 1.5),
              ],
              isCurved: true,
              color: Colors.blue.withOpacity(0.4), // تقليل الشفافية
              barWidth: 3,
              isStrokeCapRound: true,
              belowBarData: BarAreaData(
                show: true,
                color: Colors.blue.withOpacity(0.15), // منطقة الشفافية تحت الخط
              ),
            ),
          ],
        ),
      ),
    );
  }
}