class Task {
  final String id;
  String title; // 'final' hata diya taake edit ho sake
  String category; // 'final' hata diya
  DateTime date;
  bool isDone;

  Task({
    required this.id,
    required this.title,
    required this.category,
    required this.date,
    this.isDone = false,
  });

  // Supabase mapping (Jo humne pehle discuss kiya tha)
  factory Task.fromMap(Map<String, dynamic> map) {
    return Task(
      id: map['id'].toString(),
      title: map['title'] ?? 'No Title',
      category: map['category'] ?? 'General',
      // Date format check karein
      date: DateTime.parse(map['date'] ?? DateTime.now().toIso8601String()),
      isDone: map['is_done'] ?? false, // Check karein database mein 'is_done' hai ya 'isdone'
    );
  }
}