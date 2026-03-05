import 'package:flutter/material.dart';

void main() {
  runApp(HomePage());
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          backgroundColor: Colors.blue[800],
          leading: Icon(Icons.home),
          title: Text('Berita Terkini'),
        ),
        body: SingleChildScrollView(
          child: Container(
            margin: EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Icon(Icons.archive),
                    SizedBox(width: 8),
                    Text(
                      'Artikel Baru',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ],
                ),
                SizedBox(height: 10),
                Card(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Image.network(
                        'https://awsimages.detik.net.id/community/media/visual/2026/03/04/pohon-tumbang-di-jalan-soekarno-hatta-bandung-rabu-432026-1772609720219_169.jpeg?w=700&q=90',
                        fit: BoxFit.cover,
                      ),
                      Padding(
                        padding: EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            // Judul Berita
                            Text(
                              'Pohon Tumbang di Jalan Soekarno Hatta Bandung, Lalin Sempat Tersendat',
                              style: TextStyle(
                                fontSize: 18,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                            SizedBox(height: 8),
                            // Isi Berita
                            Text(
                              'Hujan deras mengguyur wilayah Kota Bandung pada Rabu (4/3/2026) siang. Cuaca ekstrem ini turut disertai angin kencang dan sambaran petir. Dampaknya, pohon tumbang dilaporkan terjadi di beberapa titik di Kota Bandung, salah satunya di Jalan Soekarno-Hatta arah Cibiru, tepatnya di dekat Apartemen Panoramic. Arus lalu lintas sempat tersendat akibat kejadian ini. Sumber : https://www.detik.com/jabar/berita/d-8383772/pohon-tumbang-di-jalan-soekarno-hatta-bandung-lalin-sempat-tersendat.',
                              textAlign: TextAlign.justify,
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: 20),

                Row(
                  children: [
                    Text(
                      'Komentar',
                      style: TextStyle(
                        fontSize: 16,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                SizedBox(height: 10),

                ListView(
                  shrinkWrap: true,
                  physics: NeverScrollableScrollPhysics(),
                  children: [
                    // 1
                    Card(
                      child: Padding(
                        padding: EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Budi Santoso',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Semoga tidak ada korban jiwa. Hujan siang ini memang sangat deras ditambah anginnya kencang banget.',
                            ),
                          ],
                        ),
                      ),
                    ),
                    // 2
                    Card(
                      child: Padding(
                        padding: EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Asep Mulyana',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Tadi saya lewat sana, macetnya panjang banget gara-gara dahan pohonnya menutupi hampir setengah jalan.',
                            ),
                          ],
                        ),
                      ),
                    ),
                    // 3
                    Card(
                      child: Padding(
                        padding: EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Rina Kartika',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Mohon dinas terkait segera mengecek dan memangkas pohon-pohon tua yang rawan tumbang di pinggir jalan utama.',
                            ),
                          ],
                        ),
                      ),
                    ),
                    // 4
                    Card(
                      child: Padding(
                        padding: EdgeInsets.all(10),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              'Warga Bandung',
                              style: TextStyle(fontWeight: FontWeight.bold),
                            ),
                            SizedBox(height: 4),
                            Text(
                              'Cuaca memang lagi ekstrem akhir-akhir ini. Tetap waspada dan hati-hati buat yang sedang berkendara di jalan!',
                            ),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
