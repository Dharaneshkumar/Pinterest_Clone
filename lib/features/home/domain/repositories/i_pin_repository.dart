import '../entities/pin_entity.dart';

abstract class IPinRepository {
  Future<List<PinEntity>> getCuratedPins(int page, int perPage);
  Future<List<PinEntity>> searchPins(String query, int page, int perPage);
}
