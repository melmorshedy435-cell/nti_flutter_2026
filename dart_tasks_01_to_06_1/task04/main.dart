void main() {
  List<String> names = ['Alice', 'Bob', 'Charlie', 'Dina', 'Essam'];
  List<int> grades = [85, 92, 41, 74, 63];

  // Combine the two lists.
  Map<String, int> students = Map.fromIterables(names, grades);

  // Create a new map with 5 grace marks, capped at 100.
  Map<String, int> afterBonus = students.map(
    (name, grade) => MapEntry(name, (grade + 5).clamp(0, 100)),
  );

  print('After bonus: $afterBonus');

  // Assign grades using if / else if.
  afterBonus.forEach((name, grade) {
    String result;

    if (grade >= 85) {
      result = 'Excellent';
    } else if (grade >= 75) {
      result = 'Very good';
    } else if (grade >= 65) {
      result = 'Good';
    } else if (grade >= 50) {
      result = 'Pass';
    } else {
      result = 'Fail';
    }

    print('$name: $result');
  });

  // Assign the same grades using switch on grade ~/ 10.
  print('\nUsing switch:');
  afterBonus.forEach((name, grade) {
    String result;

    switch (grade ~/ 10) {
      case 10:
      case 9:
        result = 'Excellent';
        break;
      case 8:
        result = grade >= 85 ? 'Excellent' : 'Very good';
        break;
      case 7:
        result = 'Very good';
        break;
      case 6:
        result = 'Good';
        break;
      case 5:
        result = 'Pass';
        break;
      default:
        result = 'Fail';
    }

    print('$name: $result');
  });

  // Convert to List<MapEntry> and sort descending by grade.
  List<MapEntry<String, int>> sortedStudents =
      afterBonus.entries.toList();

  sortedStudents.sort((a, b) => b.value.compareTo(a.value));

  print('\nTop 3:');
  for (int i = 0; i < 3 && i < sortedStudents.length; i++) {
    print('${i + 1}) ${sortedStudents[i].key} ${sortedStudents[i].value}');
  }

  // Make a copy and remove failing students.
  Map<String, int> honorList = Map.from(afterBonus);
  honorList.removeWhere((name, grade) => grade < 50);

  print('Honor list: $honorList');
}
