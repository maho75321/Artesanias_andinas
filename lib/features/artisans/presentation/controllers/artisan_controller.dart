import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/artisan_entity.dart';
import '../../domain/usecases/get_artisans_usecase.dart';
import '../../../../core/di/injection_container.dart';

final artisanProvider =
    StateNotifierProvider<ArtisanController, AsyncValue<List<ArtisanEntity>>>(
  (ref) => ArtisanController(sl()),
);

class ArtisanController extends StateNotifier<AsyncValue<List<ArtisanEntity>>> {
  final GetArtisansUseCase getArtisans;

  ArtisanController(this.getArtisans) : super(const AsyncLoading()) {
    loadArtisans();
  }

  List<ArtisanEntity> _localArtisans = [];

  Future<void> loadArtisans() async {
    final result = await getArtisans(NoParams());

    result.fold(
      (failure) => state = AsyncError(failure.message, StackTrace.current),
      (data) {
        _localArtisans = data;
        state = AsyncData(_localArtisans);
      },
    );
  }

  // 🔥 NUEVO MÉTODO
  void addArtisan(ArtisanEntity artisan) {
    _localArtisans = [..._localArtisans, artisan];
    state = AsyncData(_localArtisans);
  }
}