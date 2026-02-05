import '../../domain/entities/team_member.dart';
import '../../domain/repositories/team_member_repository.dart';
import '../datasources/in_memory_team_member_datasource.dart';
import '../models/team_member_model.dart';

class TeamMemberRepositoryImpl implements TeamMemberRepository {
  final InMemoryTeamMemberDataSource dataSource;

  TeamMemberRepositoryImpl({required this.dataSource});

  @override
  Future<List<TeamMember>> getTeamMembers() async {
    final models = await dataSource.getTeamMembers();
    return models.cast<TeamMember>();
  }

  @override
  Future<void> saveTeamMembers(List<TeamMember> members) async {
    final models = members
        .map((member) => TeamMemberModel(id: member.id, name: member.name))
        .toList();
    await dataSource.saveTeamMembers(models);
  }

  @override
  Future<void> clearTeamMembers() async {
    await dataSource.clearTeamMembers();
  }
}
