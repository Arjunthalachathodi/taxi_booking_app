class BookingModel {
  final String id;
  final String carId;
  final String userId;
  final String carName;
  final String carImage;
  final DateTime pickupDate;
  final DateTime returnDate;
  final String pickupLocation;
  final String returnLocation;
  final double pricePerDay;
  final int totalDays;
  final double totalPrice;
  final BookingStatus status;
  final String paymentMethod;
  final DateTime createdAt;

  BookingModel({
    required this.id,
    required this.carId,
    required this.userId,
    required this.carName,
    required this.carImage,
    required this.pickupDate,
    required this.returnDate,
    required this.pickupLocation,
    required this.returnLocation,
    required this.pricePerDay,
    required this.totalDays,
    required this.totalPrice,
    required this.status,
    required this.paymentMethod,
    required this.createdAt,
  });

  factory BookingModel.fromJson(Map<String, dynamic> json) {
    return BookingModel(
      id: json['id'] ?? '',
      carId: json['carId'] ?? '',
      userId: json['userId'] ?? '',
      carName: json['carName'] ?? '',
      carImage: json['carImage'] ?? '',
      pickupDate: DateTime.parse(json['pickupDate']),
      returnDate: DateTime.parse(json['returnDate']),
      pickupLocation: json['pickupLocation'] ?? '',
      returnLocation: json['returnLocation'] ?? '',
      pricePerDay: (json['pricePerDay'] ?? 0).toDouble(),
      totalDays: json['totalDays'] ?? 0,
      totalPrice: (json['totalPrice'] ?? 0).toDouble(),
      status: BookingStatus.fromString(json['status'] ?? 'pending'),
      paymentMethod: json['paymentMethod'] ?? '',
      createdAt: DateTime.parse(json['createdAt']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'carId': carId,
      'userId': userId,
      'carName': carName,
      'carImage': carImage,
      'pickupDate': pickupDate.toIso8601String(),
      'returnDate': returnDate.toIso8601String(),
      'pickupLocation': pickupLocation,
      'returnLocation': returnLocation,
      'pricePerDay': pricePerDay,
      'totalDays': totalDays,
      'totalPrice': totalPrice,
      'status': status.value,
      'paymentMethod': paymentMethod,
      'createdAt': createdAt.toIso8601String(),
    };
  }

  BookingModel copyWith({
    String? id,
    String? carId,
    String? userId,
    String? carName,
    String? carImage,
    DateTime? pickupDate,
    DateTime? returnDate,
    String? pickupLocation,
    String? returnLocation,
    double? pricePerDay,
    int? totalDays,
    double? totalPrice,
    BookingStatus? status,
    String? paymentMethod,
    DateTime? createdAt,
  }) {
    return BookingModel(
      id: id ?? this.id,
      carId: carId ?? this.carId,
      userId: userId ?? this.userId,
      carName: carName ?? this.carName,
      carImage: carImage ?? this.carImage,
      pickupDate: pickupDate ?? this.pickupDate,
      returnDate: returnDate ?? this.returnDate,
      pickupLocation: pickupLocation ?? this.pickupLocation,
      returnLocation: returnLocation ?? this.returnLocation,
      pricePerDay: pricePerDay ?? this.pricePerDay,
      totalDays: totalDays ?? this.totalDays,
      totalPrice: totalPrice ?? this.totalPrice,
      status: status ?? this.status,
      paymentMethod: paymentMethod ?? this.paymentMethod,
      createdAt: createdAt ?? this.createdAt,
    );
  }
}

enum BookingStatus {
  pending('pending'),
  confirmed('confirmed'),
  ongoing('ongoing'),
  completed('completed'),
  cancelled('cancelled');

  final String value;
  const BookingStatus(this.value);

  static BookingStatus fromString(String status) {
    switch (status.toLowerCase()) {
      case 'pending':
        return BookingStatus.pending;
      case 'confirmed':
        return BookingStatus.confirmed;
      case 'ongoing':
        return BookingStatus.ongoing;
      case 'completed':
        return BookingStatus.completed;
      case 'cancelled':
        return BookingStatus.cancelled;
      default:
        return BookingStatus.pending;
    }
  }
}
