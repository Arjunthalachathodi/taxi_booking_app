import 'package:flutter/foundation.dart';
import '../data/models/car_model.dart';

class CarProvider extends ChangeNotifier {
  List<CarModel> _cars = [];
  CarModel? _selectedCar;
  String _selectedCategory = 'All';
  bool _isLoading = false;

  List<CarModel> get cars => _cars;
  CarModel? get selectedCar => _selectedCar;
  String get selectedCategory => _selectedCategory;
  bool get isLoading => _isLoading;

  List<CarModel> get filteredCars {
    if (_selectedCategory == 'All') {
      return _cars;
    }
    return _cars.where((car) => car.type == _selectedCategory).toList();
  }

  List<CarModel> get favoriteCars {
    return _cars.where((car) => car.isFavorite).toList();
  }

  Future<void> loadCars() async {
    _isLoading = true;
    notifyListeners();

    
    await Future.delayed(const Duration(milliseconds: 500));

    _cars = _getMockCars();
    _isLoading = false;
    notifyListeners();
  }

  void selectCar(CarModel car) {
    _selectedCar = car;
    notifyListeners();
  }

  void setCategory(String category) {
    _selectedCategory = category;
    notifyListeners();
  }

  void toggleFavorite(String carId) {
    final index = _cars.indexWhere((car) => car.id == carId);
    if (index != -1) {
      _cars[index] = _cars[index].copyWith(
        isFavorite: !_cars[index].isFavorite,
      );

      if (_selectedCar?.id == carId) {
        _selectedCar = _cars[index];
      }

      notifyListeners();
    }
  }

