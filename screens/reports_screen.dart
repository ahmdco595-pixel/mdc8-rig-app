import 'package:flutter/material.dart';
import 'package:fl_chart/fl_chart.dart';
import '../models/mock_data.dart';
import '../models/rig_models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class ReportsScreen extends StatelessWidget {
  const ReportsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final data = MockData.depthLast7Days;

    return ScreenScaffold(
      title: 'التقارير',
      children: [
        const SectionTitle(title: 'عمق الحفر خلال آخر 7 أيام (متر)'),
        Container(
          height: 220,
          padding: const EdgeInsets.fromLTRB(8, 20, 16, 8),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
          ),
          child: LineChart(
            LineChartData(
              gridData: const FlGridData(show: false),
              titlesData: const FlTitlesData(
                topTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                rightTitles: AxisTitles(sideTitles: SideTitles(showTitles: false)),
                bottomTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: true, reservedSize: 24),
                ),
                leftTitles: AxisTitles(
                  sideTitles: SideTitles(showTitles: true, reservedSize: 40),
                ),
              ),
              borderData: FlBorderData(show: false),
              lineBarsData: [
                LineChartBarData(
                  spots: [for (int i = 0; i < data.length; i++) FlSpot(i.toDouble(), data[i])],
                  isCurved: true,
                  color: AppColors.primary,
                  barWidth: 3,
                  dotData: const FlDotData(show: true),
                  belowBarData: BarAreaData(show: true, color: AppColors.primary.withValues(alpha: 0.15)),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 20),
        const SectionTitle(title: 'إحصائيات عامة'),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.5,
          children: [
            StatCard(
              label: 'إجمالي المهام',
              value: MockData.tasks.length.toString(),
              unit: 'مهمة',
              icon: Icons.checklist_rounded,
            ),
            StatCard(
              label: 'مهام مكتملة',
              value: MockData.tasks.where((t) => t.isDone).length.toString(),
              unit: 'مهمة',
              icon: Icons.check_circle_rounded,
              color: AppColors.success,
            ),
            StatCard(
              label: 'أفراد الطاقم',
              value: MockData.crew.length.toString(),
              unit: 'فرد',
              icon: Icons.groups_rounded,
              color: AppColors.accent,
            ),
            StatCard(
              label: 'تنبيهات حرجة',
              value: MockData.alerts.where((a) => a.level == AlertLevel.critical).length.toString(),
              unit: 'تنبيه',
              icon: Icons.error_rounded,
              color: AppColors.danger,
            ),
          ],
        ),
      ],
    );
  }
}
