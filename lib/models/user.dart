class User {
  final int id;
  final String name;
  final String email;
  final String department;

  // These fields are optional because:
  // - Students won't have 'faculty_id'
  // - Faculty won't have 'roll_no' or 'batch'
  final String? rollNo;
  final String? facultyId;
  final String? batch;

  User({
    required this.id,
    required this.name,
    required this.email,
    required this.department,
    this.rollNo,
    this.facultyId,
    this.batch,
  });

  // Factory constructor to create a User from JSON
  factory User.fromJson(Map<String, dynamic> json) {
    return User(
      id: json['id'],
      name: json['name'],
      email: json['email'],
      department: json['department'],
      // Map keys match the keys in your Flask 'to_dict()' methods
      rollNo: json['roll_no'],
      facultyId: json['faculty_id'],
      batch: json['batch'],
    );
  }
}
