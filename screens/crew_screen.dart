import 'package:flutter/material.dart';
import '../models/mock_data.dart';
import '../models/rig_models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class CrewScreen extends StatelessWidget {
  const CrewScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final onSite = MockData.crew.where((c) => c.isOnSite).toList();
    final offSite = MockData.crew.where((c) => !c.isOnSite).toList();

    return ScreenScaffold(
      title: 'الطاقم',
      children: [
        SectionTitle(title: 'متواجدون بالموقع (${onSite.length})'),
        for (final member in onSite) _CrewTile(member: member),
        const SizedBox(height: 12),
        SectionTitle(title: 'خارج الموقع (${offSite.length})'),
        for (final member in offSite) _CrewTile(member: member),
      ],
    );
  }
}

class _CrewTile extends StatelessWidget {
  final CrewMember member;
  const _CrewTile({required this.member});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          CircleAvatar(
            radius: 22,
            backgroundColor: (member.isOnSite ? AppColors.success : AppColors.textMuted).withValues(alpha: 0.2),
            child: Text(
              member.name.toString().substring(0, 1),
              style: TextStyle(color: member.isOnSite ? AppColors.success : AppColors.textMuted, fontWeight: FontWeight.bold),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(member.name, style: const TextStyle(fontWeight: FontWeight.w600)),
                const SizedBox(height: 2),
                Text('${member.role} • وردية ${member.shift}',
                    style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
              ],
            ),
          ),
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.call_rounded, color: AppColors.accent),
          ),
        ],
      ),
    );
  }
}
