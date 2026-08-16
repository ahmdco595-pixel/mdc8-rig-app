import 'package:flutter/material.dart';
import '../models/mock_data.dart';
import '../models/rig_models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final rig = MockData.rig;
    return ScreenScaffold(
      title: 'لوحة التحكم',
      children: [
        Container(
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(18),
          ),
          child: Row(
            children: [
              Container(
                width: 54,
                height: 54,
                decoration: BoxDecoration(
                  color: rig.status.color.withValues(alpha: 0.15),
                  borderRadius: BorderRadius.circular(14),
                ),
                child: Icon(Icons.build_circle_rounded, color: rig.status.color, size: 30),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(rig.name, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                    const SizedBox(height: 4),
                    Text(rig.location, style: const TextStyle(color: AppColors.textMuted, fontSize: 13)),
                  ],
                ),
              ),
              StatusBadge(label: rig.status.label, color: rig.status.color),
            ],
          ),
        ),
        const SizedBox(height: 20),
        const SectionTitle(title: 'القراءات الحية'),
        GridView.count(
          crossAxisCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          mainAxisSpacing: 12,
          crossAxisSpacing: 12,
          childAspectRatio: 1.5,
          children: [
            StatCard(
              label: 'عمق الحفر',
              value: rig.depth.toStringAsFixed(0),
              unit: 'م',
              icon: Icons.height_rounded,
              color: AppColors.primary,
            ),
            StatCard(
              label: 'سرعة الدوران',
              value: rig.rpm.toStringAsFixed(0),
              unit: 'RPM',
              icon: Icons.speed_rounded,
              color: AppColors.accent,
            ),
            StatCard(
              label: 'ضغط الطين',
              value: rig.mudPressure.toStringAsFixed(0),
              unit: 'psi',
              icon: Icons.compress_rounded,
              color: AppColors.warning,
            ),
            StatCard(
              label: 'درجة الحرارة',
              value: rig.temperature.toStringAsFixed(0),
              unit: '°م',
              icon: Icons.thermostat_rounded,
              color: AppColors.danger,
            ),
          ],
        ),
        const SizedBox(height: 12),
        const SectionTitle(title: 'ملخص سريع'),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: [
              _SummaryRow(
                icon: Icons.build_rounded,
                label: 'مهام صيانة متأخرة',
                value: MockData.tasks.where((t) => t.dueDate.isBefore(DateTime.now()) && !t.isDone).length.toString(),
                color: AppColors.danger,
              ),
              const Divider(color: AppColors.surfaceLight),
              _SummaryRow(
                icon: Icons.groups_rounded,
                label: 'أفراد متواجدون بالموقع',
                value: MockData.crew.where((c) => c.isOnSite).length.toString(),
                color: AppColors.success,
              ),
              const Divider(color: AppColors.surfaceLight),
              _SummaryRow(
                icon: Icons.notifications_active_rounded,
                label: 'تنبيهات غير مقروءة',
                value: MockData.alerts.where((a) => !a.isRead).length.toString(),
                color: AppColors.warning,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _SummaryRow extends StatelessWidget {
  final IconData icon;
  final String label;
  final String value;
  final Color color;

  const _SummaryRow({required this.icon, required this.label, required this.value, required this.color});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 10),
          Expanded(child: Text(label)),
          Text(value, style: TextStyle(color: color, fontWeight: FontWeight.bold, fontSize: 16)),
        ],
      ),
    );
  }
}
