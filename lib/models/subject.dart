class Subject {
  final String id;
  final String name;
  final String code;
  final String professor;
  final int totalClasses;
  final int attendedClasses;

  Subject({
    required this.id,
    required this.name,
    required this.code,
    required this.professor,
    this.totalClasses = 0,
    this.attendedClasses = 0,
  });

  double get attendancePercentage {
    if (totalClasses == 0) return 100;
    return (attendedClasses / totalClasses) * 100;
  }
}
