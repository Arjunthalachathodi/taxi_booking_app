import '../base/base_view.dart';
import '../../data/models/car_model.dart';

abstract class CarDetailsView extends BaseView {
  void updateFavoriteStatus(bool isFavorite);

  void navigateToBooking(CarModel car);
}

abstract class CarDetailsPresenter {
  void toggleFavorite();

  void onBookNowTapped();
}
