class Pin {
  final String id;
  final String imageUrl;
  final String title;
  final String description;
  final String authorName;
  final String authorAvatar;
  final int likes;
  final int saves;
  final List<String> tags;
  final double aspectRatio;
  bool isSaved;
  bool isLiked;

  Pin({
    required this.id,
    required this.imageUrl,
    required this.title,
    required this.description,
    required this.authorName,
    required this.authorAvatar,
    required this.likes,
    required this.saves,
    required this.tags,
    this.aspectRatio = 1.0,
    this.isSaved = false,
    this.isLiked = false,
  });

  factory Pin.fromJson(Map<String, dynamic> json) {
    return Pin(
      id: json['id'] ?? '',
      imageUrl: json['imageUrl'] ?? '',
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      authorName: json['authorName'] ?? '',
      authorAvatar: json['authorAvatar'] ?? '',
      likes: json['likes'] ?? 0,
      saves: json['saves'] ?? 0,
      tags: List<String>.from(json['tags'] ?? []),
      aspectRatio: (json['aspectRatio'] ?? 1.0).toDouble(),
      isSaved: json['isSaved'] ?? false,
      isLiked: json['isLiked'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'imageUrl': imageUrl,
      'title': title,
      'description': description,
      'authorName': authorName,
      'authorAvatar': authorAvatar,
      'likes': likes,
      'saves': saves,
      'tags': tags,
      'aspectRatio': aspectRatio,
      'isSaved': isSaved,
      'isLiked': isLiked,
    };
  }

  Pin copyWith({
    String? id,
    String? imageUrl,
    String? title,
    String? description,
    String? authorName,
    String? authorAvatar,
    int? likes,
    int? saves,
    List<String>? tags,
    double? aspectRatio,
    bool? isSaved,
    bool? isLiked,
  }) {
    return Pin(
      id: id ?? this.id,
      imageUrl: imageUrl ?? this.imageUrl,
      title: title ?? this.title,
      description: description ?? this.description,
      authorName: authorName ?? this.authorName,
      authorAvatar: authorAvatar ?? this.authorAvatar,
      likes: likes ?? this.likes,
      saves: saves ?? this.saves,
      tags: tags ?? this.tags,
      aspectRatio: aspectRatio ?? this.aspectRatio,
      isSaved: isSaved ?? this.isSaved,
      isLiked: isLiked ?? this.isLiked,
    );
  }
}
