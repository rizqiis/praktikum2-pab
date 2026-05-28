import 'package:flutter/material.dart';
import 'home.dart';

void main() => runApp(const MaterialApp(debugShowCheckedModeBanner: false, home: MyApp()));

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    final bool mob = MediaQuery.of(context).size.width < 500;
    return Scaffold(
      backgroundColor: mob ? Colors.white : Colors.blueGrey[50],
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: mob ? double.infinity : 400),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(mob ? 0 : 40),
            child: Scaffold(
              backgroundColor: Colors.white,
              body: Padding(
                padding: const EdgeInsets.all(36),
                child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                  const Text('Welcome to', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
                  const Text('PRAKTIKUM PAB 2026', style: TextStyle(fontSize: 16, color: Colors.grey, letterSpacing: 0.5)),
                  const SizedBox(height: 20),
                  const Text('1462300021', style: TextStyle(fontSize: 18, fontWeight: FontWeight.w900)),
                  const Spacer(),
                  Image.network(
                    'https://png.pngtree.com/png-clipart/20230915/original/pngtree-global-icon-for-web-design-logo-app-isolated-vector-vector-png-image_12189325.png',
                    height: 220,
                    errorBuilder: (_, __, ___) => const Icon(Icons.public, size: 180, color: Colors.green),
                  ),
                  const Spacer(),
                  const Text('Muhammad RIzqi Sabaruddin', style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800), textAlign: TextAlign.center),
                  const SizedBox(height: 30),
                  ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF81C784), foregroundColor: Colors.white,
                      minimumSize: const Size(double.infinity, 55),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(25)), elevation: 0,
                    ),
                    onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const HomePage())),
                    child: const Text('Masuk', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
                  ),
                ]),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
