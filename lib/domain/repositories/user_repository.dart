import '../../data/models/user_model.dart';

abstract class UserRepository {
  Future<UserModel> getUserProfile(String userId);

  Future<UserModel> updateUserProfile(UserModel user);

  Future<UserModel> login(String email, String password);

  Future<bool> logout();

  Future<bool> isLoggedIn();
}
