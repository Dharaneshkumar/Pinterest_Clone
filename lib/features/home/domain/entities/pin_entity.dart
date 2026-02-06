class PinEntity {
  final String id;
  final String imageUrl;
  final String title;
  final String photographer;
  final String photographerUrl;
  final double aspectRatio;
  final bool isLiked;

  PinEntity({
    required this.id,
    required this.imageUrl,
    required this.title,
    required this.photographer,
    required this.photographerUrl,
    required this.aspectRatio,
    this.isLiked = false,
  });

  PinEntity copyWith({
    String? id,
    String? imageUrl,
    String? title,
    String? photographer,
    String? photographerUrl,
    double? aspectRatio,
    bool? isLiked,
  }) {
    return PinEntity(
      id: id ?? this.id,
      imageUrl: imageUrl ?? this.imageUrl,
      title: title ?? this.title,
      photographer: photographer ?? this.photographer,
      photographerUrl: photographerUrl ?? this.photographerUrl,
      aspectRatio: aspectRatio ?? this.aspectRatio,
      isLiked: isLiked ?? this.isLiked,
    );
  }
}
