import 'package:flutter/material.dart';

enum RigStatus { drilling, maintenance, idle, alarm }

extension RigStatusX on RigStatus {
  String get label {
    switch (this) {
      case RigStatus.drilling:
        return 'يعمل - حفر';
      case RigStatus.maintenance:
        return 'صيانة';
      case RigStatus.idle:
        return 'متوقف';
      case RigStatus.alarm:
        return 'إنذار';
    }
  }

  Color get color {
    switch (this) {
      case RigStatus.drilling:
        return const Color(0xFF22C55E);
      case RigStatus.maintenance:
        return const Color(0xFFF59E0B);
      case RigStatus.idle:
        return const Color(0xFF94A3B8);
      case RigStatus.alarm:
        return const Color(0xFFEF4444);
    }
  }
}

class Rig {
  final String id;
  final String name;
  final String location;
  RigStatus status;
  double depth; // متر
  double rpm;
  double mudPressure; // psi
  double temperature; // مئوية

  Rig({
    required this.id,
    required this.name,
    required this.location,
    required this.status,
    required this.depth,
    required this.rpm,
    required this.mudPressure,
    required this.temperature,
  });
}

enum TaskPriority { low, medium, high, critical }

extension TaskPriorityX on TaskPriority {
  String get label {
    switch (this) {
      case TaskPriority.low:
        return 'منخفضة';
      case TaskPriority.medium:
        return 'متوسطة';
      case TaskPriority.high:
        return 'عالية';
      case TaskPriority.critical:
        return 'حرجة';
    }
  }

  Color get color {
    switch (this) {
      case TaskPriority.low:
        return const Color(0xFF22C55E);
      case TaskPriority.medium:
        return const Color(0xFF3B82F6);
      case TaskPriority.high:
        return const Color(0xFFF59E0B);
      case TaskPriority.critical:
        return const Color(0xFFEF4444);
    }
  }
}

class MaintenanceTask {
  final String id;
  String title;
  String equipment;
  DateTime dueDate;
  TaskPriority priority;
  bool isDone;

  MaintenanceTask({
    required this.id,
    required this.title,
    required this.equipment,
    required this.dueDate,
    required this.priority,
    this.isDone = false,
  });
}

class CrewMember {
  final String id;
  final String name;
  final String role;
  final String shift; // نهاري / ليلي
  final bool isOnSite;
  final String phone;

  CrewMember({
    required this.id,
    required this.name,
    required this.role,
    required this.shift,
    required this.isOnSite,
    required this.phone,
  });
}

enum AlertLevel { info, warning, critical }

extension AlertLevelX on AlertLevel {
  Color get color {
    switch (this) {
      case AlertLevel.info:
        return const Color(0xFF06B6D4);
      case AlertLevel.warning:
        return const Color(0xFFF59E0B);
      case AlertLevel.critical:
        return const Color(0xFFEF4444);
    }
  }

  IconData get icon {
    switch (this) {
      case AlertLevel.info:
        return Icons.info_rounded;
      case AlertLevel.warning:
        return Icons.warning_rounded;
      case AlertLevel.critical:
        return Icons.error_rounded;
    }
  }
}

class RigAlert {
  final String id;
  final String message;
  final AlertLevel level;
  final DateTime time;
  bool isRead;

  RigAlert({
    required this.id,
    required this.message,
    required this.level,
    required this.time,
    this.isRead = false,
  });
}
