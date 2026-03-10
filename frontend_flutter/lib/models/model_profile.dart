class ModelProfile {
  final int id;
  final String name;
  final String imageUrl;
  final int likes;
  final String? department;
  final String? year;
  final bool isLiked;

  ModelProfile({
    required this.id,
    required this.name,
    required this.imageUrl,
    required this.likes,
    this.department,
    this.year,
    this.isLiked = false,
  });

  factory ModelProfile.fromJson(Map<String, dynamic> json) {
    return ModelProfile(
      id: json['id'],
      name: json['name'],
      imageUrl: json['image_url'],
      likes: json['likes'],
      department: json['department'],
      year: json['year'],
      isLiked: json['is_liked'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'image_url': imageUrl,
      'likes': likes,
      'department': department,
      'year': year,
      'is_liked': isLiked,
    };
  }

  ModelProfile copyWith({
    int? likes,
    bool? isLiked,
  }) {
    return ModelProfile(
      id: id,
      name: name,
      imageUrl: imageUrl,
      likes: likes ?? this.likes,
      department: department,
      year: year,
      isLiked: isLiked ?? this.isLiked,
    );
  }
}
