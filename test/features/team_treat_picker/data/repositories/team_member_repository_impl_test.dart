import 'package:flutter_test/flutter_test.dart';
import 'package:claude_demo/features/team_treat_picker/data/repositories/team_member_repository_impl.dart';
import 'package:claude_demo/features/team_treat_picker/data/datasources/in_memory_team_member_datasource.dart';
import 'package:claude_demo/features/team_treat_picker/data/models/team_member_model.dart';
import 'package:claude_demo/features/team_treat_picker/domain/entities/team_member.dart';

class MockDataSource extends InMemoryTeamMemberDataSource {
  List<TeamMemberModel> _mockData = [];
  bool _shouldThrow = false;

  void setMockData(List<TeamMemberModel> data) {
    _mockData = data;
  }

  void setShouldThrow(bool value) {
    _shouldThrow = value;
  }

  @override
  Future<List<TeamMemberModel>> getTeamMembers() async {
    if (_shouldThrow) throw Exception('Data source error');
    return _mockData;
  }

  @override
  Future<void> saveTeamMembers(List<TeamMemberModel> members) async {
    if (_shouldThrow) throw Exception('Data source error');
    _mockData = members;
  }

  @override
  Future<void> clearTeamMembers() async {
    if (_shouldThrow) throw Exception('Data source error');
    _mockData = [];
  }
}

void main() {
  late TeamMemberRepositoryImpl repository;
  late MockDataSource mockDataSource;

  setUp(() {
    mockDataSource = MockDataSource();
    repository = TeamMemberRepositoryImpl(dataSource: mockDataSource);
  });

  group('TeamMemberRepositoryImpl', () {
    test('should delegate getTeamMembers to data source', () async {
      // Arrange
      const mockData = [
        TeamMemberModel(id: '1', name: 'John'),
        TeamMemberModel(id: '2', name: 'Jane'),
      ];
      mockDataSource.setMockData(mockData);

      // Act
      final result = await repository.getTeamMembers();

      // Assert
      expect(result, isA<List<TeamMember>>());
      expect(result.length, 2);
      expect(result[0].id, '1');
      expect(result[1].name, 'Jane');
    });

    test('should convert models to entities on get', () async {
      // Arrange
      const mockData = [
        TeamMemberModel(id: '1', name: 'John'),
      ];
      mockDataSource.setMockData(mockData);

      // Act
      final result = await repository.getTeamMembers();

      // Assert
      expect(result, isA<List<TeamMember>>());
      expect(result.first, isA<TeamMember>());
    });

    test('should delegate saveTeamMembers to data source', () async {
      // Arrange
      const members = [
        TeamMember(id: '1', name: 'John'),
        TeamMember(id: '2', name: 'Jane'),
      ];

      // Act
      await repository.saveTeamMembers(members);
      final result = await mockDataSource.getTeamMembers();

      // Assert
      expect(result.length, 2);
      expect(result[0].id, '1');
      expect(result[1].name, 'Jane');
    });

    test('should convert entities to models on save', () async {
      // Arrange
      const members = [
        TeamMember(id: '1', name: 'John'),
      ];

      // Act
      await repository.saveTeamMembers(members);
      final result = await mockDataSource.getTeamMembers();

      // Assert
      expect(result.first, isA<TeamMemberModel>());
    });

    test('should delegate clearTeamMembers to data source', () async {
      // Arrange
      const mockData = [
        TeamMemberModel(id: '1', name: 'John'),
      ];
      mockDataSource.setMockData(mockData);

      // Act
      await repository.clearTeamMembers();
      final result = await mockDataSource.getTeamMembers();

      // Assert
      expect(result, isEmpty);
    });
  });
}
