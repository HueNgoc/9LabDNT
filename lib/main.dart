import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const IAmRichApp());
}

class IAmRichApp extends StatelessWidget {
  const IAmRichApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'I Am Rich',
      debugShowCheckedModeBanner: false,
      home: Scaffold(
        backgroundColor: const Color(0xFFFCF6FE),
        appBar: AppBar(
          backgroundColor: const Color(0xFFF57C14),
          foregroundColor: Colors.black,
          centerTitle: true,
          title: const Text('I Am Rich'),
        ),
        body: SafeArea(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: Image.asset(
                'images/diamond.png',
                width: 420,
                fit: BoxFit.contain,
                semanticLabel: 'Viên kim cương hồng',
              ),
            ),
          ),
        ),
      ),
    );
  }
}
