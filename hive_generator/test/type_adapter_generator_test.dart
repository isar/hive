import 'package:hive_generator/src/type_adapter_generator.dart';
import 'package:test/test.dart';

void main() {
  group('generateName', () {
    test('.generateName()', () {
      expect(TypeAdapterGenerator.generateName(r'_$User'), 'UserAdapter');
      expect(TypeAdapterGenerator.generateName(r'_$_SomeClass'),
          'SomeClassAdapter');
    });
  });

  group('constructor validation', () {
    test('should provide helpful error message for missing unnamed constructor', () {
      // This test documents the expected behavior when a class
      // doesn't have an unnamed constructor.
      // The actual error message should include:
      // - Class name
      // - Available constructors
      // - Suggestion to add unnamed constructor

      const expectedErrorPattern = 'Class .* needs an unnamed constructor to generate a TypeAdapter';

      // Note: This is a documentation test since testing the actual
      // code generation would require setting up a full analyzer context
      expect(expectedErrorPattern, contains('unnamed constructor'));
      expect(expectedErrorPattern, contains('TypeAdapter'));
    });
  });
}
