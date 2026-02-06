import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/pin_entity.dart';
import '../../domain/repositories/i_pin_repository.dart';
import '../../data/repositories/pin_repository.dart';
import '../../../../core/services/network_service.dart';

// State definition
class HomeState {
  final List<PinEntity> pins;
  final bool isLoading;
  final String? error;
  final int currentPage;

  HomeState({
    this.pins = const [],
    this.isLoading = false,
    this.error,
    this.currentPage = 1,
  });

  HomeState copyWith({
    List<PinEntity>? pins,
    bool? isLoading,
    String? error,
    int? currentPage,
  }) {
    return HomeState(
      pins: pins ?? this.pins,
      isLoading: isLoading ?? this.isLoading,
      error: error,
      currentPage: currentPage ?? this.currentPage,
    );
  }
}

// Repository Provider
final pinRepositoryProvider = Provider<IPinRepository>((ref) {
  return PinRepository(ref.watch(networkServiceProvider));
});

// Notifier
class HomeNotifier extends StateNotifier<HomeState> {
  final IPinRepository _repository;

  HomeNotifier(this._repository) : super(HomeState()) {
    fetchPins();
  }

  Future<void> fetchPins({bool refresh = false}) async {
    if (state.isLoading) return;

    if (refresh) {
      state = state.copyWith(isLoading: true, currentPage: 1, pins: []);
    } else {
      state = state.copyWith(isLoading: true);
    }

    try {
      final newPins = await _repository.getCuratedPins(state.currentPage, 20);
      state = state.copyWith(
        pins: refresh ? newPins : [...state.pins, ...newPins],
        isLoading: false,
        currentPage: state.currentPage + 1,
      );
    } catch (e) {
      state = state.copyWith(isLoading: false, error: e.toString());
    }
  }

  void loadMore() {
    if (!state.isLoading) {
      fetchPins();
    }
  }
}

// State Provider
final homeProvider = StateNotifierProvider<HomeNotifier, HomeState>((ref) {
  return HomeNotifier(ref.watch(pinRepositoryProvider));
});
