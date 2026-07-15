import 'package:flutter/material.dart';
import 'package:node_auth/pages/splash_screen.dart';
import 'package:node_auth/providers/auth_provider.dart';
import 'package:node_auth/services/auth_service.dart';
import 'package:provider/provider.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
        providers: [
          Provider<AuthService>(create: (_) => AuthService()),
          ChangeNotifierProvider(
              create: (context) => AuthProvider(
                context.read<AuthService>()
              )
          )
        ],
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        home: SplashScreen(),
      ),
    );
  }
}
