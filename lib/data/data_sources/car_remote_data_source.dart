import '../models/car_model.dart';
import '../../services/api_service.dart';
import '../../constants/api_endpoints.dart';

class CarRemoteDataSource {
  final ApiService _apiService;

  CarRemoteDataSource(this._apiService);

  Future<List<CarModel>> getCars() async {
    try {
      final response = await _apiService.get(ApiEndpoints.cars);
      final List<dynamic> carsJson = response['data'] ?? [];
      return carsJson.map((json) => CarModel.fromJson(json)).toList();
    } catch (e) {
      return _getMockCars();
    }
  }

  Future<List<CarModel>> getCarsByCategory(String category) async {
    try {
      final endpoint = ApiEndpoints.replacePathParams(
        ApiEndpoints.carsByCategory,
        {'category': category},
      );
      final response = await _apiService.get(endpoint);
      final List<dynamic> carsJson = response['data'] ?? [];
      return carsJson.map((json) => CarModel.fromJson(json)).toList();
    } catch (e) {
      return _getMockCars().where((car) => car.type == category).toList();
    }
  }

  Future<List<CarModel>> searchCars(String query) async {
    try {
      final response = await _apiService.get(
        ApiEndpoints.searchCars,
        queryParams: {'q': query},
      );
      final List<dynamic> carsJson = response['data'] ?? [];
      return carsJson.map((json) => CarModel.fromJson(json)).toList();
    } catch (e) {
      return _getMockCars()
          .where((car) =>
              car.name.toLowerCase().contains(query.toLowerCase()) ||
              car.brand.toLowerCase().contains(query.toLowerCase()))
          .toList();
    }
  }

  List<CarModel> _getMockCars() {
    return [
      CarModel(
        id: '1',
        name: 'Tesla Model 3',
        brand: 'Tesla',
        type: 'Electric',
        pricePerDay: 89.99,
        rating: 4.8,
        reviewCount: 245,
        images: [],
        description: 'Premium electric sedan with autopilot features',
        specifications: CarSpecifications(
          seats: 5,
          transmission: 'Automatic',
          fuelType: 'Electric',
          mileage: '350 km',
          engineCapacity: 'Electric Motor',
          year: 2023,
          color: 'White',
        ),
        features: ['Autopilot', 'Premium Sound', 'Glass Roof', 'Heated Seats'],
      ),
      CarModel(
        id: '2',
        name: 'BMW X5',
        brand: 'BMW',
        type: 'SUV',
        pricePerDay: 129.99,
        rating: 4.9,
        reviewCount: 189,
        images: [],
        description: 'Luxury SUV with premium features',
        specifications: CarSpecifications(
          seats: 7,
          transmission: 'Automatic',
          fuelType: 'Petrol',
          mileage: '12 km/l',
          engineCapacity: '3.0L',
          year: 2023,
          color: 'Black',
        ),
        features: ['Leather Seats', 'Sunroof', 'Navigation', 'Parking Assist'],
      ),
      CarModel(
        id: '3',
        name: 'Mercedes-Benz C-Class',
        brand: 'Mercedes-Benz',
        type: 'Sedan',
        pricePerDay: 99.99,
        rating: 4.7,
        reviewCount: 312,
        images: [],
        description: 'Elegant sedan with cutting-edge technology',
        specifications: CarSpecifications(
          seats: 5,
          transmission: 'Automatic',
          fuelType: 'Diesel',
          mileage: '15 km/l',
          engineCapacity: '2.0L',
          year: 2023,
          color: 'Silver',
        ),
        features: [
          'MBUX System',
          'LED Lights',
          'Cruise Control',
          'Wireless Charging'
        ],
      ),
    ];
  }
}
