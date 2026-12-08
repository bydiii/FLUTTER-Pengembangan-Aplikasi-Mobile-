import 'package:material_ui/material_ui.dart';

class DetailWisataPage extends StatelessWidget {
  const DetailWisataPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Detail Tempat Wisata'),
        backgroundColor: Colors.teal.shade100,
        actions: const [
          // Tombol Favorit di pojok kanan AppBar
          FavoriteButton(),
        ],
      ),
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Banner Gambar Tempat Wisata
            Image.network(
              'https://images.unsplash.com/photo-1588668214407-6ea9a6d8c272?auto=format&fit=crop&w=900&q=80',
              height: 250,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) => Container(
                height: 250,
                color: Colors.grey.shade300,
                child: const Icon(Icons.landscape, size: 80, color: Colors.grey),
              ),
            ),
            // Judul & Lokasi Tempat Wisata
            Container(
              margin: const EdgeInsets.only(top: 20.0),
              child: const Column(
                children: [
                  Text(
                    'Kawah Putih Ciwidey',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 28.0,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  SizedBox(height: 4.0),
                  Text(
                    'Ciwidey, Kabupaten Bandung',
                    style: TextStyle(
                      fontSize: 15.0,
                      color: Colors.grey,
                    ),
                  ),
                ],
              ),
            ),
            // Baris Informasi (Hari, Jam, Harga)
            Container(
              margin: const EdgeInsets.symmetric(vertical: 20.0, horizontal: 16.0),
              padding: const EdgeInsets.symmetric(vertical: 16.0),
              decoration: BoxDecoration(
                color: Colors.teal.shade50,
                borderRadius: BorderRadius.circular(12.0),
              ),
              child: const Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  Column(
                    children: [
                      Icon(Icons.calendar_today, color: Colors.teal),
                      SizedBox(height: 8.0),
                      Text('Buka Setiap Hari'),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.access_time, color: Colors.teal),
                      SizedBox(height: 8.0),
                      Text('07:00 - 17:00'),
                    ],
                  ),
                  Column(
                    children: [
                      Icon(Icons.monetization_on, color: Colors.teal),
                      SizedBox(height: 8.0),
                      Text('Rp 30.000'),
                    ],
                  ),
                ],
              ),
            ),
            // Deskripsi Tempat Wisata
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8.0),
              child: const Text(
                'Kawah Putih adalah sebuah tempat wisata di Jawa Barat yang terletak di kawasan Ciwidey, Kabupaten Bandung. Kawah ini merupakan danau yang terbentuk akibat letusan Gunung Patuha dengan tanah berwarna putih dan air kawah yang berwarna putih kehijauan yang unik.',
                textAlign: TextAlign.justify,
                style: TextStyle(fontSize: 16.0, height: 1.5),
              ),
            ),
            const SizedBox(height: 24.0),
          ],
        ),
      ),
    );
  }
}

// Widget Stateful terpisah khusus untuk tombol Favorit
class FavoriteButton extends StatefulWidget {
  const FavoriteButton({super.key});

  @override
  State<FavoriteButton> createState() => _FavoriteButtonState();
}

class _FavoriteButtonState extends State<FavoriteButton> {
  bool _isFavorite = false;

  @override
  Widget build(BuildContext context) {
    return IconButton(
      icon: Icon(
        _isFavorite ? Icons.favorite : Icons.favorite_border,
        color: Colors.red,
      ),
      onPressed: () {
        setState(() {
          _isFavorite = !_isFavorite;
        });

        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(
            content: Text(
              _isFavorite
                  ? 'Ditambahkan ke tempat favorit!'
                  : 'Dihapus dari tempat favorit.',
            ),
            duration: const Duration(seconds: 1),
          ),
        );
      },
    );
  }
}