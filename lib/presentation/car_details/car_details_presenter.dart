import '../../domain/repositories/car_repository.dart';
import '../base/base_presenter.dart';
import 'car_details_contract.dart';

class CarDetailsPresenterImpl extends BasePresenter<CarDetailsView>
    implements CarDetailsPresenter {
  final CarRepository _carRepository;
  final String _carId;

  CarDetailsPresenterImpl(this._carRepository, this._carId);

  @override
  void toggleFavorite() async {
    final success = await _carRepository.toggleFavorite(_carId);
    if (success) {
      final car = await _carRepository.getCarById(_carId);
      view?.updateFavoriteStatus(car.isFavorite);
    }
  }

  @override
  void onBookNowTapped() async {
    final car = await _carRepository.getCarById(_carId);
    view?.navigateToBooking(car);
  }
}
