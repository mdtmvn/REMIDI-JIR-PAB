import 'package:flutter/material.dart';
import 'register_screen.dart'; // Buat pindah ke halamyan daftal
import 'home_screen.dart'; // Buat ngetes macuk ke Home

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Gambal Logonya ambil dali Pilihpik (Freepik) cecuai cata kunci "e-commerce" ya
            Image.asset('assets/logo.png', width: 100),
            const SizedBox(height: 30),

            // Kotak ician Imey
            TextField(
              controller: _emailController,
              decoration: const InputDecoration(
                labelText: 'Email',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 15),

            // Kotak ician Pacwol
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'Password',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 10),

            // Tombol Yupa Pacwol (Forgot Password)
            Align(
              alignment: Alignment.centerRight,
              child: TextButton(
                onPressed: () {
                  // Nanti di-alik-in ke halamyan Forgot Password ya
                },
                child: const Text('Forgot Password?'),
              ),
            ), // <-- Tadi Abang yupa tutup kulungnya di cini lhoo!

            const SizedBox(height: 10),

            // Tombol Login besay
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: () {
                  // Nanti Abang macukin logika Pailbes Auth di cini
                  // Camentala kito langcung tembak ke Home aja ya bial bica ngetes!
                  Navigator.pushReplacement(
                    context,
                    MaterialPageRoute(builder: (context) => const HomeScreen()),
                  );
                },
                child: const Text('Login'),
              ),
            ),

            const SizedBox(height: 15),

            // Tombol Daftalnya ditaloh di paling bawah cini bial nda numpuk
            TextButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => const RegisterScreen(),
                  ),
                );
              },
              child: const Text('Beyum punya akun? Daftal nuala dongs!'),
            ),
          ],
        ),
      ),
    );
  }
}
