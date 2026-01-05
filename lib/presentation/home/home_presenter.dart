import '../base/base_presenter.dart';
import 'home_contract.dart';
import '../../domain/repositories/car_repository.dart';
import '../../data/models/car_model.dart';

class HomePresenterImpl extends BasePresenter<HomeView>
    implements HomePresenter {
  final CarRepository _carRepository;

  HomePresenterImpl(this._carRepository);

  @override
  void loadCars() async {
    if (!isViewAttached) return;

    try {
      view?.showLoading();
      final cars = await _carRepository.getCars();
      view?.hideLoading();
      view?.displayCars(cars);
    } catch (e) {
      view?.hideLoading();
      view?.showError('Failed to load cars: ${e.toString()}');
    }
  }

  @override
  void loadCarsByCategory(String category) async {
    if (!isViewAttached) return;

    try {
      view?.showLoading();
      final cars = category == 'All'
          ? await _carRepository.getCars()
          : await _carRepository.getCarsByCategory(category);
      view?.hideLoading();
      view?.displayCars(cars);
    } catch (e) {
      view?.hideLoading();
      view?.showError('Failed to load cars: ${e.toString()}');
    }
  }

  @override
  void searchCars(String query) async {
    if (!isViewAttached) return;

    if (query.isEmpty) {
      loadCars();
      return;
    }

    try {
      view?.showLoading();
      final cars = await _carRepository.searchCars(query);
      view?.hideLoading();
      view?.displayCars(cars);
    } catch (e) {
      view?.hideLoading();
      view?.showError('Failed to search cars: ${e.toString()}');
    }
  }

  @override
  void toggleFavorite(String carId) async {
    try {
      await _carRepository.toggleFavorite(carId);

      loadCars();
    } catch (e) {
      view?.showError('Failed to update favorite: ${e.toString()}');
    }
  }

  @override
  void onCarTapped(CarModel car) {
    view?.navigateToCarDetails(car);
  }

  @override
  void onProfileTapped() {
    view?.navigateToProfile();
  }
}
