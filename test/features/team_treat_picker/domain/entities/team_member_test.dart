import 'package:flutter_test/flutter_test.dart';
import 'package:claude_demo/features/team_treat_picker/domain/entities/team_member.dart';

void main() {
  group('TeamMember', () {
    test('should create TeamMember with valid name', () {
      // Arrange
      const id = 'test-id-123';
      const name = 'John Doe';

      // Act
      const teamMember = TeamMember(id: id, name: name);

      // Assert
      expect(teamMember.id, id);
      expect(teamMember.name, name);
    });

    test('should have equality based on id', () {
      // Arrange
      const member1 = TeamMember(id: '1', name: 'John');
      const member2 = TeamMember(id: '1', name: 'Jane');
      const member3 = TeamMember(id: '2', name: 'John');

      // Assert
      expect(member1, equals(member2)); // Same id
      expect(member1, isNot(equals(member3))); // Different id
    });

    test('should be immutable', () {
      // Arrange
      const teamMember = TeamMember(id: '1', name: 'John');

      // Assert - This test verifies the class is properly const-able
      expect(teamMember, isA<TeamMember>());
      expect(teamMember.id, '1');
      expect(teamMember.name, 'John');
    });
  });
}
