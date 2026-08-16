import 'package:flutter/material.dart';
import '../models/mock_data.dart';
import '../models/rig_models.dart';
import '../theme/app_theme.dart';
import '../widgets/common_widgets.dart';

class MaintenanceScreen extends StatefulWidget {
  const MaintenanceScreen({super.key});

  @override
  State<MaintenanceScreen> createState() => _MaintenanceScreenState();
}

class _MaintenanceScreenState extends State<MaintenanceScreen> {
  static const _months = [
    'يناير', 'فبراير', 'مارس', 'أبريل', 'مايو', 'يونيو',
    'يوليو', 'أغسطس', 'سبتمبر', 'أكتوبر', 'نوفمبر', 'ديسمبر',
  ];

  String _fmt(DateTime d) => '${d.day} ${_months[d.month - 1]}';

  void _addTask() {
    showDialog(
      context: context,
      builder: (_) => _AddTaskDialog(
        onAdd: (task) => setState(() => MockData.tasks.insert(0, task)),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final tasks = [...MockData.tasks]..sort((a, b) => a.dueDate.compareTo(b.dueDate));

    return ScreenScaffold(
      title: 'مهام الصيانة',
      actions: [
        IconButton(onPressed: _addTask, icon: const Icon(Icons.add_circle_outline_rounded)),
      ],
      children: [
        for (final task in tasks)
          Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(14),
              border: task.dueDate.isBefore(DateTime.now()) && !task.isDone
                  ? Border.all(color: AppColors.danger.withValues(alpha: 0.5))
                  : null,
            ),
            child: Row(
              children: [
                Checkbox(
                  value: task.isDone,
                  onChanged: (v) => setState(() => task.isDone = v ?? false),
                  activeColor: AppColors.success,
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        task.title,
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                          decoration: task.isDone ? TextDecoration.lineThrough : null,
                          color: task.isDone ? AppColors.textMuted : Colors.white,
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text('${task.equipment} • ${_fmt(task.dueDate)}',
                          style: const TextStyle(color: AppColors.textMuted, fontSize: 12)),
                    ],
                  ),
                ),
                StatusBadge(label: task.priority.label, color: task.priority.color),
              ],
            ),
          ),
        if (tasks.isEmpty)
          const Padding(
            padding: EdgeInsets.only(top: 40),
            child: Center(child: Text('لا توجد مهام صيانة حاليًا', style: TextStyle(color: AppColors.textMuted))),
          ),
      ],
    );
  }
}

class _AddTaskDialog extends StatefulWidget {
  final void Function(MaintenanceTask task) onAdd;
  const _AddTaskDialog({required this.onAdd});

  @override
  State<_AddTaskDialog> createState() => _AddTaskDialogState();
}

class _AddTaskDialogState extends State<_AddTaskDialog> {
  final _titleController = TextEditingController();
  final _equipmentController = TextEditingController();
  TaskPriority _priority = TaskPriority.medium;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      backgroundColor: AppColors.surface,
      title: const Text('إضافة مهمة صيانة'),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _titleController,
            textAlign: TextAlign.right,
            decoration: const InputDecoration(labelText: 'عنوان المهمة'),
          ),
          const SizedBox(height: 12),
          TextField(
            controller: _equipmentController,
            textAlign: TextAlign.right,
            decoration: const InputDecoration(labelText: 'المعدة'),
          ),
          const SizedBox(height: 12),
          DropdownButtonFormField<TaskPriority>(
            initialValue: _priority,
            decoration: const InputDecoration(labelText: 'الأولوية'),
            items: TaskPriority.values
                .map((p) => DropdownMenuItem(value: p, child: Text(p.label)))
                .toList(),
            onChanged: (v) => setState(() => _priority = v ?? _priority),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.pop(context), child: const Text('إلغاء')),
        ElevatedButton(
          onPressed: () {
            if (_titleController.text.trim().isEmpty) return;
            widget.onAdd(MaintenanceTask(
              id: DateTime.now().millisecondsSinceEpoch.toString(),
              title: _titleController.text.trim(),
              equipment: _equipmentController.text.trim().isEmpty ? 'غير محدد' : _equipmentController.text.trim(),
              dueDate: DateTime.now().add(const Duration(days: 2)),
              priority: _priority,
            ));
            Navigator.pop(context);
          },
          child: const Text('إضافة'),
        ),
      ],
    );
  }
}
