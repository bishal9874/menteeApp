class Problem {
  final int id;
  final String title;
  final String description;
  final String subject;
  final String category;
  final String status;
  final String? resolvedBy;
  final String? createdDate;

  Problem({
    required this.id,
    required this.title,
    required this.description,
    required this.subject,
    required this.category,
    required this.status,
    this.resolvedBy,
    this.createdDate,
  });

  factory Problem.fromJson(Map<String, dynamic> json) {
    return Problem(
      id: json['id'],
      title: json['title'],
      description: json['description'],
      subject: json['subject'] ?? 'General',
      category: json['category'] ?? 'General',
      status: json['status'],
      resolvedBy: json['resolved_by'],
      createdDate: json['created_at'],
    );
  }
}
