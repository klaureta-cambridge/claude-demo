import '../entities/team_member.dart';

class RemoveTeamMember {
  List<TeamMember> call({
    required String memberId,
    required List<TeamMember> members,
  }) {
    return members.where((member) => member.id != memberId).toList();
  }
}
