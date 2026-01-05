import '../../services/storage_service.dart';

class CarLocalDataSource {
  final StorageService _storageService;

  CarLocalDataSource(this._storageService);

  Future<List<String>> getFavoriteCarIds() async {
    return _storageService.getStringList(StorageKeys.favorites) ?? [];
  }

  Future<bool> addToFavorites(String carId) async {
    final favorites = await getFavoriteCarIds();
    if (!favorites.contains(carId)) {
      favorites.add(carId);
      return await _storageService.saveStringList(
          StorageKeys.favorites, favorites);
    }
    return true;
  }

  Future<bool> removeFromFavorites(String carId) async {
    final favorites = await getFavoriteCarIds();
    favorites.remove(carId);
    return await _storageService.saveStringList(
        StorageKeys.favorites, favorites);
  }

  Future<bool> isFavorite(String carId) async {
    final favorites = await getFavoriteCarIds();
    return favorites.contains(carId);
  }
}
