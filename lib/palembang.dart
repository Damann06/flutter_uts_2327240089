import 'package:flutter/material.dart';

class Palembang extends StatelessWidget {
  const Palembang({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: Colors.white,
        body: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                // Gambar Cover utama
                Image.asset('images/palembang.jpeg'),

                // bagian judul dan icons love
                Container(
                  margin: const EdgeInsets.only(top: 18.0, bottom: 10.0),
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'KOTA PALEMBANG',
                        style: TextStyle(
                          fontSize: 30.0,
                          fontFamily: 'Staatliches',
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      const SizedBox(height: 5),
                      const Row(
                        mainAxisAlignment: MainAxisAlignment.end,
                        children: [
                          Icon(
                            Icons.favorite,
                            color: Colors.red,
                            size: 40,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),

                // Informasi utama
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      InfoRow(
                        icon: Icons.location_on,
                        label: 'Lokasi : Sumatera Selatan, Indonesia',
                      ),
                      SizedBox(height: 4),
                      InfoRow(
                        icon: Icons.calendar_month,
                        label: 'Dibangun : Sejak Abad ke-7',
                      ),
                      SizedBox(height: 4),
                      InfoRow(
                        icon: Icons.category,
                        label: 'Tipe : Kota Sejarah dan Budaya',
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 16),

                // Bagian Deskripsi
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    'Deskripsi',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                ),
                const Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 17.0, vertical: 9.0),
                  child: Text(
                    'Palembang adalah ibu kota Provinsi Sumatera Selatan yang terkenal dengan julukan "Venice of the East" karena banyak sungai yang melintasinya. Sebagai kota tertua di Indonesia, Palembang dulunya merupakan pusat Kerajaan Sriwijaya dan kini menjadi pusat ekonomi dan pemerintahan di Sumatera Selatan. Selain itu, Palembang juga identik dengan makanan khasnya, yaitu pempek.',
                  ),
                ),

                const SizedBox(height: 15),

                // Galeri
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.0),
                  child: Text(
                    'Galeri',
                    style: TextStyle(
                      fontWeight: FontWeight.bold,
                      fontSize: 17,
                    ),
                  ),
                ),

                const SizedBox(height: 7),

                // list gambar horizontal
                SizedBox(
                  height: 180,
                  child: ListView(
                    scrollDirection: Axis.horizontal,
                    children: [
                      Padding(
                        padding:
                            const EdgeInsets.fromLTRB(3.0, 3.0, 0.0, 8.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(7.0),
                          child: Image.network(
                            'https://upload.wikimedia.org/wikipedia/id/thumb/6/69/Jembatanamperakalasenja.jpg/250px-Jembatanamperakalasenja.jpg',
                            width: 200,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.fromLTRB(3.0, 3.0, 0.0, 8.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(7.0),
                          child: Image.network(
                            'https://upload.wikimedia.org/wikipedia/id/thumb/6/69/Jembatanamperakalasenja.jpg/250px-Jembatanamperakalasenja.jpg',
                            width: 200,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.fromLTRB(3.0, 3.0, 0.0, 8.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(7.0),
                          child: Image.network(
                            'https://upload.wikimedia.org/wikipedia/id/thumb/6/69/Jembatanamperakalasenja.jpg/250px-Jembatanamperakalasenja.jpg',
                            width: 200,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      Padding(
                        padding:
                            const EdgeInsets.fromLTRB(3.0, 3.0, 0.0, 8.0),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(7.0),
                          child: Image.network(
                            'https://upload.wikimedia.org/wikipedia/id/thumb/6/69/Jembatanamperakalasenja.jpg/250px-Jembatanamperakalasenja.jpg',
                            width: 200,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 20),

                // Bagian "AppBar Bawah" berisi NPM dan Nama
                Container(
                  width: double.infinity,
                  color: Colors.redAccent,
                  padding:
                      const EdgeInsets.symmetric(vertical: 16, horizontal: 7),
                  child: const Center(
                    child: Text(
                      'UTS_DIMAS ANDRIAN_2327240089',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Widget Baris Informasi
class InfoRow extends StatelessWidget {
  final IconData icon;
  final String label;

  const InfoRow({super.key, required this.icon, required this.label});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Icon(
          icon,
          color: Colors.redAccent,
          size: 20,
        ),
        const SizedBox(width: 8),
        Text(label),
      ],
    );
  }
}
