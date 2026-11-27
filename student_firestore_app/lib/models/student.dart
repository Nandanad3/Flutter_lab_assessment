class Student {
  final String id;
  final String name;
  final String rollNo;

  Student({
    required this.id,
    required this.name,
    required this.rollNo,
  });

  factory Student.fromFirestore(String id, Map<String, dynamic> data) {
    return Student(
      id: id,
      name: data['name'] ?? '',
      rollNo: data['rollNo'] ?? '',
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'rollNo': rollNo,
    };
  }
}