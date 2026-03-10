class Club {
  final int id;
  final String name;
  final String description;
  final String category;
  final String presidentName;
  final String contactEmail;
  final String? imageUrl;
  final int membersCount;
  final bool isActive;
  final DateTime createdAt;

  Club({
    required this.id,
    required this.name,
    required this.description,
    required this.category,
    required this.presidentName,
    required this.contactEmail,
    this.imageUrl,
    required this.membersCount,
    required this.isActive,
    required this.createdAt,
  });

  factory Club.fromJson(Map<String, dynamic> json) {
    return Club(
      id: json['id'],
      name: json['name'],
      description: json['description'] ?? '',
      category: json['category'] ?? '',
      presidentName: json['president_name'] ?? '',
      contactEmail: json['contact_email'] ?? '',
      imageUrl: json['image_url'],
      membersCount: json['members_count'] ?? 0,
      isActive: json['is_active'] ?? true,
      createdAt: DateTime.parse(json['created_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'category': category,
      'president_name': presidentName,
      'contact_email': contactEmail,
      'image_url': imageUrl,
      'members_count': membersCount,
      'is_active': isActive,
      'created_at': createdAt.toIso8601String(),
    };
  }
}
