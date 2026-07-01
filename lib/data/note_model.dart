class Note {
  final int? id;
  final String title;
  final String description;
  final DateTime date; // NEW

  Note({
    this.id,
    required this.title,
    required this.description,
    DateTime? date, // optional so old code doesn't break
  }) : date = date ?? DateTime.now(); // defaults to now if not provided

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'date': date.toIso8601String(), // store as text in SQLite
    };
  }

  factory Note.fromMap(Map<String, dynamic> map) {
    return Note(
      id: map['id'],
      title: map['title'],
      description: map['description'],
      date: DateTime.parse(map['date']), // parse back from text
    );
  }
}