  List<CarModel> searchCars(String query) {
    if (query.isEmpty) return filteredCars;

    return _cars.where((car) {
      return car.name.toLowerCase().contains(query.toLowerCase()) ||
          car.brand.toLowerCase().contains(query.toLowerCase());
    }).toList();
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
        images: ['assets/images/car3.jpg'],
        description:
            'Premium electric sedan with autopilot features and cutting-edge technology.',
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
        isAvailable: true,
      ),
      CarModel(
        id: '2',
        name: 'BMW X5',
        brand: 'BMW',
        type: 'SUV',
        pricePerDay: 129.99,
        rating: 4.9,
        reviewCount: 189,
        images: ['assets/images/car4.jpg'],
        description: 'Luxury SUV with premium features and spacious interior.',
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
        isAvailable: true,
      ),
      CarModel(
        id: '3',
        name: 'Mercedes-Benz C-Class',
        brand: 'Mercedes-Benz',
        type: 'Sedan',
        pricePerDay: 99.99,
        rating: 4.7,
        reviewCount: 312,
        images: ['assets/images/car5.jpg'],
        description: 'Elegant sedan with cutting-edge technology and comfort.',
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
        isAvailable: true,
      ),
      CarModel(
        id: '4',
        name: 'Audi Q7',
        brand: 'Audi',
        type: 'SUV',
        pricePerDay: 139.99,
        rating: 4.8,
        reviewCount: 156,
        images: ['assets/images/car1.jpg'],
        description:
            'Premium SUV with advanced technology and luxury features.',
        specifications: CarSpecifications(
          seats: 7,
          transmission: 'Automatic',
          fuelType: 'Petrol',
          mileage: '11 km/l',
          engineCapacity: '3.0L',
          year: 2023,
          color: 'Blue',
        ),
        features: [
          'Virtual Cockpit',
          'Matrix LED',
          'Adaptive Cruise',
          'Panoramic Roof'
        ],
        isAvailable: true,
      ),
      CarModel(
        id: '5',
        name: 'Toyota Camry',
        brand: 'Toyota',
        type: 'Sedan',
        pricePerDay: 69.99,
        rating: 4.6,
        reviewCount: 428,
        images: ['assets/images/car3.jpg'],
        description:
            'Reliable and comfortable sedan perfect for business trips.',
        specifications: CarSpecifications(
          seats: 5,
          transmission: 'Automatic',
          fuelType: 'Hybrid',
          mileage: '20 km/l',
          engineCapacity: '2.5L',
          year: 2023,
          color: 'Red',
        ),
        features: [
          'Hybrid Engine',
          'Safety Sense',
          'Apple CarPlay',
          'Rear Camera'
        ],
        isAvailable: true,
      ),
      CarModel(
        id: '6',
        name: 'Porsche 911',
        brand: 'Porsche',
        type: 'Luxury',
        pricePerDay: 299.99,
        rating: 5.0,
        reviewCount: 89,
        images: ['assets/images/car2.jpg'],
        description:
            'Iconic sports car with breathtaking performance and style.',
        specifications: CarSpecifications(
          seats: 2,
          transmission: 'Automatic',
          fuelType: 'Petrol',
          mileage: '10 km/l',
          engineCapacity: '3.0L Turbo',
          year: 2024,
          color: 'Yellow',
        ),
        features: ['Sport Chrono', 'PASM', 'Sport Exhaust', 'Carbon Brakes'],
        isAvailable: true,
      ),
      CarModel(
        id: '7',
        name: 'BMW 3 Series',
        brand: 'BMW',
        type: 'Sedan',
        pricePerDay: 79.99,
        rating: 4.7,
        reviewCount: 267,
        images: ['assets/images/car6.jpg'],
        description:
            'Sporty sedan with dynamic performance and premium comfort.',
        specifications: CarSpecifications(
          seats: 5,
          transmission: 'Automatic',
          fuelType: 'Petrol',
          mileage: '14 km/l',
          engineCapacity: '2.0L',
          year: 2023,
          color: 'Blue',
        ),
        features: [
          'Sport Mode',
          'iDrive System',
          'LED Headlights',
          'Parking Sensors'
        ],
        isAvailable: true,
      ),
      CarModel(
        id: '8',
        name: 'Mercedes-Benz AMG',
        brand: 'Mercedes-Benz',
        type: 'Luxury',
        pricePerDay: 249.99,
        rating: 4.9,
        reviewCount: 134,
        images: ['assets/images/car7.jpg'],
        description: 'High-performance luxury sedan with AMG engineering.',
        specifications: CarSpecifications(
          seats: 5,
          transmission: 'Automatic',
          fuelType: 'Petrol',
          mileage: '11 km/l',
          engineCapacity: '4.0L V8',
          year: 2024,
          color: 'White',
        ),
        features: [
          'AMG Performance',
          'Burmester Sound',
          'Air Suspension',
          'Night Package'
        ],
        isAvailable: true,
      ),
      CarModel(
        id: '9',
        name: 'McLaren 720S',
        brand: 'McLaren',
        type: 'Luxury',
        pricePerDay: 499.99,
        rating: 5.0,
        reviewCount: 45,
        images: ['assets/images/car8.jpg'],
        description:
            'Supercar with cutting-edge aerodynamics and extreme performance.',
        specifications: CarSpecifications(
          seats: 2,
          transmission: 'Automatic',
          fuelType: 'Petrol',
          mileage: '8 km/l',
          engineCapacity: '4.0L Twin-Turbo V8',
          year: 2024,
          color: 'White',
        ),
        features: [
          'Carbon Fiber Body',
          'Active Aero',
          'Track Mode',
          'Dihedral Doors'
        ],
        isAvailable: true,
      ),
      CarModel(
        id: '10',
        name: 'Nissan X-Trail',
        brand: 'Nissan',
        type: 'SUV',
        pricePerDay: 59.99,
        rating: 4.5,
        reviewCount: 389,
        images: ['assets/images/car9.jpg'],
        description:
            'Family-friendly SUV with spacious interior and modern features.',
        specifications: CarSpecifications(
          seats: 7,
          transmission: 'Automatic',
          fuelType: 'Petrol',
          mileage: '13 km/l',
          engineCapacity: '2.5L',
          year: 2023,
          color: 'Silver',
        ),
        features: [
          '7 Seats',
          'ProPILOT Assist',
          'Around View Monitor',
          'Roof Rails'
        ],
        isAvailable: true,
      ),
      CarModel(
        id: '11',
        name: 'Rolls-Royce Phantom',
        brand: 'Rolls-Royce',
        type: 'Luxury',
        pricePerDay: 899.99,
        rating: 5.0,
        reviewCount: 23,
        images: ['assets/images/car10.jpg'],
        description:
            'The pinnacle of luxury automobiles with unmatched elegance.',
        specifications: CarSpecifications(
          seats: 5,
          transmission: 'Automatic',
          fuelType: 'Petrol',
          mileage: '7 km/l',
          engineCapacity: '6.75L V12',
          year: 2024,
          color: 'Red',
        ),
        features: [
          'Starlight Headliner',
          'Bespoke Audio',
          'Magic Carpet Ride',
          'Champagne Cooler'
        ],
        isAvailable: true,
      ),
    ];
  }
}
