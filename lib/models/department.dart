class Department {
  final int? id;
  final String name;

  const Department({this.id, required this.name});

  Map<String, Object?> toMap() => {'id': id, 'name': name};

  factory Department.fromMap(Map<String, Object?> map) =>
      Department(id: map['id'] as int, name: map['name'] as String);
}
