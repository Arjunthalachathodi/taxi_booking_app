class CarModel {
  final String id;
  final String name;
  final String brand;
  final String type;
  final double pricePerDay;
  final double rating;
  final int reviewCount;
  final List<String> images;
  final String description;
  final CarSpecifications specifications;
  final List<String> features;
  final bool isAvailable;
  final bool isFavorite;

  CarModel({
    required this.id,
    required this.name,
    required this.brand,
    required this.type,
    required this.pricePerDay,
    required this.rating,
    required this.reviewCount,
    required this.images,
    required this.description,
    required this.specifications,
    required this.features,
    this.isAvailable = true,
    this.isFavorite = false,
  });

  factory CarModel.fromJson(Map<String, dynamic> json) {
    return CarModel(
      id: json['id'] ?? '',
      name: json['name'] ?? '',
      brand: json['brand'] ?? '',
      type: json['type'] ?? '',
      pricePerDay: (json['pricePerDay'] ?? 0).toDouble(),
      rating: (json['rating'] ?? 0).toDouble(),
      reviewCount: json['reviewCount'] ?? 0,
      images: List<String>.from(json['images'] ?? []),
      description: json['description'] ?? '',
      specifications: CarSpecifications.fromJson(json['specifications'] ?? {}),
      features: List<String>.from(json['features'] ?? []),
      isAvailable: json['isAvailable'] ?? true,
      isFavorite: json['isFavorite'] ?? false,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'brand': brand,
      'type': type,
      'pricePerDay': pricePerDay,
      'rating': rating,
      'reviewCount': reviewCount,
      'images': images,
      'description': description,
      'specifications': specifications.toJson(),
      'features': features,
      'isAvailable': isAvailable,
      'isFavorite': isFavorite,
    };
  }

  CarModel copyWith({
    String? id,
    String? name,
    String? brand,
    String? type,
    double? pricePerDay,
    double? rating,
    int? reviewCount,
    List<String>? images,
    String? description,
    CarSpecifications? specifications,
    List<String>? features,
    bool? isAvailable,
    bool? isFavorite,
  }) {
    return CarModel(
      id: id ?? this.id,
      name: name ?? this.name,
      brand: brand ?? this.brand,
      type: type ?? this.type,
      pricePerDay: pricePerDay ?? this.pricePerDay,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      images: images ?? this.images,
      description: description ?? this.description,
      specifications: specifications ?? this.specifications,
      features: features ?? this.features,
      isAvailable: isAvailable ?? this.isAvailable,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

class CarSpecifications {
  final int seats;
  final String transmission;
  final String fuelType;
  final String mileage;
  final String engineCapacity;
  final int year;
  final String color;

  CarSpecifications({
    required this.seats,
    required this.transmission,
    required this.fuelType,
    required this.mileage,
    required this.engineCapacity,
    required this.year,
    required this.color,
  });

  factory CarSpecifications.fromJson(Map<String, dynamic> json) {
    return CarSpecifications(
      seats: json['seats'] ?? 0,
      transmission: json['transmission'] ?? '',
      fuelType: json['fuelType'] ?? '',
      mileage: json['mileage'] ?? '',
      engineCapacity: json['engineCapacity'] ?? '',
      year: json['year'] ?? 0,
      color: json['color'] ?? '',
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'seats': seats,
      'transmission': transmission,
      'fuelType': fuelType,
      'mileage': mileage,
      'engineCapacity': engineCapacity,
      'year': year,
      'color': color,
    };
  }
}
