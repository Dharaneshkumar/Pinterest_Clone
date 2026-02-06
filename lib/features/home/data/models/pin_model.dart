import '../../domain/entities/pin_entity.dart';

class PinModel extends PinEntity {
  PinModel({
    required super.id,
    required super.imageUrl,
    required super.title,
    required super.photographer,
    required super.photographerUrl,
    required super.aspectRatio,
    super.isLiked,
  });

  factory PinModel.fromJson(Map<String, dynamic> json) {
    // Pexels API structure
    final src = json['src'] as Map<String, dynamic>;
    final width = (json['width'] as num).toDouble();
    final height = (json['height'] as num).toDouble();
    
    return PinModel(
      id: json['id'].toString(),
      imageUrl: src['large2x'] ?? src['large'] ?? '',
      title: json['alt'] ?? 'Untitled',
      photographer: json['photographer'] ?? 'Unknown',
      photographerUrl: json['photographer_url'] ?? '',
      aspectRatio: width / height,
    );
  }
}
