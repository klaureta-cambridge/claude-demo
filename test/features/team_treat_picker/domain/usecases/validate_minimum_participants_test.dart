import 'package:flutter_test/flutter_test.dart';
import 'package:claude_demo/features/team_treat_picker/domain/usecases/validate_minimum_participants.dart';
import 'package:claude_demo/features/team_treat_picker/domain/entities/team_member.dart';

void main() {
  late ValidateMinimumParticipants useCase;

  setUp(() {
    useCase = ValidateMinimumParticipants();
  });

  group('ValidateMinimumParticipants', () {
    test('should return true when list has 2 or more members', () {
      // Arrange
      const members = [
        TeamMember(id: '1', name: 'John'),
        TeamMember(id: '2', name: 'Jane'),
      ];

      // Act
      final result = useCase(members);

      // Assert
      expect(result, true);
    });

    test('should return true when list has more than 2 members', () {
      // Arrange
      const members = [
        TeamMember(id: '1', name: 'John'),
        TeamMember(id: '2', name: 'Jane'),
        TeamMember(id: '3', name: 'Bob'),
      ];

      // Act
      final result = useCase(members);

      // Assert
      expect(result, true);
    });

    test('should return false when list has 1 member', () {
      // Arrange
      const members = [
        TeamMember(id: '1', name: 'John'),
      ];

      // Act
      final result = useCase(members);

      // Assert
      expect(result, false);
    });

    test('should return false when list is empty', () {
      // Arrange
      const members = <TeamMember>[];

      // Act
      final result = useCase(members);

      // Assert
      expect(result, false);
    });
  });
}
