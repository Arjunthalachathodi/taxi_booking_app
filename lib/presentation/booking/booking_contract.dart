import '../base/base_view.dart';
import '../../data/models/booking_model.dart';

abstract class BookingView extends BaseView {
  void updateTotalPrice(double totalPrice, int totalDays);

  void showBookingConfirmation(BookingModel booking);

  void navigateBack();
}

abstract class BookingPresenter {
  void calculateTotalPrice(DateTime pickupDate, DateTime returnDate);

  void submitBooking({
    required DateTime pickupDate,
    required DateTime returnDate,
    required String name,
    required String email,
    required String phone,
    required String license,
    required String paymentMethod,
  });
}
