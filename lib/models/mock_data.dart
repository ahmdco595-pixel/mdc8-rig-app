import 'rig_models.dart';

/// مصدر بيانات وهمي مؤقت — لاحقًا تقدر تستبدله بأي API حقيقي
/// من غير ما تلمس الشاشات، لأن الشاشات كلها بتقرأ من هنا.
class MockData {
  static final Rig rig = Rig(
    id: 'MDC-8',
    name: 'MDC 8',
    location: 'حقل الصحراء الغربية',
    status: RigStatus.drilling,
    depth: 2450,
    rpm: 120,
    mudPressure: 3200,
    temperature: 68,
  );

  static final List<MaintenanceTask> tasks = [
    MaintenanceTask(
      id: 't1',
      title: 'فحص مضخة الطين',
      equipment: 'Mud Pump #1',
      dueDate: DateTime.now().add(const Duration(days: 1)),
      priority: TaskPriority.high,
    ),
    MaintenanceTask(
      id: 't2',
      title: 'تغيير زيت المحرك',
      equipment: 'Engine #2',
      dueDate: DateTime.now().add(const Duration(days: 3)),
      priority: TaskPriority.medium,
    ),
    MaintenanceTask(
      id: 't3',
      title: 'فحص كابلات الرافعة',
      equipment: 'Draw Works',
      dueDate: DateTime.now().subtract(const Duration(days: 1)),
      priority: TaskPriority.critical,
    ),
    MaintenanceTask(
      id: 't4',
      title: 'صيانة دورية للمولد',
      equipment: 'Generator #1',
      dueDate: DateTime.now().add(const Duration(days: 7)),
      priority: TaskPriority.low,
    ),
  ];

  static final List<CrewMember> crew = [
    CrewMember(id: 'c1', name: 'محمد عبد الله', role: 'مشرف الحفر', shift: 'نهاري', isOnSite: true, phone: '01000000001'),
    CrewMember(id: 'c2', name: 'أحمد سيد', role: 'مهندس صيانة', shift: 'نهاري', isOnSite: true, phone: '01000000002'),
    CrewMember(id: 'c3', name: 'خالد إبراهيم', role: 'فني كهرباء', shift: 'ليلي', isOnSite: false, phone: '01000000003'),
    CrewMember(id: 'c4', name: 'يوسف كمال', role: 'عامل حفارة', shift: 'ليلي', isOnSite: false, phone: '01000000004'),
    CrewMember(id: 'c5', name: 'عمر حسن', role: 'مسؤول السلامة', shift: 'نهاري', isOnSite: true, phone: '01000000005'),
  ];

  static final List<RigAlert> alerts = [
    RigAlert(
      id: 'a1',
      message: 'ارتفاع في ضغط الطين عن الحد الطبيعي',
      level: AlertLevel.critical,
      time: DateTime.now().subtract(const Duration(minutes: 12)),
    ),
    RigAlert(
      id: 'a2',
      message: 'موعد صيانة كابلات الرافعة متأخر',
      level: AlertLevel.warning,
      time: DateTime.now().subtract(const Duration(hours: 2)),
    ),
    RigAlert(
      id: 'a3',
      message: 'تم استلام تقرير الوردية الليلية',
      level: AlertLevel.info,
      time: DateTime.now().subtract(const Duration(hours: 5)),
      isRead: true,
    ),
  ];

  /// بيانات وهمية لعمق الحفر خلال آخر 7 أيام — تُستخدم في الرسم البياني بالتقارير
  static final List<double> depthLast7Days = [1800, 1950, 2050, 2150, 2300, 2380, 2450];
}
