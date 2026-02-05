import 'dart:async';
import 'package:bloc/bloc.dart';
import '../../domain/entities/team_member.dart';
import '../../domain/usecases/add_team_member.dart';
import '../../domain/usecases/remove_team_member.dart';
import '../../domain/usecases/validate_minimum_participants.dart';
import '../../domain/usecases/select_random_winner.dart';
import 'team_treat_picker_event.dart';
import 'team_treat_picker_state.dart';

class TeamTreatPickerBloc extends Bloc<TeamTreatPickerEvent, TeamTreatPickerState> {
  final AddTeamMember addTeamMember;
  final RemoveTeamMember removeTeamMember;
  final ValidateMinimumParticipants validateMinimumParticipants;
  final SelectRandomWinner selectRandomWinner;

  TeamTreatPickerBloc({
    required this.addTeamMember,
    required this.removeTeamMember,
    required this.validateMinimumParticipants,
    required this.selectRandomWinner,
  }) : super(TeamTreatPickerState.initial()) {
    on<AddTeamMemberEvent>(_onAddTeamMember);
    on<RemoveTeamMemberEvent>(_onRemoveTeamMember);
    on<StartPickerEvent>(_onStartPicker);
    on<ResetPickerEvent>(_onResetPicker);
  }

  Future<void> _onAddTeamMember(
    AddTeamMemberEvent event,
    Emitter<TeamTreatPickerState> emit,
  ) async {
    try {
      final member = addTeamMember(event.name);
      final updatedMembers = List<TeamMember>.from(state.members)..add(member);
      final canStart = validateMinimumParticipants(updatedMembers);

      emit(state.copyWith(
        members: updatedMembers,
        canStartPicker: canStart,
        clearError: true,
      ));
    } on InvalidNameException catch (e) {
      emit(state.copyWith(
        errorMessage: e.message,
      ));
    }
  }

  Future<void> _onRemoveTeamMember(
    RemoveTeamMemberEvent event,
    Emitter<TeamTreatPickerState> emit,
  ) async {
    final updatedMembers = removeTeamMember(
      memberId: event.memberId,
      members: state.members,
    );
    final canStart = validateMinimumParticipants(updatedMembers);

    emit(state.copyWith(
      members: updatedMembers,
      canStartPicker: canStart,
      clearError: true,
    ));
  }

  Future<void> _onStartPicker(
    StartPickerEvent event,
    Emitter<TeamTreatPickerState> emit,
  ) async {
    if (!state.canStartPicker) return;

    // Emit spinning state
    emit(state.copyWith(
      status: PickerStatus.spinning,
      clearResult: true,
      clearError: true,
    ));

    // Simulate animation duration (3-5 seconds)
    await Future.delayed(const Duration(seconds: 3));

    // Select winner
    try {
      final result = selectRandomWinner(state.members);

      emit(state.copyWith(
        status: PickerStatus.completed,
        result: result,
      ));
    } on InsufficientParticipantsException catch (e) {
      emit(state.copyWith(
        status: PickerStatus.idle,
        errorMessage: e.message,
      ));
    }
  }

  Future<void> _onResetPicker(
    ResetPickerEvent event,
    Emitter<TeamTreatPickerState> emit,
  ) async {
    emit(TeamTreatPickerState.initial());
  }
}
