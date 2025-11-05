import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'package:provider/provider.dart';
import 'screens/home_screen.dart';
import 'providers/menu_provider.dart';
import 'firebase_options.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  print('🔥 Firebase initialisé: ${Firebase.apps.isNotEmpty}');
  
  runApp(const RestaurantOrderingApp());
}

class RestaurantOrderingApp extends StatelessWidget {
  const RestaurantOrderingApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MenuProvider()),
      ],
      child: MaterialApp(
        title: 'Restaurant Ordering',
        theme: ThemeData(
          useMaterial3: true,
          colorScheme: ColorScheme.fromSeed(
            seedColor: Colors.greenAccent,
            brightness: Brightness.light,
          ).copyWith(
            primary: Colors.green[300],
            secondary: Colors.green[200],
            surface: Colors.green[50],
          ),
          scaffoldBackgroundColor: Colors.green[50],
          appBarTheme: AppBarTheme(
            backgroundColor: Colors.green[200],
            foregroundColor: Colors.green[900],
          ),
          cardColor: Colors.green[50],
        ),
        home: const HomeScreen(),
      ),
    );
  }
}