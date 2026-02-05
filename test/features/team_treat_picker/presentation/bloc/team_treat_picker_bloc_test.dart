import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:claude_demo/features/team_treat_picker/presentation/bloc/team_treat_picker_bloc.dart';
import 'package:claude_demo/features/team_treat_picker/presentation/bloc/team_treat_picker_event.dart';
import 'package:claude_demo/features/team_treat_picker/presentation/bloc/team_treat_picker_state.dart';
import 'package:claude_demo/features/team_treat_picker/domain/entities/team_member.dart';
import 'package:claude_demo/features/team_treat_picker/domain/usecases/add_team_member.dart';
import 'package:claude_demo/features/team_treat_picker/domain/usecases/remove_team_member.dart';
import 'package:claude_demo/features/team_treat_picker/domain/usecases/validate_minimum_participants.dart';
import 'package:claude_demo/features/team_treat_picker/domain/usecases/select_random_winner.dart';

void main() {
  late AddTeamMember addTeamMember;
  late RemoveTeamMember removeTeamMember;
  late ValidateMinimumParticipants validateMinimumParticipants;
  late SelectRandomWinner selectRandomWinner;

  setUp(() {
    addTeamMember = AddTeamMember();
    removeTeamMember = RemoveTeamMember();
    validateMinimumParticipants = ValidateMinimumParticipants();
    selectRandomWinner = SelectRandomWinner();
  });

  group('TeamTreatPickerBloc', () {
    test('initial state should be idle with empty list and canStartPicker false', () {
      // Arrange & Act
      final bloc = TeamTreatPickerBloc(
        addTeamMember: addTeamMember,
        removeTeamMember: removeTeamMember,
        validateMinimumParticipants: validateMinimumParticipants,
        selectRandomWinner: selectRandomWinner,
      );

      // Assert
      expect(bloc.state.status, PickerStatus.idle);
      expect(bloc.state.members, isEmpty);
      expect(bloc.state.canStartPicker, false);
      expect(bloc.state.result, isNull);
      expect(bloc.state.errorMessage, isNull);

      bloc.close();
    });

    blocTest<TeamTreatPickerBloc, TeamTreatPickerState>(
      'should add member and update canStartPicker when AddTeamMemberEvent dispatched',
      build: () => TeamTreatPickerBloc(
        addTeamMember: addTeamMember,
        removeTeamMember: removeTeamMember,
        validateMinimumParticipants: validateMinimumParticipants,
        selectRandomWinner: selectRandomWinner,
      ),
      act: (bloc) {
        bloc.add(AddTeamMemberEvent('John'));
        bloc.add(AddTeamMemberEvent('Jane'));
      },
      expect: () => [
        predicate<TeamTreatPickerState>((state) {
          return state.members.length == 1 &&
              state.members.first.name == 'John' &&
              state.canStartPicker == false;
        }),
        predicate<TeamTreatPickerState>((state) {
          return state.members.length == 2 &&
              state.members.last.name == 'Jane' &&
              state.canStartPicker == true;
        }),
      ],
    );

    blocTest<TeamTreatPickerBloc, TeamTreatPickerState>(
      'should remove member when RemoveTeamMemberEvent dispatched',
      build: () => TeamTreatPickerBloc(
        addTeamMember: addTeamMember,
        removeTeamMember: removeTeamMember,
        validateMinimumParticipants: validateMinimumParticipants,
        selectRandomWinner: selectRandomWinner,
      ),
      seed: () {
        const member1 = TeamMember(id: '1', name: 'John');
        const member2 = TeamMember(id: '2', name: 'Jane');
        return TeamTreatPickerState(
          members: const [member1, member2],
          status: PickerStatus.idle,
          canStartPicker: true,
        );
      },
      act: (bloc) => bloc.add(RemoveTeamMemberEvent('1')),
      expect: () => [
        predicate<TeamTreatPickerState>((state) {
          return state.members.length == 1 &&
              state.members.first.name == 'Jane' &&
              state.canStartPicker == false;
        }),
      ],
    );

    blocTest<TeamTreatPickerBloc, TeamTreatPickerState>(
      'should emit spinning then completed states when StartPickerEvent dispatched',
      build: () => TeamTreatPickerBloc(
        addTeamMember: addTeamMember,
        removeTeamMember: removeTeamMember,
        validateMinimumParticipants: validateMinimumParticipants,
        selectRandomWinner: selectRandomWinner,
      ),
      seed: () {
        const member1 = TeamMember(id: '1', name: 'John');
        const member2 = TeamMember(id: '2', name: 'Jane');
        return const TeamTreatPickerState(
          members: [member1, member2],
          status: PickerStatus.idle,
          canStartPicker: true,
        );
      },
      act: (bloc) => bloc.add(StartPickerEvent()),
      wait: const Duration(seconds: 4),
      expect: () => [
        predicate<TeamTreatPickerState>((state) => state.status == PickerStatus.spinning),
        predicate<TeamTreatPickerState>((state) {
          return state.status == PickerStatus.completed && state.result != null;
        }),
      ],
    );

    blocTest<TeamTreatPickerBloc, TeamTreatPickerState>(
      'should reset to initial state when ResetPickerEvent dispatched',
      build: () => TeamTreatPickerBloc(
        addTeamMember: addTeamMember,
        removeTeamMember: removeTeamMember,
        validateMinimumParticipants: validateMinimumParticipants,
        selectRandomWinner: selectRandomWinner,
      ),
      seed: () {
        const member1 = TeamMember(id: '1', name: 'John');
        return const TeamTreatPickerState(
          members: [member1],
          status: PickerStatus.completed,
          canStartPicker: false,
        );
      },
      act: (bloc) => bloc.add(ResetPickerEvent()),
      expect: () => [
        predicate<TeamTreatPickerState>((state) {
          return state.members.isEmpty &&
              state.status == PickerStatus.idle &&
              state.canStartPicker == false &&
              state.result == null;
        }),
      ],
    );

    blocTest<TeamTreatPickerBloc, TeamTreatPickerState>(
      'should set errorMessage when invalid name added',
      build: () => TeamTreatPickerBloc(
        addTeamMember: addTeamMember,
        removeTeamMember: removeTeamMember,
        validateMinimumParticipants: validateMinimumParticipants,
        selectRandomWinner: selectRandomWinner,
      ),
      act: (bloc) => bloc.add(AddTeamMemberEvent('')),
      expect: () => [
        predicate<TeamTreatPickerState>((state) {
          return state.errorMessage != null && state.members.isEmpty;
        }),
      ],
    );
  });
}
