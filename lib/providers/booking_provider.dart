import 'package:flutter/foundation.dart';
import '../data/models/booking_model.dart';
import '../data/models/car_model.dart';

class BookingProvider extends ChangeNotifier {
  
  String _customerName = '';
  DateTime? _pickupDate;
  DateTime? _returnDate;
  String _pickupLocation = '';
  String _returnLocation = '';
  CarModel? _selectedCar;

  final List<BookingModel> _bookings = [];
  BookingModel? _currentBooking;
  bool _isLoading = false;

  String get customerName => _customerName;
  DateTime? get pickupDate => _pickupDate;
  DateTime? get returnDate => _returnDate;
  String get pickupLocation => _pickupLocation;
  String get returnLocation => _returnLocation;
  CarModel? get selectedCar => _selectedCar;
  List<BookingModel> get bookings => _bookings;
  BookingModel? get currentBooking => _currentBooking;
  bool get isLoading => _isLoading;

  int get totalDays {
    if (_pickupDate == null || _returnDate == null) return 0;
    return _returnDate!.difference(_pickupDate!).inDays + 1;
  }

  double get totalPrice {
    if (_selectedCar == null) return 0;
    return totalDays * _selectedCar!.pricePerDay;
  }

  void setCustomerName(String name) {
    _customerName = name;
    notifyListeners();
  }

  void setPickupDate(DateTime date) {
    _pickupDate = date;
    notifyListeners();
  }

  void setReturnDate(DateTime date) {
    _returnDate = date;
    notifyListeners();
  }

  void setPickupLocation(String location) {
    _pickupLocation = location;
    notifyListeners();
  }

  void setReturnLocation(String location) {
    _returnLocation = location;
    notifyListeners();
  }

  void setSelectedCar(CarModel car) {
    _selectedCar = car;
    notifyListeners();
  }

  Future<bool> createBooking(String userId) async {
    if (_selectedCar == null || _pickupDate == null || _returnDate == null) {
      return false;
    }

    _isLoading = true;
    notifyListeners();

    
    await Future.delayed(const Duration(seconds: 1));

    final booking = BookingModel(
      id: 'BK${DateTime.now().millisecondsSinceEpoch}',
      carId: _selectedCar!.id,
      userId: userId,
      carName: _selectedCar!.name,
      carImage:
          _selectedCar!.images.isNotEmpty ? _selectedCar!.images.first : '',
      pickupDate: _pickupDate!,
      returnDate: _returnDate!,
      pickupLocation: _pickupLocation.isEmpty ? 'Main Office' : _pickupLocation,
      returnLocation: _returnLocation.isEmpty ? 'Main Office' : _returnLocation,
      pricePerDay: _selectedCar!.pricePerDay,
      totalDays: totalDays,
      totalPrice: totalPrice,
      status: BookingStatus.confirmed,
      paymentMethod: 'Credit Card',
      createdAt: DateTime.now(),
    );

    _bookings.add(booking);
    _currentBooking = booking;
    _isLoading = false;
    notifyListeners();

    return true;
  }

  void clearBookingForm() {
    _customerName = '';
    _pickupDate = null;
    _returnDate = null;
    _pickupLocation = '';
    _returnLocation = '';
    _selectedCar = null;
    _currentBooking = null;
    notifyListeners();
  }

  List<BookingModel> getUserBookings(String userId) {
    return _bookings.where((booking) => booking.userId == userId).toList();
  }
}
