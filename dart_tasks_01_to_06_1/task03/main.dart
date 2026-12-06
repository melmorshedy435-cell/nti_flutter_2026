void main() {
  final List<String> scans = [
    'ali',
    'sara',
    'mona',
    'ghost',
    'sara',
    'omar',
    'ali',
  ];

  final List<String> registered = [
    'ali',
    'sara',
    'mona',
    'omar',
    'hassan',
  ];

  final Set<String> present = scans.toSet();

  final Set<String> unregistered = present
      .where((name) => !registered.contains(name))
      .toSet();

  final List<String> absent = registered
      .where((name) => !present.contains(name))
      .toList();

  final bool allNamesLongerThanTwo =
      present.every((name) => name.length > 2);

  final bool anyoneStartsWithS =
      present.any((name) => name.toLowerCase().startsWith('s'));

  final int registeredPresent =
      present.where((name) => registered.contains(name)).length;

  final double attendancePercentage =
      registered.isEmpty ? 0 : registeredPresent / registered.length * 100;

  print('Scans: ${scans.length} | Real attendance: ${present.length}');
  print('Not registered: $unregistered');
  print('Absent: $absent');
  print('All names longer than 2 letters? $allNamesLongerThanTwo');
  print("Anyone starts with 's'? $anyoneStartsWithS");
  print('Attendance percentage: ${attendancePercentage.toStringAsFixed(1)}%');
}
