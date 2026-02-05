import 'package:flutter/foundation.dart';

@immutable
class TeamMember {
  final String id;
  final String name;

  const TeamMember({
    required this.id,
    required this.name,
  });

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TeamMember && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
