import 'package:material_ui/material_ui.dart';

import 'question.dart';

void main() {
  runApp(const QuizzlerApp());
}

const _background = Color(0xFF131923);
const _panel = Color(0xFF222D3E);
const _accent = Color(0xFFA8CFFF);
const _correctColor = Color(0xFF12734E);
const _incorrectColor = Color(0xFFAA3545);

const _questions = [
  Question('Một giờ có 60 phút.', true),
  Question('Hình vuông có ba cạnh.', false),
  Question('Số 9 là số nguyên tố.', false),
  Question('Flutter sử dụng ngôn ngữ Dart.', true),
  Question('Một tuần có 8 ngày.', false),
  Question('Số 0 là số chẵn.', true),
  Question('Một byte có 8 bit.', true),
  Question('Hình chữ nhật luôn có bốn cạnh bằng nhau.', false),
  Question('Một kilômét bằng 1.000 mét.', true),
  Question('5 × 4 bằng 25.', false),
];

class QuizzlerApp extends StatelessWidget {
  const QuizzlerApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quizzler',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(
          seedColor: _accent,
          brightness: Brightness.dark,
        ),
      ),
      home: const QuizPage(),
    );
  }
}

class QuizPage extends StatefulWidget {
  const QuizPage({super.key});

  @override
  State<QuizPage> createState() => _QuizPageState();
}

class _QuizPageState extends State<QuizPage> {
  final List<bool> _results = [];

  bool get _finished => _results.length == _questions.length;

  Future<void> _submit(bool answer) async {
    if (_finished) return;

    final correct = _questions[_results.length].isTrue == answer;
    setState(() => _results.add(correct));
    if (!_finished) return;

    final score = _results.where((correct) => correct).length;
    await showDialog<void>(
      context: context,
      barrierDismissible: false,
      builder: (dialogContext) => AlertDialog(
        title: const Text('Hoàn thành'),
        content: Text('Bạn trả lời đúng $score/${_questions.length} câu.'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(dialogContext).pop(),
            child: const Text('Chơi lại'),
          ),
        ],
      ),
    );

    if (mounted) {
      setState(_results.clear);
    }
  }

  @override
  Widget build(BuildContext context) {
    final questionIndex = _finished ? _questions.length - 1 : _results.length;
    final question = _questions[questionIndex];
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _background,
        centerTitle: true,
        title: const Text('Quizzler'),
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 560),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 12, 20, 20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(
                    'Câu ${questionIndex + 1}/${_questions.length}',
                    style: textTheme.titleSmall?.copyWith(color: _accent),
                  ),
                  const SizedBox(height: 8),
                  LinearProgressIndicator(
                    value: _results.length / _questions.length,
                    minHeight: 5,
                    borderRadius: BorderRadius.circular(999),
                  ),
                  const SizedBox(height: 18),
                  Expanded(
                    child: Card(
                      color: _panel,
                      elevation: 0,
                      margin: EdgeInsets.zero,
                      child: Center(
                        child: SingleChildScrollView(
                          padding: const EdgeInsets.all(24),
                          child: Text(
                            question.text,
                            textAlign: TextAlign.center,
                            style: textTheme.headlineSmall,
                          ),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: _AnswerButton(
                          label: 'Đúng',
                          color: _correctColor,
                          onPressed: _finished ? null : () => _submit(true),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _AnswerButton(
                          label: 'Sai',
                          color: _incorrectColor,
                          onPressed: _finished ? null : () => _submit(false),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 14),
                  Wrap(
                    spacing: 7,
                    runSpacing: 7,
                    children: [
                      for (final (index, correct) in _results.indexed)
                        Semantics(
                          label:
                              'Câu ${index + 1}: ${correct ? 'đúng' : 'sai'}',
                          child: CircleAvatar(
                            radius: 13,
                            backgroundColor: correct
                                ? _correctColor
                                : _incorrectColor,
                            foregroundColor: Colors.white,
                            child: Icon(
                              correct ? Icons.check : Icons.close,
                              size: 17,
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
      ),
    );
  }
}

class _AnswerButton extends StatelessWidget {
  const _AnswerButton({
    required this.label,
    required this.color,
    required this.onPressed,
  });

  final String label;
  final Color color;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return TextButton(
      onPressed: onPressed,
      style: TextButton.styleFrom(
        backgroundColor: color,
        foregroundColor: Colors.white,
        minimumSize: const Size(0, 56),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      ),
      child: Text(label),
    );
  }
}
