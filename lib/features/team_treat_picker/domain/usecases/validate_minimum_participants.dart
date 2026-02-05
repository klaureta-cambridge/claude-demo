import '../entities/team_member.dart';

class ValidateMinimumParticipants {
  bool call(List<TeamMember> participants) {
    return participants.length >= 2;
  }
}
