class Job {
  final String id;
  final String position;
  final String company;
  final String description;

  const Job({
    required this.id,
    required this.position,
    required this.company,
    required this.description,
  });

  factory Job.fromJson(Map<String, dynamic> json) {
    return Job(
      id: json['id'].toString(),
      // Memetakan 'title' dari API ke properti 'position' di Flutter
      position: (json['title'] ?? '') as String,
      // Memetakan 'category' dari API ke properti 'company' di Flutter
      company: (json['category'] ?? '') as String,
      description: (json['description'] ?? '') as String,
    );
  }
}