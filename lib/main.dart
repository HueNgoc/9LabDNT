import 'package:material_ui/material_ui.dart';

import 'story_brain.dart';

void main() {
  runApp(const DestiniApp());
}

const _night = Color(0xFF111B2E);
const _firstChoice = Color(0xFFAD3447);
const _secondChoice = Color(0xFF235C9E);

class DestiniApp extends StatelessWidget {
  const DestiniApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Destini',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _secondChoice,
          brightness: Brightness.dark,
        ),
      ),
      home: const DestiniPage(),
    );
  }
}

class DestiniPage extends StatefulWidget {
  const DestiniPage({super.key});

  @override
  State<DestiniPage> createState() => _DestiniPageState();
}

class _DestiniPageState extends State<DestiniPage> {
  final _storyBrain = StoryBrain();

  void _choose(int choice) {
    setState(() => _storyBrain.nextStory(choice));
  }

  @override
  Widget build(BuildContext context) {
    final story = _storyBrain.currentStory;
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: _night,
      appBar: AppBar(
        backgroundColor: _night,
        centerTitle: true,
        foregroundColor: Colors.white,
        title: const Text('Destini'),
      ),
      body: DecoratedBox(
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage('images/background.png'),
            fit: BoxFit.cover,
            colorFilter: ColorFilter.mode(Color(0x44111B2E), BlendMode.srcOver),
          ),
        ),
        child: SafeArea(
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 560),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Expanded(
                      child: Center(
                        child: SingleChildScrollView(
                          child: Container(
                            decoration: BoxDecoration(
                              color: const Color(0xE6111B2E),
                              borderRadius: BorderRadius.circular(20),
                            ),
                            padding: const EdgeInsets.all(24),
                            child: Semantics(
                              liveRegion: true,
                              child: Text(
                                story.storyTitle,
                                textAlign: TextAlign.center,
                                style: textTheme.headlineSmall?.copyWith(
                                  color: Colors.white,
                                  height: 1.35,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    _ChoiceButton(
                      label: story.choice1,
                      color: _firstChoice,
                      onPressed: () => _choose(1),
                    ),
                    Visibility(
                      visible: story.choice2 != null,
                      child: Padding(
                        padding: const EdgeInsets.only(top: 12),
                        child: _ChoiceButton(
                          label: story.choice2 ?? '',
                          color: _secondChoice,
                          onPressed: () => _choose(2),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _ChoiceButton extends StatelessWidget {
  const _ChoiceButton({
    required this.label,
    required this.color,
    required this.onPressed,
  });

  final String label;
  final Color color;
  final VoidCallback onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        foregroundColor: Colors.white,
        backgroundColor: color,
        minimumSize: const Size(0, 56),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
      ),
      child: Text(label, textAlign: TextAlign.center),
    );
  }
}
