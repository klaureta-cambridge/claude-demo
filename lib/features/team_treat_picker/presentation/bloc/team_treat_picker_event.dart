abstract class TeamTreatPickerEvent {}

class AddTeamMemberEvent extends TeamTreatPickerEvent {
  final String name;

  AddTeamMemberEvent(this.name);
}

class RemoveTeamMemberEvent extends TeamTreatPickerEvent {
  final String memberId;

  RemoveTeamMemberEvent(this.memberId);
}

class StartPickerEvent extends TeamTreatPickerEvent {}

class ResetPickerEvent extends TeamTreatPickerEvent {}
