class Announcement {
  final int id;
  final String title;
  final String content;
  final String? category;
  final DateTime createdAt;
  final bool isPinned;

  Announcement({
    required this.id,
    required this.title,
    required this.content,
    this.category,
    required this.createdAt,
    this.isPinned = false,
  });

  factory Announcement.fromJson(Map<String, dynamic> json) {
    return Announcement(
      id: json['id'],
      title: json['title'],
      content: json['content'],
      category: json['category'],
      createdAt: DateTime.parse(json['created_at']),
      isPinned: json['is_pinned'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'content': content,
      'category': category,
      'created_at': createdAt.toIso8601String(),
      'is_pinned': isPinned,
    };
  }
}
