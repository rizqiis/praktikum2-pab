import 'package:flutter/material.dart';
import 'detail.dart';

class Cinema {
  final String title, year, imageUrl, genre, description, duration;
  final double rating;
  const Cinema({required this.title, required this.year, required this.imageUrl, required this.genre, required this.description, required this.rating, required this.duration});

  static const List<Cinema> data = [
    Cinema(title: 'Fast & Furious 1', year: '2001', imageUrl: 'https://tse3.mm.bing.net/th/id/OIP.W-VxGMyhZ0ACB3iG2pNPHQHaGe?pid=Api&P=0&h=180', genre: 'Aksi, Kriminal', description: 'Pembalap jalanan LA, Dominic Toretto, dicurigai polisi atas serangkaian perampokan truk berkecepatan tinggi. Brian, polisi undercover, ditugaskan menyusup ke krunya.', rating: 6.8, duration: '1j 46m'),
    Cinema(title: 'Fast & Furious 2', year: '2003', imageUrl: 'https://tse1.mm.bing.net/th/id/OIP.Cw_HSK-ZQJuEuKN_eQwcKgHaHa?pid=Api&P=0&h=180', genre: 'Aksi, Kriminal', description: 'Brian O\'Conner dipanggil untuk menangkap bos narkoba berbahaya di Miami bersama teman masa kecilnya Roman Pearce.', rating: 5.9, duration: '1j 47m'),
    Cinema(title: 'Tokyo Drift', year: '2006', imageUrl: 'https://tse3.mm.bing.net/th/id/OIP.Zq1m76VJlv1D_9b9GLkxqAHaK8?pid=Api&P=0&h=180', genre: 'Aksi, Thriller', description: 'Remaja Amerika Sean Boswell dikirim ke Tokyo dan terjun ke dunia balap drift bawah tanah yang berbahaya.', rating: 6.0, duration: '1j 44m'),
    Cinema(title: 'Fast & Furious 4', year: '2009', imageUrl: 'https://tse2.mm.bing.net/th/id/OIP.hTW3Hh08qt32HobI7z1vgQHaLH?pid=Api&P=0&h=180', genre: 'Aksi, Kriminal', description: 'Dipersatukan oleh kematian tragis, Dom dan Brian bergabung untuk menyusup ke kartel narkoba yang mematikan.', rating: 6.6, duration: '1j 47m'),
    Cinema(title: 'Fast Five', year: '2011', imageUrl: 'https://tse1.mm.bing.net/th/id/OIP.Z8OTkU-pAacsU9CuJO7plgHaLH?pid=Api&P=0&h=180', genre: 'Aksi, Kriminal', description: 'Dom dan krunya merencanakan perampokan besar di Brazil untuk membeli kebebasan mereka sambil diburu agen federal Luke Hobbs.', rating: 7.3, duration: '2j 10m'),
    Cinema(title: 'Fast & Furious 6', year: '2013', imageUrl: 'https://tse1.mm.bing.net/th/id/OIP.4ftCK_98vGlHxvi5XjKZzgHaLH?pid=Api&P=0&h=180', genre: 'Aksi, Thriller', description: 'Hobbs merekrut Dom dan kru untuk menghentikan organisasi tentara bayaran pimpinan Owen Shaw, dengan imbalan pengampunan penuh.', rating: 7.1, duration: '2j 10m'),
    Cinema(title: 'Furious 7', year: '2015', imageUrl: 'https://images.thedirect.com/media/article_full/fast-and-furious-7-cast-characters.jpg', genre: 'Aksi, Thriller', description: 'Deckard Shaw mencari balas dendam terhadap Dominic Toretto dan krunya atas kematian tragis saudaranya.', rating: 7.1, duration: '2j 17m'),
    Cinema(title: 'Furious 8', year: '2017', imageUrl: 'https://i.ytimg.com/vi/n0TVd4gaMF4/maxresdefault.jpg', genre: 'Aksi, Kriminal', description: 'Ketika seorang wanita misterius merayu Dom ke dunia kejahatan dan pengkhianatan, kru menghadapi ujian yang belum pernah terjadi sebelumnya.', rating: 6.6, duration: '2j 16m'),
    Cinema(title: 'F9: The Fast Saga', year: '2021', imageUrl: 'https://m.media-amazon.com/images/S/pv-target-images/fa2377c213f10b33c3690ddf97b69f7cc5abcb74bf9557795f64f9c004726623.jpg', genre: 'Aksi, Kriminal', description: 'Dom Toretto menjalani kehidupan tenang, tetapi kru harus bersatu kembali untuk menghentikan plot kelas dunia dari pembunuh terampil.', rating: 5.2, duration: '2j 23m'),
    Cinema(title: 'Fast X', year: '2023', imageUrl: 'https://images.thedirect.com/media/article_full/when-will-fast-furious-10-start-streaming.jpg', genre: 'Aksi, Kriminal', description: 'Dom Toretto dan keluarganya menjadi sasaran putra gembong narkoba Hernan Reyes yang ingin membalas dendam atas kematian ayahnya.', rating: 5.8, duration: '2j 21m'),
  ];
}

