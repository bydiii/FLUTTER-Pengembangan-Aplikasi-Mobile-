import 'package:material_ui/material_ui.dart';

class StatefulPage extends StatefulWidget {
  const StatefulPage({super.key});

  @override
  State<StatefulPage> createState() => _StatefulPageState();
}

class _StatefulPageState extends State<StatefulPage> {
  double _ukuranTeks = 16.0;

  void _perbesarTeks() {
    setState(() {
      _ukuranTeks += 4.0;
    });
  }

  void _resetTeks() {
    setState(() {
      _ukuranTeks = 16.0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('2. Stateful Widget'),
        backgroundColor: Colors.teal.shade100,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              'Ukuran Teks: ${_ukuranTeks.toInt()}',
              style: TextStyle(
                fontSize: _ukuranTeks,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 24),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _perbesarTeks,
                  child: const Text('Perbesar Teks'),
                ),
                const SizedBox(width: 12),
                OutlinedButton(
                  onPressed: _resetTeks,
                  child: const Text('Reset'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}