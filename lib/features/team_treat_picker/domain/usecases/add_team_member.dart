import '../entities/team_member.dart';

class InvalidNameException implements Exception {
  final String message;
  InvalidNameException([this.message = 'Name cannot be empty']);

  @override
  String toString() => 'InvalidNameException: $message';
}

class AddTeamMember {
  TeamMember call(String name) {
    final trimmedName = name.trim();

    if (trimmedName.isEmpty) {
      throw InvalidNameException();
    }

    final id = DateTime.now().microsecondsSinceEpoch.toString();

    return TeamMember(id: id, name: trimmedName);
  }
}