class CinemaPage extends StatelessWidget {
  final Function(int) onTabChanged;
  const CinemaPage({super.key, required this.onTabChanged});

  @override
  Widget build(BuildContext context) {
    return GridView.builder(
      padding: const EdgeInsets.all(12),
      physics: const BouncingScrollPhysics(),
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, childAspectRatio: 1.5, crossAxisSpacing: 10, mainAxisSpacing: 10),
      itemCount: Cinema.data.length,
      itemBuilder: (ctx, i) {
        final c = Cinema.data[i];
        return Container(
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(14), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.06), blurRadius: 6, offset: const Offset(0, 3))]),
          child: Row(children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: SizedBox(
                width: 60, height: double.infinity,
                child: Image.network(c.imageUrl, fit: BoxFit.cover, errorBuilder: (_, __, ___) => Container(color: Colors.grey[300], child: const Icon(Icons.movie, color: Colors.white))),
              ),
            ),
            const SizedBox(width: 8),
            Expanded(child: Column(crossAxisAlignment: CrossAxisAlignment.start, mainAxisAlignment: MainAxisAlignment.center, children: [
              Text(c.title, maxLines: 1, overflow: TextOverflow.ellipsis, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 11, height: 1.2)),
              const SizedBox(height: 3),
              Row(children: [
                const Icon(Icons.star_rounded, color: Colors.amber, size: 12),
                const SizedBox(width: 2),
                Text(c.rating.toString(), style: TextStyle(fontSize: 10, color: Colors.grey[700], fontWeight: FontWeight.w600)),
                const SizedBox(width: 8),
                Text(c.year, style: TextStyle(fontSize: 10, color: Colors.grey[500])),
              ]),
              const SizedBox(height: 6),
              MouseRegion(
                cursor: SystemMouseCursors.click,
                child: GestureDetector(
                  onTap: () async {
                    final res = await Navigator.push(ctx, MaterialPageRoute(builder: (_) => DetailPage(cinema: c)));
                    if (res is int) onTabChanged(res);
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      gradient: const LinearGradient(
                        colors: [Color(0xFF11998E), Color(0xFF38EF7D)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      borderRadius: BorderRadius.circular(30),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF38EF7D).withOpacity(0.3),
                          blurRadius: 6,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: const [
                        Icon(
                          Icons.play_arrow_rounded,
                          color: Colors.white,
                          size: 12,
                        ),
                        SizedBox(width: 4),
                        Text(
                          'PLAY',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 9,
                            fontWeight: FontWeight.bold,
                            letterSpacing: 0.5,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ])),
          ]),
        );
      },
    );
  }
}
