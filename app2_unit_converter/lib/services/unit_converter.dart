/// All unit conversion formulas live here, away from the UI.
class UnitConverter {
  static const categories = <String, List<String>>{
    'Temperature': ['°C', '°F', 'K'],
    'Length': ['m', 'cm', 'km', 'ft', 'in'],
    'Weight': ['kg', 'g', 'lb', 'oz'],
  };

  // Multipliers to convert each unit into metres or kilograms.
  static const _length = <String, double>{
    'm': 1,
    'cm': 0.01,
    'km': 1000,
    'ft': 0.3048,
    'in': 0.0254,
  };
  static const _weight = <String, double>{
    'kg': 1,
    'g': 0.001,
    'lb': 0.45359237,
    'oz': 0.028349523125,
  };

  static String? validationError(String category, String from, String input) {
    final value = double.tryParse(input.trim());
    if (input.trim().isEmpty) return 'Enter a value.';
    if (value == null || !value.isFinite) return 'Enter a valid number.';
    if (category != 'Temperature' && value < 0) {
      return 'Length and weight cannot be negative.';
    }
    if (category == 'Temperature') {
      if ((from == '°C' && value < -273.15) ||
          (from == '°F' && value < -459.67) ||
          (from == 'K' && value < 0)) {
        return 'Temperature cannot be below absolute zero.';
      }
    }
    return null;
  }

  static double convert(String category, double value, String from, String to) {
    if (from == to) return value;
    if (category == 'Temperature') {
      // Convert to Celsius first, then into the target temperature scale.
      final celsius = switch (from) {
        '°F' => (value - 32) * 5 / 9,
        'K' => value - 273.15,
        _ => value,
      };
      return switch (to) {
        '°F' => celsius * 9 / 5 + 32,
        'K' => celsius + 273.15,
        _ => celsius,
      };
    }

    // One common base unit avoids writing a formula for every unit pair.
    final factors = category == 'Length' ? _length : _weight;
    return value * factors[from]! / factors[to]!;
  }

  static String format(double value) {
    if (value == 0) return '0';
    if (value.abs() >= 1e12 || value.abs() < 0.000001) {
      return value.toStringAsExponential(6);
    }
    return value.toStringAsFixed(6).replaceFirst(RegExp(r'\.?0+$'), '');
  }
}
