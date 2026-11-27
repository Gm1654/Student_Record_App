class Student {
  final int? id;
  final String name;
  final String rollNumber;
  final String department;
  final double gpa;

  const Student({
    this.id,
    required this.name,
    required this.rollNumber,
    required this.department,
    required this.gpa,
  });

  Map<String, Object?> toMap() => {
        'id': id,
        'name': name,
        'roll_number': rollNumber,
        'department': department,
        'gpa': gpa,
      };

  factory Student.fromMap(Map<String, Object?> map) => Student(
        id: map['id'] as int,
        name: map['name'] as String,
        rollNumber: map['roll_number'] as String,
        department: map['department'] as String,
        gpa: (map['gpa'] as num).toDouble(),
      );
}
