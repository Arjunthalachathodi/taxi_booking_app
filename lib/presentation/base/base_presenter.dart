abstract class BasePresenter<V> {
  V? _view;

  void attachView(V view) {
    _view = view;
    onViewAttached();
  }

  void detachView() {
    onViewDetached();
    _view = null;
  }

  V? get view => _view;

  bool get isViewAttached => _view != null;

  void onViewAttached() {}

  void onViewDetached() {}

  void dispose() {
    detachView();
  }
}
