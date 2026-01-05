import '../base/base_presenter.dart';
import 'booking_contract.dart';
import '../../data/models/booking_model.dart';
import '../../data/models/car_model.dart';

class BookingPresenterImpl extends BasePresenter<BookingView>
    implements BookingPresenter {
  @override
  void calculateTotalPrice(DateTime pickupDate, DateTime returnDate) {
    if (returnDate.isBefore(pickupDate)) {
      view?.updateTotalPrice(0, 0);
      return;
    }
    final days = returnDate.difference(pickupDate).inDays + 1;
    view?.updateTotalPrice(0, days);
  }

  @override
  void submitBooking({
    required DateTime pickupDate,
    required DateTime returnDate,
    required String name,
    required String email,
    required String phone,
    required String license,
    required String paymentMethod,
    CarModel? car,
  }) async {
    if (car == null) return;
    if (!isViewAttached) return;

    if (returnDate.isBefore(pickupDate)) {
      view?.showError('Return date must be after pickup date');
      return;
    }

    try {
      view?.showLoading();

      final days = returnDate.difference(pickupDate).inDays + 1;
      final totalPrice = days * car.pricePerDay;

      final booking = BookingModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        carId: car.id,
        userId: 'user_1',
        carName: car.name,
        carImage: car.images.isNotEmpty ? car.images.first : '',
        pickupDate: pickupDate,
        returnDate: returnDate,
        pickupLocation: 'Default Location',
        returnLocation: 'Default Location',
        pricePerDay: car.pricePerDay,
        totalDays: days,
        totalPrice: totalPrice,
        status: BookingStatus.confirmed,
        paymentMethod: 'Credit Card',
        createdAt: DateTime.now(),
      );

      await Future.delayed(const Duration(seconds: 2));

      view?.hideLoading();
      view?.showBookingConfirmation(booking);
    } catch (e) {
      view?.hideLoading();
      view?.showError('Failed to create booking. Please try again.');
    }
  }
}
