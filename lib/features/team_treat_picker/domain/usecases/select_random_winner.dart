import 'dart:math';
import '../entities/team_member.dart';
import '../entities/picker_result.dart';

class InsufficientParticipantsException implements Exception {
  final String message;
  InsufficientParticipantsException([
    this.message = 'At least 2 participants are required',
  ]);

  @override
  String toString() => 'InsufficientParticipantsException: $message';
}

class SelectRandomWinner {
  final Random random;

  SelectRandomWinner({Random? random}) : random = random ?? Random();

  PickerResult call(List<TeamMember> participants) {
    if (participants.length < 2) {
      throw InsufficientParticipantsException();
    }

    final winnerIndex = random.nextInt(participants.length);
    final winner = participants[winnerIndex];

    return PickerResult(
      winner: winner,
      participants: participants,
      timestamp: DateTime.now(),
    );
  }
}
