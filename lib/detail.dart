import 'package:flutter/material.dart';
import 'cinema.dart';

class DetailPage extends StatefulWidget {
  final Cinema cinema;
  const DetailPage({super.key, required this.cinema});
  @override State<DetailPage> createState() => _DetailPageState();
}

class _DetailPageState extends State<DetailPage> {
  bool _play = false;
  @override Widget build(BuildContext context) {
    final c = widget.cinema; final bool mob = MediaQuery.of(context).size.width < 500;
    return Scaffold(
      backgroundColor: mob ? Colors.white : Colors.blueGrey[50],
      body: Center(
        child: ConstrainedBox(
          constraints: BoxConstraints(maxWidth: mob ? double.infinity : 400),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(mob ? 0 : 40),
            child: Scaffold(
              backgroundColor: const Color(0xFFF8F9FA),
              appBar: AppBar(
                backgroundColor: Colors.transparent, elevation: 0, centerTitle: true,
                title: const Text('CINEMAFRAME', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.black87, fontSize: 20)),
                leading: IconButton(icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.black87), onPressed: () => Navigator.pop(context)),
              ),
              body: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                child: Column(children: [
                  Center(child: Container(
                    decoration: BoxDecoration(borderRadius: BorderRadius.circular(20), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.18), blurRadius: 12, spreadRadius: 1, offset: const Offset(0, 6))]),
                    child: ClipRRect(borderRadius: BorderRadius.circular(20), child: SizedBox(width: 200, height: 280, child: Image.network(c.imageUrl, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(color: Colors.grey[300], child: const Icon(Icons.movie, size: 70, color: Colors.white))))),
                  )),
                  const SizedBox(height: 12),
                  Text(c.title, style: const TextStyle(fontSize: 19, fontWeight: FontWeight.bold), textAlign: TextAlign.center, maxLines: 1, overflow: TextOverflow.ellipsis),
                  const SizedBox(height: 6),
                  Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                    _badge(c.year, Colors.blueGrey), const SizedBox(width: 8),
                    _badge(c.duration, Colors.teal), const SizedBox(width: 8),
                    const Icon(Icons.star_rounded, color: Colors.amber, size: 18), const SizedBox(width: 2),
                    Text(c.rating.toString(), style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13)),
                  ]),
                  const SizedBox(height: 4),
                  Text(c.genre, style: TextStyle(color: Colors.blueGrey[500], fontSize: 12)),
                  const SizedBox(height: 12),
                  const Align(alignment: Alignment.centerLeft, child: Text('Sinopsis', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 14))),
                  const SizedBox(height: 4),
                  Expanded(child: Text(c.description, style: TextStyle(color: Colors.grey[700], fontSize: 12, height: 1.4), textAlign: TextAlign.justify, maxLines: 4, overflow: TextOverflow.ellipsis)),
                  const SizedBox(height: 12),
                  GestureDetector(
                    onTap: () {
                      setState(() => _play = !_play);
                      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(_play ? 'Memutar: ${c.title}' : 'Film dihentikan'), duration: const Duration(seconds: 2)));
                    },
                    child: Container(
                      width: double.infinity, height: 48,
                      decoration: BoxDecoration(
                        gradient: LinearGradient(colors: _play ? [Colors.red[400]!, Colors.red[600]!] : [Colors.green[400]!, Colors.green[600]!]), borderRadius: BorderRadius.circular(14),
                        boxShadow: [BoxShadow(color: (_play ? Colors.red[400] : Colors.green[400])!.withOpacity(0.3), blurRadius: 6, offset: const Offset(0, 3))],
                      ),
                      child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Icon(_play ? Icons.stop_rounded : Icons.play_arrow_rounded, color: Colors.white, size: 22), const SizedBox(width: 6),
                        Text(_play ? 'Hentikan Film' : 'Putar Film', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
                      ]),
                    ),
                  ),
                ]),
              ),
              bottomNavigationBar: BottomNavigationBar(
                currentIndex: 1, onTap: (i) => Navigator.pop(context, i),
                backgroundColor: const Color(0xFF0F223A), selectedItemColor: Colors.white, unselectedItemColor: Colors.white60,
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
  Widget _badge(String t, Color col) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
    decoration: BoxDecoration(color: col.withOpacity(0.12), borderRadius: BorderRadius.circular(6)),
    child: Text(t, style: TextStyle(fontSize: 11, fontWeight: FontWeight.w600, color: col)),
  );
}
