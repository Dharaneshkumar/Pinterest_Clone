import '../../domain/repositories/i_pin_repository.dart';
import '../../domain/entities/pin_entity.dart';
import '../models/pin_model.dart';
import '../../../../core/services/network_service.dart';

class PinRepository implements IPinRepository {
  final NetworkService _networkService;

  PinRepository(this._networkService);

  @override
  Future<List<PinEntity>> getCuratedPins(int page, int perPage) async {
    // Simulate network delay for realism
    await Future.delayed(const Duration(milliseconds: 500));
    return _getMockPins();
  }

  List<PinEntity> _getMockPins() {
    return List.generate(10, (index) {
      final id = index + 1;
      // Random aspect ratio between 0.7 and 1.5
      final aspectRatio = 0.7 + (index % 3) * 0.4; 
      final height = (400 / aspectRatio).round();
      
      return PinEntity(
        id: 'mock_$id',
        imageUrl: 'https://picsum.photos/400/$height?random=$id',
        title: 'Creative Pin $id',
        photographer: 'Creator $id',
        photographerUrl: '',
        aspectRatio: aspectRatio,
      );
    });
  }

  @override
  Future<List<PinEntity>> searchPins(String query, int page, int perPage) async {
    final response = await _networkService.get(
      'search',
      queryParameters: {
        'query': query,
        'page': page,
        'per_page': perPage,
      },
    );

    final data = response.data['photos'] as List;
    return data.map((json) => PinModel.fromJson(json)).toList();
  }
}
