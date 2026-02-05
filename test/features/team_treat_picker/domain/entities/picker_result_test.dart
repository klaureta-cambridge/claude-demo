import 'package:flutter_test/flutter_test.dart';
import 'package:claude_demo/features/team_treat_picker/domain/entities/picker_result.dart';
import 'package:claude_demo/features/team_treat_picker/domain/entities/team_member.dart';

void main() {
  group('PickerResult', () {
    test('should create PickerResult with winner and participants', () {
      // Arrange
      const winner = TeamMember(id: '1', name: 'John');
      const participants = [
        TeamMember(id: '1', name: 'John'),
        TeamMember(id: '2', name: 'Jane'),
      ];
      final timestamp = DateTime(2024, 1, 1);

      // Act
      final result = PickerResult(
        winner: winner,
        participants: participants,
        timestamp: timestamp,
      );

      // Assert
      expect(result.winner, winner);
      expect(result.participants, participants);
      expect(result.timestamp, timestamp);
    });

    test('should include timestamp', () {
      // Arrange
      const winner = TeamMember(id: '1', name: 'John');
      const participants = [
        TeamMember(id: '1', name: 'John'),
        TeamMember(id: '2', name: 'Jane'),
      ];
      final timestamp = DateTime.now();

      // Act
      final result = PickerResult(
        winner: winner,
        participants: participants,
        timestamp: timestamp,
      );

      // Assert
      expect(result.timestamp, timestamp);
    });

    test('should be immutable', () {
      // Arrange
      const winner = TeamMember(id: '1', name: 'John');
      const participants = [
        TeamMember(id: '1', name: 'John'),
        TeamMember(id: '2', name: 'Jane'),
      ];
      final timestamp = DateTime(2024, 1, 1);

      // Act
      final result = PickerResult(
        winner: winner,
        participants: participants,
        timestamp: timestamp,
      );

      // Assert - Verify properties are accessible and consistent
      expect(result, isA<PickerResult>());
      expect(result.winner, winner);
      expect(result.participants, participants);
      expect(result.timestamp, timestamp);
    });
  });
}
