import 'dart:async';

import 'package:audioplayers/audioplayers.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const XylophoneApp());
}

const _background = Color(0xFF121218);
const _keys = [
  (name: 'Đô', color: Color(0xFFF44336)),
  (name: 'Rê', color: Color(0xFFFF9800)),
  (name: 'Mi', color: Color(0xFFFFEB3B)),
  (name: 'Fa', color: Color(0xFF4CAF50)),
  (name: 'Sol', color: Color(0xFF009688)),
  (name: 'La', color: Color(0xFF2196F3)),
  (name: 'Si', color: Color(0xFF9C27B0)),
];

class XylophoneApp extends StatelessWidget {
  const XylophoneApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Xylophone',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _keys.first.color,
          brightness: Brightness.dark,
        ),
      ),
      home: const XylophonePage(),
    );
  }
}

class XylophonePage extends StatefulWidget {
  const XylophonePage({super.key});

  @override
  State<XylophonePage> createState() => _XylophonePageState();
}

class _XylophonePageState extends State<XylophonePage> {
  final _players = List.generate(_keys.length, (_) => AudioPlayer());

  Future<void> _playNote(int index) async {
    try {
      final player = _players[index];
      if (player.state == PlayerState.playing) {
        await player.stop();
      }
      await player.play(AssetSource('note${index + 1}.wav'));
    } catch (error, stackTrace) {
      debugPrint('Could not play note ${index + 1}: $error\n$stackTrace');
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(
          SnackBar(content: Text('Không phát được nốt ${_keys[index].name}.')),
        );
    }
  }

  @override
  void dispose() {
    for (final player in _players) {
      unawaited(player.dispose());
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text('Xylophone'),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(12, 4, 12, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final (index, note) in _keys.indexed)
                Expanded(
                  child: Padding(
                    padding: const EdgeInsets.symmetric(vertical: 3),
                    child: Semantics(
                      label: 'Nốt ${note.name}',
                      child: TextButton(
                        onPressed: () => unawaited(_playNote(index)),
                        style: TextButton.styleFrom(
                          backgroundColor: note.color,
                          overlayColor: const Color(0x66000000),
                          minimumSize: Size.zero,
                          padding: EdgeInsets.zero,
                          tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                          shape: const StadiumBorder(),
                        ),
                        child: const SizedBox.expand(),
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
