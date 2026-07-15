import 'package:flutter/material.dart';
import 'package:node_auth/services/auth_service.dart';


class AuthProvider extends ChangeNotifier{

  AuthService authService;
  AuthProvider(this.authService);

  bool _isAuthenticated = false;
  bool _isLoading = false;

  String? _token;

  bool get isAuthenticated => _isAuthenticated;
  bool get isLoading => _isLoading;
  String? get token => _token;

  Future<void> signUp(String name, String email, String password)async{
    try{
      _isLoading = true;
      notifyListeners();

      await authService.signUp(name, email, password);

    }finally{
      _isLoading = false;
      notifyListeners();

    }
  }

  Future<void> login(String email, String password,) async {
    try {
      _isLoading = true;
      notifyListeners();

      final token = await authService.login(email, password,);

      _token = token;
      _isAuthenticated = true;

    } finally {
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> logout()async{
    try{
      _isLoading = true;
      notifyListeners();

      await authService.logout();
      _token = null;
      _isAuthenticated = false;
      notifyListeners();

    }finally{
      _isLoading = false;
      notifyListeners();
    }
  }

  Future<void> checkLoginStatus()async{
    final token = await authService.getToken();
    if(token != null){
      _isAuthenticated = true;
      _token = token;
    }else{
      _isAuthenticated = false;
    }
    notifyListeners();
  }

}