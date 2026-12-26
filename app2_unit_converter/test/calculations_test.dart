import 'package:flutter_test/flutter_test.dart';
import 'package:app2_unit_converter/models/course.dart';
import 'package:app2_unit_converter/services/unit_converter.dart';

void main() {
  test('temperature converts in both directions and includes Kelvin', () {
    expect(
      UnitConverter.convert('Temperature', 100, '°C', '°F'),
      closeTo(212, 1e-9),
    );
    expect(
      UnitConverter.convert('Temperature', 32, '°F', '°C'),
      closeTo(0, 1e-9),
    );
    expect(
      UnitConverter.convert('Temperature', 0, '°C', 'K'),
      closeTo(273.15, 1e-9),
    );
  });

  test('length and weight convert through base units', () {
    expect(UnitConverter.convert('Length', 2, 'm', 'cm'), closeTo(200, 1e-9));
    expect(
      UnitConverter.convert('Length', 1, 'ft', 'm'),
      closeTo(0.3048, 1e-9),
    );
    expect(
      UnitConverter.convert('Weight', 1, 'kg', 'lb'),
      closeTo(2.20462262, 1e-8),
    );
    expect(UnitConverter.convert('Weight', 1, 'kg', 'g'), closeTo(1000, 1e-9));
  });

  test('conversion validation rejects empty and invalid data', () {
    expect(UnitConverter.validationError('Length', 'm', ''), isNotNull);
    expect(UnitConverter.validationError('Weight', 'kg', 'hello'), isNotNull);
    expect(UnitConverter.validationError('Weight', 'kg', '-2'), isNotNull);
    expect(
      UnitConverter.validationError('Temperature', '°C', '-300'),
      isNotNull,
    );
    expect(UnitConverter.validationError('Temperature', '°C', '-20'), isNull);
    expect(UnitConverter.validationError('Length', 'm', 'NaN'), isNotNull);
  });

  test('GPA is weighted by credit units, handles F and empty list', () {
    final courses = [
      const Course(name: 'CSC 307', credits: 3, grade: 'A'),
      const Course(name: 'SEN 301', credits: 2, grade: 'B'),
      const Course(name: 'GST 301', credits: 1, grade: 'F'),
    ];
    expect(GpaCalculator.credits(courses), 6);
    expect(GpaCalculator.qualityPoints(courses), 23);
    expect(GpaCalculator.calculate(courses), closeTo(23 / 6, 1e-9));
    courses.removeLast();
    expect(GpaCalculator.calculate(courses), closeTo(4.6, 1e-9));
    expect(GpaCalculator.calculate([]), isNull);
  });
}
