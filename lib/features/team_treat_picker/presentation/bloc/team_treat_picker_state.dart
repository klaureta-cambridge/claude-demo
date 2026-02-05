import '../../domain/entities/team_member.dart';
import '../../domain/entities/picker_result.dart';

enum PickerStatus { idle, spinning, completed }

class TeamTreatPickerState {
  final List<TeamMember> members;
  final PickerStatus status;
  final PickerResult? result;
  final String? errorMessage;
  final bool canStartPicker;

  const TeamTreatPickerState({
    required this.members,
    required this.status,
    this.result,
    this.errorMessage,
    required this.canStartPicker,
  });

  factory TeamTreatPickerState.initial() {
    return const TeamTreatPickerState(
      members: [],
      status: PickerStatus.idle,
      result: null,
      errorMessage: null,
      canStartPicker: false,
    );
  }

  TeamTreatPickerState copyWith({
    List<TeamMember>? members,
    PickerStatus? status,
    PickerResult? result,
    String? errorMessage,
    bool? canStartPicker,
    bool clearResult = false,
    bool clearError = false,
  }) {
    return TeamTreatPickerState(
      members: members ?? this.members,
      status: status ?? this.status,
      result: clearResult ? null : (result ?? this.result),
      errorMessage: clearError ? null : (errorMessage ?? this.errorMessage),
      canStartPicker: canStartPicker ?? this.canStartPicker,
    );
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is TeamTreatPickerState &&
        other.members == members &&
        other.status == status &&
        other.result == result &&
        other.errorMessage == errorMessage &&
        other.canStartPicker == canStartPicker;
  }

  @override
  int get hashCode => Object.hash(
        members,
        status,
        result,
        errorMessage,
        canStartPicker,
      );
}
