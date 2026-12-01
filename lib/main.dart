import 'dart:math';

import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MagicBallApp());
}

const _background = Color(0xFF201942);
const _appBar = Color(0xFF171231);
const _accent = Color(0xFF9BECE2);
const _answers = [
  'THE\nANSWER\nIS YES',
  'YES',
  'NO',
  'THE\nANSWER\nIS NO',
  'MOST\nLIKELY',
  'NOT\nLIKELY',
  'ASK\nAGAIN\nLATER',
  'TRY\nAGAIN',
];

class MagicBallApp extends StatelessWidget {
  const MagicBallApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Magic 8 Ball',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: _accent)),
      home: const MagicBallPage(),
    );
  }
}

class MagicBallPage extends StatefulWidget {
  const MagicBallPage({super.key});

  @override
  State<MagicBallPage> createState() => _MagicBallPageState();
}

class _MagicBallPageState extends State<MagicBallPage> {
  final _random = Random();
  String _answer = '8';

  void _askBall() {
    setState(() {
      _answer = _answers[_random.nextInt(_answers.length)];
    });
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _appBar,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text('Magic 8 Ball'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 360),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _BallDisplay(answer: _answer),
                  const SizedBox(height: 12),
                  Text(
                    'Nghĩ một câu hỏi có hoặc không.',
                    textAlign: TextAlign.center,
                    style: textTheme.titleMedium?.copyWith(color: Colors.white),
                  ),
                  const SizedBox(height: 24),
                  ElevatedButton(
                    onPressed: _askBall,
                    style: ElevatedButton.styleFrom(
                      backgroundColor: _accent,
                      foregroundColor: _appBar,
                      padding: const EdgeInsets.symmetric(
                        horizontal: 24,
                        vertical: 16,
                      ),
                    ),
                    child: const Text('Nhận câu trả lời'),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _BallDisplay extends StatelessWidget {
  const _BallDisplay({required this.answer});

  final String answer;

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: answer == '8'
          ? 'Quả cầu tiên tri số 8'
          : answer.replaceAll('\n', ' '),
      liveRegion: true,
      child: ExcludeSemantics(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 228),
          child: AspectRatio(
            aspectRatio: 1,
            child: Stack(
              fit: StackFit.expand,
              children: [
                Image.asset('assets/magic_ball.png', fit: BoxFit.contain),
                Align(
                  alignment: const Alignment(0, 0.16),
                  child: FractionallySizedBox(
                    widthFactor: 0.32,
                    heightFactor: 0.23,
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        answer,
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: answer == '8' ? 24 : 12,
                          fontWeight: FontWeight.w700,
                          height: 1.08,
                        ),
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
