import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';

import 'firebase_options.dart';
import 'providers/auth_provider.dart' as app_provider;
import 'providers/memory_provider.dart';
import 'providers/location_provider.dart';

import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  runApp(const Memora());
}

class Memora extends StatelessWidget {
  const Memora({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [

        ChangeNotifierProvider(
          create: (_) => app_provider.AppAuthProvider(),
        ),

        ChangeNotifierProvider(
          create: (_) => MemoryProvider(),
        ),

        ChangeNotifierProvider(
          create: (_) => LocationProvider(),
        ),
      ],

      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        title: "Memora",
        home: const SplashScreen(),
      ),
    );
  }
}