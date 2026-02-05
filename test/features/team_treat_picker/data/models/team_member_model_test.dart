import 'dart:convert';
import 'package:flutter_test/flutter_test.dart';
import 'package:claude_demo/features/team_treat_picker/data/models/team_member_model.dart';
import 'package:claude_demo/features/team_treat_picker/domain/entities/team_member.dart';

void main() {
  const tTeamMemberModel = TeamMemberModel(
    id: '123',
    name: 'John Doe',
  );

  group('TeamMemberModel', () {
    test('should be a subclass of TeamMember entity', () {
      // Assert
      expect(tTeamMemberModel, isA<TeamMember>());
    });

    test('should serialize to JSON correctly', () {
      // Act
      final result = tTeamMemberModel.toJson();

      // Assert
      expect(result, {
        'id': '123',
        'name': 'John Doe',
      });
    });

    test('should deserialize from JSON correctly', () {
      // Arrange
      final jsonMap = {
        'id': '123',
        'name': 'John Doe',
      };

      // Act
      final result = TeamMemberModel.fromJson(jsonMap);

      // Assert
      expect(result, tTeamMemberModel);
      expect(result.id, '123');
      expect(result.name, 'John Doe');
    });

    test('should handle special characters in name', () {
      // Arrange
      const modelWithSpecialChars = TeamMemberModel(
        id: '456',
        name: 'José Martínez-O\'Neil',
      );

      // Act
      final json = modelWithSpecialChars.toJson();
      final result = TeamMemberModel.fromJson(json);

      // Assert
      expect(result, modelWithSpecialChars);
      expect(result.name, 'José Martínez-O\'Neil');
    });

    test('should handle JSON string conversion', () {
      // Arrange
      final jsonString = jsonEncode({
        'id': '123',
        'name': 'John Doe',
      });

      // Act
      final jsonMap = jsonDecode(jsonString) as Map<String, dynamic>;
      final result = TeamMemberModel.fromJson(jsonMap);

      // Assert
      expect(result, tTeamMemberModel);
    });
  });
}
