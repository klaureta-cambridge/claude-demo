import 'dart:math';
import 'package:flutter_test/flutter_test.dart';
import 'package:claude_demo/features/team_treat_picker/domain/usecases/select_random_winner.dart';
import 'package:claude_demo/features/team_treat_picker/domain/entities/team_member.dart';
import 'package:claude_demo/features/team_treat_picker/domain/entities/picker_result.dart';

class MockRandom implements Random {
  final int _nextIntValue;

  MockRandom(this._nextIntValue);

  @override
  int nextInt(int max) => _nextIntValue;

  @override
  bool nextBool() => throw UnimplementedError();

  @override
  double nextDouble() => throw UnimplementedError();
}

void main() {
  group('SelectRandomWinner', () {
    test('should select random winner from participants', () {
      // Arrange
      const member1 = TeamMember(id: '1', name: 'John');
      const member2 = TeamMember(id: '2', name: 'Jane');
      const participants = [member1, member2];
      final mockRandom = MockRandom(1);
      final useCase = SelectRandomWinner(random: mockRandom);

      // Act
      final result = useCase(participants);

      // Assert
      expect(result, isA<PickerResult>());
      expect(result.winner, member2); // Index 1
    });

    test('should create PickerResult with winner and participants', () {
      // Arrange
      const member1 = TeamMember(id: '1', name: 'John');
      const member2 = TeamMember(id: '2', name: 'Jane');
      const participants = [member1, member2];
      final mockRandom = MockRandom(0);
      final useCase = SelectRandomWinner(random: mockRandom);

      // Act
      final result = useCase(participants);

      // Assert
      expect(result.winner, member1);
      expect(result.participants, participants);
    });

    test('should throw InsufficientParticipantsException when less than 2 members', () {
      // Arrange
      const participants = [TeamMember(id: '1', name: 'John')];
      final useCase = SelectRandomWinner();

      // Act & Assert
      expect(
        () => useCase(participants),
        throwsA(isA<InsufficientParticipantsException>()),
      );
    });

    test('should throw InsufficientParticipantsException when empty list', () {
      // Arrange
      const participants = <TeamMember>[];
      final useCase = SelectRandomWinner();

      // Act & Assert
      expect(
        () => useCase(participants),
        throwsA(isA<InsufficientParticipantsException>()),
      );
    });

    test('should use injected Random instance', () {
      // Arrange
      const member1 = TeamMember(id: '1', name: 'John');
      const member2 = TeamMember(id: '2', name: 'Jane');
      const member3 = TeamMember(id: '3', name: 'Bob');
      const participants = [member1, member2, member3];
      final mockRandom = MockRandom(2);
      final useCase = SelectRandomWinner(random: mockRandom);

      // Act
      final result = useCase(participants);

      // Assert
      expect(result.winner, member3); // Index 2
    });

    test('should include timestamp in result', () {
      // Arrange
      const member1 = TeamMember(id: '1', name: 'John');
      const member2 = TeamMember(id: '2', name: 'Jane');
      const participants = [member1, member2];
      final useCase = SelectRandomWinner();
      final beforeTime = DateTime.now();

      // Act
      final result = useCase(participants);
      final afterTime = DateTime.now();

      // Assert
      expect(result.timestamp.isAfter(beforeTime.subtract(const Duration(seconds: 1))), true);
      expect(result.timestamp.isBefore(afterTime.add(const Duration(seconds: 1))), true);
    });
  });
}
