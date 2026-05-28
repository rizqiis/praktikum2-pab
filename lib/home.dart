import 'package:flutter/material.dart';
import 'cinema.dart';
import 'profil.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});
  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _idx = 1;

  @override
  Widget build(BuildContext context) {
    final bool mob = MediaQuery.of(context).size.width < 500;
    final tabs = [
      _HomeTab(),
      CinemaPage(onTabChanged: (i) => setState(() => _idx = i)),
      const ProfilPage(),
    ];
    return Scaffold(
      backgroundColor: mob ? Colors.white : Colors.blueGrey[50],
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: mob ? double.infinity : 400),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(mob ? 0 : 40),
            child: Scaffold(
              backgroundColor: const Color(0xFFF8F9FA),
              appBar: _idx == 2 ? null : AppBar(
                backgroundColor: Colors.transparent, elevation: 0, centerTitle: true,
                title: Text(_idx == 1 ? 'CINEMAFRAME' : 'CINEFRAME', style: const TextStyle(fontWeight: FontWeight.bold, color: Colors.black87, fontSize: 20)),
                leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black87), onPressed: () => Navigator.pop(context)),
              ),
              body: IndexedStack(index: _idx, children: tabs),
              bottomNavigationBar: BottomNavigationBar(
                currentIndex: _idx,
                onTap: (i) => setState(() => _idx = i),
                backgroundColor: const Color(0xFF0F223A),
                selectedItemColor: Colors.white, unselectedItemColor: Colors.white60,
                type: BottomNavigationBarType.fixed,
                items: const [
                  BottomNavigationBarItem(icon: Icon(Icons.home_rounded), label: 'Home'),
                  BottomNavigationBarItem(icon: Icon(Icons.movie_creation_rounded), label: 'Cinema'),
                  BottomNavigationBarItem(icon: Icon(Icons.person_rounded), label: 'Profile'),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _HomeTab extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      physics: const BouncingScrollPhysics(),
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          Container(
            width: double.infinity, padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              gradient: const LinearGradient(colors: [Color(0xFF0F223A), Color(0xFF1E3C72)]),
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: const Color(0xFF0F223A).withOpacity(0.2),
                  blurRadius: 12,
                  offset: const Offset(0, 6),
                ),
              ],
            ),
            child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              Text('Selamat Datang,', style: TextStyle(color: Colors.white70, fontSize: 14)),
              SizedBox(height: 6),
              Text('Muhammad Rizqi Sabaruddin', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 22)),
            ]),
          ),
          const SizedBox(height: 20),
          // New Premium Koleksi Banner (replacing the old row with separate cards)
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(20),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withOpacity(0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 4),
                ),
              ],
              border: Border.all(color: Colors.grey.withOpacity(0.1)),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE3F2FD),
                    borderRadius: BorderRadius.circular(16),
                  ),
                  child: const Icon(Icons.movie_filter_rounded, color: Color(0xFF2196F3), size: 32),
                ),
                const SizedBox(width: 16),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('Koleksi CINEFRAME', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, color: Colors.black87)),
                      SizedBox(height: 4),
                      Text('10 Film Seri Fast & Furious', style: TextStyle(color: Colors.grey, fontSize: 12)),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                  decoration: BoxDecoration(
                    color: const Color(0xFFE8F5E9),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'Lengkap',
                    style: TextStyle(color: Colors.green, fontWeight: FontWeight.bold, fontSize: 11),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          const Text('Rekomendasi Film Terpopuler', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.black87)),
          const SizedBox(height: 12),
          _popularCard(
            'Fast Five',
            '7.3',
            'https://tse1.mm.bing.net/th/id/OIP.Z8OTkU-pAacsU9CuJO7plgHaLH?pid=Api&P=0&h=180',
            'Aksi, Kriminal',
          ),
          const SizedBox(height: 12),
          _popularCard(
            'Furious 7',
            '7.1',
            'https://images.thedirect.com/media/article_full/fast-and-furious-7-cast-characters.jpg',
            'Aksi, Thriller',
          ),
        ]),
      ),
    );
  }

  Widget _popularCard(String title, String rating, String imgUrl, String genre) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: Colors.white,
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: Colors.black.withOpacity(0.04),
          blurRadius: 8,
          offset: const Offset(0, 4),
        ),
      ],
    ),
    child: Row(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(10),
          child: SizedBox(
            width: 50,
            height: 70,
            child: Image.network(imgUrl, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(color: Colors.grey[300], child: const Icon(Icons.movie, color: Colors.white))),
          ),
        ),
        const SizedBox(width: 16),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 15)),
              const SizedBox(height: 4),
              Text(genre, style: TextStyle(color: Colors.grey[600], fontSize: 12)),
            ],
          ),
        ),
        Row(
          children: [
            const Icon(Icons.star_rounded, color: Colors.amber, size: 20),
            const SizedBox(width: 4),
            Text(rating, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)),
          ],
        ),
      ],
    ),
  );
}
