import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';
import 'screens/splash_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Kita coba inisialisasi Firebase dengan try-catch
  try {
    await Firebase.initializeApp();
    runApp(const SpaceNewsApp());
  } catch (e) {
    // Kalau Firebase gagal, aplikasi bakal nampilin tulisan error di layar
    runApp(
      MaterialApp(
        home: Scaffold(
          body: Center(
            child: Text("Gagal load Firebase: $e", textAlign: TextAlign.center),
          ),
        ),
      ),
    );
  }
}

class SpaceNewsApp extends StatelessWidget {
  const SpaceNewsApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const SplashScreen(),
    );
  }
}
