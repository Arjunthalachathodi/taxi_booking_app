import '../../data/models/car_model.dart';

abstract class CarRepository {
  Future<List<CarModel>> getCars();

  Future<List<CarModel>> getCarsByCategory(String category);

  Future<CarModel> getCarById(String id);

  Future<List<CarModel>> searchCars(String query);

  Future<List<CarModel>> getPopularCars();

  Future<bool> toggleFavorite(String carId);

  Future<List<CarModel>> getFavoriteCars();
}
