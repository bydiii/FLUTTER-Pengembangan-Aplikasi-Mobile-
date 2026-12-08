import 'package:material_ui/material_ui.dart';

class DetailWisataPage extends StatelessWidget {
  const DetailWisataPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Latihan 1: Detail Wisata'),
        backgroundColor: Colors.teal.shade100,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: <Widget>[
              Container(
                margin: const EdgeInsets.only(top: 24.0),
                child: const Text(
                  'Kawah Putih Ciwidey',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 30.0, fontWeight: FontWeight.bold),
                ),
              ),
              Container(
                margin: const EdgeInsets.symmetric(vertical: 20.0),
                child: const Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: <Widget>[
                    Column(
                      children: <Widget>[
                        Icon(Icons.calendar_today, color: Colors.teal),
                        SizedBox(height: 8.0),
                        Text('Buka Setiap Hari'),
                      ],
                    ),
                    Column(
                      children: <Widget>[
                        Icon(Icons.access_time, color: Colors.teal),
                        SizedBox(height: 8.0),
                        Text('07.00 - 17.00'),
                      ],
                    ),
                    Column(
                      children: <Widget>[
                        Icon(Icons.monetization_on, color: Colors.teal),
                        SizedBox(height: 8.0),
                        Text('Rp 30.000'),
                      ],
                    ),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.all(20.0),
                child: const Text(
                  'Berada di kawasan Ciwidey, Kabupaten Bandung, Kawah Putih merupakan objek wisata danau kawah vulkanik yang terbentuk dari letusan Gunung Patuha. Tempat ini terkenal dengan tanahnya yang berwarna putih serta air danau yang dapat berubah warna sesuai kadar belerang dan suhu udara.',
                  textAlign: TextAlign.center,
                  style: TextStyle(fontSize: 16.0, height: 1.5),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
