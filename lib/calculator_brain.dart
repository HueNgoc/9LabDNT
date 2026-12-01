enum BmiCategory {
  underweight(
    'UNDERWEIGHT',
    'BMI nằm dưới khoảng cân nặng tham chiếu. Nếu bạn lo về cân nặng hoặc có thay đổi cân nặng ngoài ý muốn, hãy trao đổi với nhân viên y tế.',
  ),
  normal(
    'NORMAL',
    'BMI nằm trong khoảng cân nặng tham chiếu. Hãy tiếp tục duy trì chế độ ăn cân bằng và vận động phù hợp.',
  ),
  overweight(
    'OVERWEIGHT',
    'BMI cao hơn khoảng cân nặng tham chiếu. Nhân viên y tế có thể giúp bạn xem xét kết quả cùng các chỉ số khác.',
  ),
  obesity(
    'OBESITY',
    'BMI nằm trong khoảng béo phì theo ngưỡng sàng lọc. Hãy trao đổi với nhân viên y tế nếu bạn cần đánh giá thêm.',
  );

  const BmiCategory(this.label, this.interpretation);

  final String label;
  final String interpretation;
}

class BmiResult {
  const BmiResult({required this.value, required this.category});

  final double value;
  final BmiCategory category;

  String get displayValue => value.toStringAsFixed(1);
}

class CalculatorBrain {
  const CalculatorBrain({required this.heightCm, required this.weightKg});

  final int heightCm;
  final int weightKg;

  BmiResult calculate() {
    final heightMetres = heightCm / 100;
    final rawBmi = weightKg / (heightMetres * heightMetres);
    final value = double.parse(rawBmi.toStringAsFixed(1));
    final category = switch (value) {
      < 18.5 => BmiCategory.underweight,
      < 25 => BmiCategory.normal,
      < 30 => BmiCategory.overweight,
      _ => BmiCategory.obesity,
    };
    return BmiResult(value: value, category: category);
  }
}
