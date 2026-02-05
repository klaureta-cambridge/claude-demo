import '../models/team_member_model.dart';

class InMemoryTeamMemberDataSource {
  List<TeamMemberModel> _members = [];

  Future<List<TeamMemberModel>> getTeamMembers() async {
    return List.unmodifiable(_members);
  }

  Future<void> saveTeamMembers(List<TeamMemberModel> members) async {
    _members = List.from(members);
  }

  Future<void> clearTeamMembers() async {
    _members = [];
  }
}
