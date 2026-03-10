class Event {
  final int id;
  final String title;
  final String club;
  final String venue;
  final String time;
  final String duration;
  final String? description;
  final String? imageUrl;
  final DateTime createdAt;

  Event({
    required this.id,
    required this.title,
    required this.club,
    required this.venue,
    required this.time,
    required this.duration,
    this.description,
    this.imageUrl,
    required this.createdAt,
  });

  factory Event.fromJson(Map<String, dynamic> json) {
    return Event(
      id: json['id'],
      title: json['title'],
      club: json['club'],
      venue: json['venue'],
      time: json['time'],
      duration: json['duration'],
      description: json['description'],
      imageUrl: json['image_url'],
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'club': club,
      'venue': venue,
      'time': time,
      'duration': duration,
      'description': description,
      'image_url': imageUrl,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
