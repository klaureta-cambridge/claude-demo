import 'package:flutter_test/flutter_test.dart';
import 'package:claude_demo/features/team_treat_picker/data/datasources/in_memory_team_member_datasource.dart';
import 'package:claude_demo/features/team_treat_picker/data/models/team_member_model.dart';

void main() {
  late InMemoryTeamMemberDataSource dataSource;

  setUp(() {
    dataSource = InMemoryTeamMemberDataSource();
  });

  group('InMemoryTeamMemberDataSource', () {
    test('should return empty list initially', () async {
      // Act
      final result = await dataSource.getTeamMembers();

      // Assert
      expect(result, isEmpty);
    });

    test('should store and retrieve team members', () async {
      // Arrange
      const members = [
        TeamMemberModel(id: '1', name: 'John'),
        TeamMemberModel(id: '2', name: 'Jane'),
      ];

      // Act
      await dataSource.saveTeamMembers(members);
      final result = await dataSource.getTeamMembers();

      // Assert
      expect(result, members);
      expect(result.length, 2);
    });

    test('should clear all members', () async {
      // Arrange
      const members = [
        TeamMemberModel(id: '1', name: 'John'),
        TeamMemberModel(id: '2', name: 'Jane'),
      ];
      await dataSource.saveTeamMembers(members);

      // Act
      await dataSource.clearTeamMembers();
      final result = await dataSource.getTeamMembers();

      // Assert
      expect(result, isEmpty);
    });

    test('should maintain list across multiple operations', () async {
      // Arrange
      const members1 = [
        TeamMemberModel(id: '1', name: 'John'),
      ];
      const members2 = [
        TeamMemberModel(id: '1', name: 'John'),
        TeamMemberModel(id: '2', name: 'Jane'),
      ];

      // Act & Assert
      await dataSource.saveTeamMembers(members1);
      var result = await dataSource.getTeamMembers();
      expect(result.length, 1);

      await dataSource.saveTeamMembers(members2);
      result = await dataSource.getTeamMembers();
      expect(result.length, 2);

      await dataSource.clearTeamMembers();
      result = await dataSource.getTeamMembers();
      expect(result, isEmpty);
    });

    test('should override previous members on save', () async {
      // Arrange
      const members1 = [
        TeamMemberModel(id: '1', name: 'John'),
        TeamMemberModel(id: '2', name: 'Jane'),
      ];
      const members2 = [
        TeamMemberModel(id: '3', name: 'Bob'),
      ];

      // Act
      await dataSource.saveTeamMembers(members1);
      await dataSource.saveTeamMembers(members2);
      final result = await dataSource.getTeamMembers();

      // Assert
      expect(result, members2);
      expect(result.length, 1);
    });
  });
}
