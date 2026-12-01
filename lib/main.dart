import 'package:cupertino_ui/cupertino_ui.dart' show CupertinoIcons;
import 'package:material_ui/material_ui.dart';

void main() {
  runApp(const MiCardApp());
}

const _background = Color(0xFFC2410C);
const _header = Color(0xFF9A3412);

class MiCardApp extends StatelessWidget {
  const MiCardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mi Card',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorScheme: ColorScheme.fromSeed(seedColor: _header)),
      home: const MiCardPage(),
    );
  }
}

class MiCardPage extends StatelessWidget {
  const MiCardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      backgroundColor: _background,
      appBar: AppBar(
        backgroundColor: _header,
        foregroundColor: Colors.white,
        centerTitle: true,
        title: const Text('Mi Card'),
      ),
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 32),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 420),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  ClipOval(
                    child: Image.asset(
                      'images/avatar.png',
                      width: 120,
                      height: 120,
                      fit: BoxFit.cover,
                      semanticLabel: 'Ảnh đại diện của Ngọc Huệ',
                    ),
                  ),
                  const SizedBox(height: 20),
                  Text(
                    'Ngọc Huệ',
                    textAlign: TextAlign.center,
                    style: textTheme.headlineMedium?.copyWith(
                      color: Colors.white,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Sinh Viên',
                    textAlign: TextAlign.center,
                    style: textTheme.titleMedium?.copyWith(
                      color: const Color(0xFFFFEDD5),
                    ),
                  ),
                  const SizedBox(height: 24),
                  const _ContactCard(
                    icon: CupertinoIcons.phone_fill,
                    label: 'Điện thoại',
                    value: '0376712640',
                  ),
                  const SizedBox(height: 12),
                  const _ContactCard(
                    icon: CupertinoIcons.envelope_fill,
                    label: 'Email',
                    value: 'hueltn.23it@vku.udn.vn',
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

class _ContactCard extends StatelessWidget {
  const _ContactCard({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Colors.white,
      margin: EdgeInsets.zero,
      child: ListTile(
        leading: Icon(icon, color: _header),
        title: Text(label),
        subtitle: Text(value),
      ),
    );
  }
}
