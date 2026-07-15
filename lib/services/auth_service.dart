import 'package:dio/dio.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

class AuthService{
  final Dio dio = Dio();
  final FlutterSecureStorage storage = FlutterSecureStorage();

  Future<void> signUp(String name, String email, String password)async {
    try{
      await dio.post(
          'http://localhost:5500/api/v1/auth/signup',
          data: {
            'name': name,
            'email': email,
            'password': password
          }
      );
    }catch(e){
      throw Exception("signup failed: $e");
    }

  }

  Future<String> login(String email, String password)async{
    try{
      final response = await dio.post(
        'http://localhost:5500/api/v1/auth/login',
        data: {
          'email': email,
          'password': password
        }
      );
      final token = response.data["token"];

      await storage.write(
          key: "token",
          value: token
      );

    return token;

    }on DioException catch(e){
      throw Exception(
          e.response?.data['message'] ??
          'Login failed');

    }
  }

  Future<void> logout()async{
    try{
      await storage.delete(key: "token");

    }catch(e){
      throw Exception("failed: $e");
    }
  }

  Future<String?> getToken()async{
    return await storage.read(key: "token");
  }
}