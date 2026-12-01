import 'dart:math';

import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const DiceApp());
}

const _boardRed = Color(0xFF9A2834);
const _headerRed = Color(0xFF7D1722);

class DiceApp extends StatelessWidget {
  const DiceApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Dice',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: _boardRed)),
      home: const DicePage(),
    );
  }
}

class DicePage extends StatefulWidget {
  const DicePage({super.key});

  @override
  State<DicePage> createState() => _DicePageState();
}

class _DicePageState extends State<DicePage> {
  final _random = Random();
  int _face = 1;

  void _roll() {
    setState(() {
      _face = _random.nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: _boardRed,
      appBar: AppBar(
        backgroundColor: _headerRed,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text('Dice'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset(
                  'assets/dice_$_face.png',
                  width: 200,
                  height: 200,
                  fit: BoxFit.contain,
                  excludeFromSemantics: true,
                ),
                const SizedBox(height: 12),
                Semantics(
                  liveRegion: true,
                  child: Text(
                    'Kết quả: $_face',
                    textAlign: TextAlign.center,
                    style: textTheme.titleLarge?.copyWith(color: Colors.white),
                  ),
                ),
                const SizedBox(height: 26),
                ElevatedButton(
                  onPressed: _roll,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.white,
                    foregroundColor: _headerRed,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 28,
                      vertical: 16,
                    ),
                  ),
                  child: const Text('Lắc xúc xắc'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
