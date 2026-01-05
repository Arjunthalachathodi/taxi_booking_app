import '../../domain/repositories/car_repository.dart';
import '../models/car_model.dart';
import '../data_sources/car_remote_data_source.dart';
import '../data_sources/car_local_data_source.dart';

class CarRepositoryImpl implements CarRepository {
  final CarRemoteDataSource _remoteDataSource;
  final CarLocalDataSource _localDataSource;

  CarRepositoryImpl(this._remoteDataSource, this._localDataSource);

  @override
  Future<List<CarModel>> getCars() async {
    final cars = await _remoteDataSource.getCars();
    return await _updateFavoriteStatus(cars);
  }

  @override
  Future<List<CarModel>> getCarsByCategory(String category) async {
    final cars = await _remoteDataSource.getCarsByCategory(category);
    return await _updateFavoriteStatus(cars);
  }

  @override
  Future<CarModel> getCarById(String id) async {
    final cars = await _remoteDataSource.getCars();
    final car = cars.firstWhere((car) => car.id == id);
    final isFavorite = await _localDataSource.isFavorite(id);
    return car.copyWith(isFavorite: isFavorite);
  }

  @override
  Future<List<CarModel>> searchCars(String query) async {
    final cars = await _remoteDataSource.searchCars(query);
    return await _updateFavoriteStatus(cars);
  }

  @override
  Future<List<CarModel>> getPopularCars() async {
    final cars = await _remoteDataSource.getCars();
    final popularCars = cars.where((car) => car.rating >= 4.5).toList();
    return await _updateFavoriteStatus(popularCars);
  }

  @override
  Future<bool> toggleFavorite(String carId) async {
    final isFavorite = await _localDataSource.isFavorite(carId);
    if (isFavorite) {
      return await _localDataSource.removeFromFavorites(carId);
    } else {
      return await _localDataSource.addToFavorites(carId);
    }
  }

  @override
  Future<List<CarModel>> getFavoriteCars() async {
    final favoriteIds = await _localDataSource.getFavoriteCarIds();
    final allCars = await _remoteDataSource.getCars();
    return allCars
        .where((car) => favoriteIds.contains(car.id))
        .map((car) => car.copyWith(isFavorite: true))
        .toList();
  }

  Future<List<CarModel>> _updateFavoriteStatus(List<CarModel> cars) async {
    final favoriteIds = await _localDataSource.getFavoriteCarIds();
    return cars.map((car) {
      return car.copyWith(isFavorite: favoriteIds.contains(car.id));
    }).toList();
  }
}
