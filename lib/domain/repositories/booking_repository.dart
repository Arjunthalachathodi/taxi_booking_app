import '../../data/models/booking_model.dart';

abstract class BookingRepository {
  Future<BookingModel> createBooking(BookingModel booking);

  Future<BookingModel> getBookingById(String id);

  Future<List<BookingModel>> getUserBookings(String userId);

  Future<bool> cancelBooking(String bookingId);

  Future<BookingModel> updateBooking(BookingModel booking);
}
