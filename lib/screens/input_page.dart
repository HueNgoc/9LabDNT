import 'package:material_ui/material_ui.dart';

import '../calculator_brain.dart';
import '../components/calculator_widgets.dart';
import '../constants.dart';
import 'results_page.dart';

enum _Gender { male, female }

class InputPage extends StatefulWidget {
  const InputPage({super.key});

  @override
  State<InputPage> createState() => _InputPageState();
}

class _InputPageState extends State<InputPage> {
  _Gender? _gender;
  int _height = 190;
  int _weight = 60;
  int _age = 30;

  void _calculate() {
    final result = CalculatorBrain(
      heightCm: _height,
      weightKg: _weight,
    ).calculate();

    Navigator.of(context).push<void>(
      MaterialPageRoute(builder: (_) => ResultsPage(result: result)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;

    return Scaffold(
      appBar: AppBar(centerTitle: true, title: const Text('BMI Calculator')),
      bottomNavigationBar: BottomButton(
        label: 'CALCULATE',
        onPressed: _calculate,
      ),
      body: SafeArea(
        top: false,
        bottom: false,
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: contentWidth),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: ReusableCard(
                          selected: _gender == _Gender.male,
                          onTap: () => setState(() => _gender = _Gender.male),
                          child: const IconContent(
                            icon: Icons.male,
                            label: 'MALE',
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: ReusableCard(
                          selected: _gender == _Gender.female,
                          onTap: () => setState(() => _gender = _Gender.female),
                          child: const IconContent(
                            icon: Icons.female,
                            label: 'FEMALE',
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ReusableCard(
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          'HEIGHT',
                          style: textTheme.labelLarge?.copyWith(
                            color: labelColor,
                          ),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          '$_height cm',
                          style: textTheme.headlineMedium?.copyWith(
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                        SliderTheme(
                          data: SliderTheme.of(context).copyWith(
                            activeTrackColor: accentColor,
                            thumbColor: accentColor,
                            inactiveTrackColor: const Color(0xFF5B617A),
                          ),
                          child: Slider(
                            min: 120,
                            max: 220,
                            divisions: 100,
                            value: _height.toDouble(),
                            label: '$_height cm',
                            semanticFormatterCallback: (value) =>
                                '${value.round()} centimeters',
                            onChanged: (value) =>
                                setState(() => _height = value.round()),
                          ),
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(height: 12),
                  Row(
                    children: [
                      Expanded(
                        child: _CounterCard(
                          label: 'WEIGHT',
                          value: '$_weight kg',
                          decreaseLabel: 'Giảm cân nặng',
                          increaseLabel: 'Tăng cân nặng',
                          decrease: _weight > 1
                              ? () => setState(() => _weight--)
                              : null,
                          increase: _weight < 500
                              ? () => setState(() => _weight++)
                              : null,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _CounterCard(
                          label: 'AGE',
                          value: '$_age',
                          decreaseLabel: 'Giảm tuổi',
                          increaseLabel: 'Tăng tuổi',
                          decrease: _age > minimumAdultAge
                              ? () => setState(() => _age--)
                              : null,
                          increase: _age < 130
                              ? () => setState(() => _age++)
                              : null,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  Text(
                    'Dành cho người từ $minimumAdultAge tuổi.',
                    textAlign: TextAlign.center,
                    style: textTheme.bodySmall?.copyWith(color: labelColor),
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

class _CounterCard extends StatelessWidget {
  const _CounterCard({
    required this.label,
    required this.value,
    required this.decreaseLabel,
    required this.increaseLabel,
    required this.decrease,
    required this.increase,
  });

  final String label;
  final String value;
  final String decreaseLabel;
  final String increaseLabel;
  final VoidCallback? decrease;
  final VoidCallback? increase;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return ReusableCard(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(label, style: textTheme.labelLarge?.copyWith(color: labelColor)),
          const SizedBox(height: 4),
          Text(
            value,
            textAlign: TextAlign.center,
            style: textTheme.headlineSmall?.copyWith(
              fontWeight: FontWeight.w700,
            ),
          ),
          const SizedBox(height: 4),
          Wrap(
            alignment: WrapAlignment.center,
            spacing: 4,
            children: [
              RoundIconButton(
                icon: Icons.remove,
                tooltip: decreaseLabel,
                onPressed: decrease,
              ),
              RoundIconButton(
                icon: Icons.add,
                tooltip: increaseLabel,
                onPressed: increase,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
