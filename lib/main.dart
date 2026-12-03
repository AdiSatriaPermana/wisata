import 'package:flutter/material.dart';

void main() => runApp(const MyApp());

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Wisata Bandung',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.green),
        useMaterial3: true,
      ),
      home: const DetailScreen(),
    );
  }
}

class DetailScreen extends StatelessWidget {
  const DetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              // 1. Foto Utama + Tombol Back & Favorite (Tinggi disesuaikan agar tulisan atas utuh)
              Stack(
                children: <Widget>[
                  Image.asset(
                    'images/landscape.jpg',
                    width: double.infinity,
                    height: 360,
                    fit: BoxFit.cover,
                    alignment: Alignment.topCenter,
                  ),
                  Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        CircleAvatar(
                          backgroundColor: Colors.black54,
                          child: IconButton(
                            icon: const Icon(Icons.arrow_back, color: Colors.white),
                            onPressed: () {},
                          ),
                        ),
                        const FavoriteButton(),
                      ],
                    ),
                  ),
                ],
              ),

              // 2. Judul Tempat Wisata
              Container(
                margin: const EdgeInsets.only(top: 20.0),
                child: const Text(
                  'Lembang Park & Zoo',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 28.0,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              // 3. Baris Informasi (Hari, Jam, Harga Tiket)
              Container(
                margin: const EdgeInsets.symmetric(vertical: 16.0),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    Column(
                      children: <Widget>[
                        Icon(Icons.calendar_today, color: Colors.green),
                        SizedBox(height: 8.0),
                        Text('Setiap Hari'),
                      ],
                    ),
                    Column(
                      children: <Widget>[
                        Icon(Icons.access_time, color: Colors.green),
                        SizedBox(height: 8.0),
                        Text('09:00 - 17:00'),
                      ],
                    ),
                    Column(
                      children: <Widget>[
                        Icon(Icons.monetization_on, color: Colors.green),
                        SizedBox(height: 8.0),
                        Text('Rp 50.000'),
                      ],
                    ),
                  ],
                ),
              ),

              // 4. Deskripsi Tempat Wisata yang Lebih Jelas & Lengkap
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
                child: const Text(
                  'Lembang Park & Zoo berlokasi di Jl. Kolonel Masturi No. 171, Lembang, Kabupaten Bandung Barat. Destinasi wisata keluarga sekaligus kebun binatang modern ini mengusung konsep arsitektur bergaya Bavaria yang asri dan tertata rapi. Pengunjung dapat berinteraksi langsung dan mengenal ratusan koleksi satwa eksotis—mulai dari gajah, harimau benggala, alpaka, hingga burung di kubah raksasa Bird Aviary—serta menikmati wahana perahu dan area kuliner tematik seperti Neko Cat Cafe.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16.0, height: 1.5),
                ),
              ),

              // 5. Galeri Foto Proporsional Selebar Layar
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: <Widget>[
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            'images/1lembang.jpg',
                            height: 200,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            'images/2.lembang.jpg',
                            height: 200,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),
                    ),
                    Expanded(
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 6.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: Image.asset(
                            'images/3.lembang.jpg',
                            height: 200,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 16),
            ],
          ),
        ),
      ),
    );
  }
}

// Widget Tombol Favorite (StatefulWidget)
class FavoriteButton extends StatefulWidget {
  const FavoriteButton({super.key});

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return CircleAvatar(
      backgroundColor: Colors.white,
      child: IconButton(
        icon: Icon(
          isFavorite ? Icons.favorite : Icons.favorite_border,
          color: Colors.red,
        ),
        onPressed: () {
          setState(() {
            isFavorite = !isFavorite;
          });
        },
      ),
    );
  }
}