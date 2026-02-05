import 'package:flutter_test/flutter_test.dart';
import 'package:claude_demo/features/team_treat_picker/domain/usecases/remove_team_member.dart';
import 'package:claude_demo/features/team_treat_picker/domain/entities/team_member.dart';

void main() {
  late RemoveTeamMember useCase;

  setUp(() {
    useCase = RemoveTeamMember();
  });

  group('RemoveTeamMember', () {
    test('should remove member from list when ID matches', () {
      // Arrange
      const member1 = TeamMember(id: '1', name: 'John');
      const member2 = TeamMember(id: '2', name: 'Jane');
      const member3 = TeamMember(id: '3', name: 'Bob');
      const members = [member1, member2, member3];

      // Act
      final result = useCase(memberId: '2', members: members);

      // Assert
      expect(result.length, 2);
      expect(result, contains(member1));
      expect(result, contains(member3));
      expect(result, isNot(contains(member2)));
    });

    test('should return list without removed member', () {
      // Arrange
      const member1 = TeamMember(id: '1', name: 'John');
      const member2 = TeamMember(id: '2', name: 'Jane');
      const members = [member1, member2];

      // Act
      final result = useCase(memberId: '1', members: members);

      // Assert
      expect(result, [member2]);
    });

    test('should handle removing non-existent ID gracefully', () {
      // Arrange
      const member1 = TeamMember(id: '1', name: 'John');
      const member2 = TeamMember(id: '2', name: 'Jane');
      const members = [member1, member2];

      // Act
      final result = useCase(memberId: '999', members: members);

      // Assert
      expect(result.length, 2);
      expect(result, contains(member1));
      expect(result, contains(member2));
    });

    test('should not modify original list (immutability)', () {
      // Arrange
      const member1 = TeamMember(id: '1', name: 'John');
      const member2 = TeamMember(id: '2', name: 'Jane');
      const members = [member1, member2];

      // Act
      final result = useCase(memberId: '1', members: members);

      // Assert
      expect(members.length, 2); // Original list unchanged
      expect(result.length, 1);
      expect(members, isNot(same(result))); // Different list instance
    });
  });
}
