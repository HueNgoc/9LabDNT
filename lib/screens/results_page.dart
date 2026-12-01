import 'package:material_ui/material_ui.dart';

import '../calculator_brain.dart';
import '../components/calculator_widgets.dart';
import '../constants.dart';

class ResultsPage extends StatelessWidget {
  const ResultsPage({required this.result, super.key});

  final BmiResult result;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    final labelTint = switch (result.category) {
      BmiCategory.underweight => const Color(0xFFFFCC80),
      BmiCategory.normal => const Color(0xFF8DE4BC),
      BmiCategory.overweight => const Color(0xFFFFC280),
      BmiCategory.obesity => const Color(0xFFFFA4AC),
    };

    return Scaffold(
      appBar: AppBar(centerTitle: true, title: const Text('BMI Results')),
      bottomNavigationBar: BottomButton(
        label: 'RE-CALCULATE',
        onPressed: () => Navigator.of(context).pop(),
      ),
      body: SafeArea(
        top: false,
        bottom: false,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: contentWidth),
              child: ReusableCard(
                child: Padding(
                  padding: const EdgeInsets.symmetric(vertical: 24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(
                        result.category.label,
                        textAlign: TextAlign.center,
                        style: textTheme.titleMedium?.copyWith(
                          color: labelTint,
                          fontWeight: FontWeight.w700,
                          letterSpacing: 1.1,
                        ),
                      ),
                      const SizedBox(height: 14),
                      Text(
                        result.displayValue,
                        textAlign: TextAlign.center,
                        style: textTheme.displayMedium?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'kg/m²',
                        textAlign: TextAlign.center,
                        style: textTheme.bodyMedium?.copyWith(
                          color: labelColor,
                        ),
                      ),
                      const SizedBox(height: 20),
                      Text(
                        result.category.interpretation,
                        textAlign: TextAlign.center,
                        style: textTheme.bodyLarge,
                      ),
                      const SizedBox(height: 12),
                      Text(
                        'BMI là chỉ số sàng lọc.',
                        textAlign: TextAlign.center,
                        style: textTheme.bodySmall?.copyWith(color: labelColor),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
