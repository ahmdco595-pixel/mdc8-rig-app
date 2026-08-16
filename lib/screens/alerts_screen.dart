import 'package:flutter/material.dart';
import '../models/mock_data.dart';
import '../models/rig_models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class AlertsScreen extends StatefulWidget {
  const AlertsScreen({super.key});

  @override
  State<AlertsScreen> createState() => _AlertsScreenState();
}

class _AlertsScreenState extends State<AlertsScreen> {
  String _timeAgo(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inMinutes < 60) return 'منذ ${diff.inMinutes} دقيقة';
    if (diff.inHours < 24) return 'منذ ${diff.inHours} ساعة';
    return 'منذ ${diff.inDays} يوم';
  }

  @override
  Widget build(BuildContext context) {
    final alerts = [...MockData.alerts]..sort((a, b) => b.time.compareTo(a.time));

    return ScreenScaffold(
      title: 'التنبيهات',
      children: [
        for (final alert in alerts)
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(14),
              border: !alert.isRead ? Border.all(color: alert.level.color.withValues(alpha: 0.5)) : null,
            ),
            child: InkWell(
              onTap: () => setState(() => alert.isRead = true),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(alert.level.icon, color: alert.level.color),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(alert.message, style: const TextStyle(fontWeight: FontWeight.w600)),
                        const SizedBox(height: 4),
                        Text(_timeAgo(alert.time), style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
                      ],
                    ),
                  ),
                  if (!alert.isRead)
                    Container(
                      width: 8,
                      height: 8,
                      decoration: BoxDecoration(color: alert.level.color, shape: BoxShape.circle),
                    ),
                ],
              ),
            ),
          ),
        if (alerts.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 40),
            child: Center(child: Text('لا توجد تنبيهات', style: TextStyle(color: AppColors.textMuted))),
          ),
      ],
    );
  }
}
