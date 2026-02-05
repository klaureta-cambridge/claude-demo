import '../entities/team_member.dart';

abstract class TeamMemberRepository {
  Future<List<TeamMember>> getTeamMembers();
  Future<void> saveTeamMembers(List<TeamMember> members);
  Future<void> clearTeamMembers();
}
