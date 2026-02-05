import 'package:flutter_test/flutter_test.dart';
import 'package:claude_demo/features/team_treat_picker/domain/usecases/add_team_member.dart';
import 'package:claude_demo/features/team_treat_picker/domain/entities/team_member.dart';

void main() {
  late AddTeamMember useCase;

  setUp(() {
    useCase = AddTeamMember();
  });

  group('AddTeamMember', () {
    test('should create TeamMember when name is valid', () {
      // Arrange
      const name = 'John Doe';

      // Act
      final result = useCase(name);

      // Assert
      expect(result, isA<TeamMember>());
      expect(result.name, name);
      expect(result.id, isNotEmpty);
    });

    test('should generate unique ID', () {
      // Arrange
      const name = 'John Doe';

      // Act
      final result1 = useCase(name);
      final result2 = useCase(name);

      // Assert
      expect(result1.id, isNot(equals(result2.id)));
    });

    test('should throw InvalidNameException when name is empty', () {
      // Arrange
      const name = '';

      // Act & Assert
      expect(() => useCase(name), throwsA(isA<InvalidNameException>()));
    });

    test('should throw InvalidNameException when name is whitespace only', () {
      // Arrange
      const name = '   ';

      // Act & Assert
      expect(() => useCase(name), throwsA(isA<InvalidNameException>()));
    });

    test('should trim whitespace from name', () {
      // Arrange
      const name = '  John Doe  ';

      // Act
      final result = useCase(name);

      // Assert
      expect(result.name, 'John Doe');
    });
  });
}
