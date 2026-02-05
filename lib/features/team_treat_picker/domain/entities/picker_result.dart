import 'package:flutter/foundation.dart';
import 'team_member.dart';

@immutable
class PickerResult {
  final TeamMember winner;
  final List<TeamMember> participants;
  final DateTime timestamp;

  const PickerResult({
    required this.winner,
    required this.participants,
    required this.timestamp,
  });
}
