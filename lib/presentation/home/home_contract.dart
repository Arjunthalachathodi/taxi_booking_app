import '../base/base_view.dart';
import '../../data/models/car_model.dart';

abstract class HomeView extends BaseView {
  void displayCars(List<CarModel> cars);

  void navigateToCarDetails(CarModel car);

  void navigateToProfile();
}

abstract class HomePresenter {
  void loadCars();

  void loadCarsByCategory(String category);

  void searchCars(String query);

  void toggleFavorite(String carId);

  void onCarTapped(CarModel car);

  void onProfileTapped();
}
