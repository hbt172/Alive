import 'package:flutter/foundation.dart';
import '../../data/datasources/auth_remote_datasource.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/usecases/sign_in_with_google_usecase.dart';

enum AuthStatus { initial, loading, authenticated, unauthenticated, error }

class AuthViewModel extends ChangeNotifier {
  AuthViewModel(this._signInWithGoogleUseCase);

  final SignInWithGoogleUseCase _signInWithGoogleUseCase;

  AuthStatus _status = AuthStatus.initial;
  UserEntity? _user;
  String? _errorMessage;

  AuthStatus get status => _status;
  UserEntity? get user => _user;
  String? get errorMessage => _errorMessage;
  bool get isLoading => _status == AuthStatus.loading;

  Future<void> signInWithGoogle() async {
    _status = AuthStatus.loading;
    _errorMessage = null;
    notifyListeners();

    try {
      _user = await _signInWithGoogleUseCase();
      _status = AuthStatus.authenticated;
    } on AuthCancelledException {
      _status = AuthStatus.unauthenticated;
      _errorMessage = null;
    } catch (error) {
      _status = AuthStatus.error;
      _errorMessage = error.toString();
    }

    notifyListeners();
  }

  void resetError() {
    _errorMessage = null;
    if (_status == AuthStatus.error) {
      _status = AuthStatus.unauthenticated;
      notifyListeners();
    }
  }
}
