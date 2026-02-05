import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/usecases/add_team_member.dart';
import '../../domain/usecases/remove_team_member.dart';
import '../../domain/usecases/validate_minimum_participants.dart';
import '../../domain/usecases/select_random_winner.dart';
import '../bloc/team_treat_picker_bloc.dart';
import '../bloc/team_treat_picker_state.dart';
import '../widgets/name_input_widget.dart';
import '../widgets/name_list_widget.dart';
import '../widgets/animated_picker_widget.dart';
import '../widgets/start_picker_button.dart';
import '../widgets/reset_button.dart';

/// Main page for the Team Treat Picker feature.
///
/// Displays input for adding team members, a list of current members,
/// an animated picker widget, and controls to start/reset the picker.
class TeamTreatPickerPage extends StatelessWidget {
  /// Creates a [TeamTreatPickerPage].
  const TeamTreatPickerPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => TeamTreatPickerBloc(
        addTeamMember: AddTeamMember(),
        removeTeamMember: RemoveTeamMember(),
        validateMinimumParticipants: ValidateMinimumParticipants(),
        selectRandomWinner: SelectRandomWinner(),
      ),
      child: const _TeamTreatPickerView(),
    );
  }
}

class _TeamTreatPickerView extends StatelessWidget {
  const _TeamTreatPickerView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Team Treat Picker'),
        centerTitle: true,
      ),
      body: BlocListener<TeamTreatPickerBloc, TeamTreatPickerState>(
        listener: (context, state) {
          if (state.errorMessage != null) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text(state.errorMessage!),
                backgroundColor: Theme.of(context).colorScheme.error,
              ),
            );
          }
        },
        child: BlocBuilder<TeamTreatPickerBloc, TeamTreatPickerState>(
          builder: (context, state) {
            return SingleChildScrollView(
              child: Column(
                crossAxisAlignment: .stretch,
                children: [
                  const NameInputWidget(),
                  const SizedBox(height: 16.0),
                  AnimatedPickerWidget(
                    status: state.status,
                    members: state.members,
                    result: state.result,
                  ),
                  const SizedBox(height: 16.0),
                  Padding(
                    padding: .symmetric(horizontal: 16.0),
                    child: Text(
                      'Team Members (${state.members.length})',
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                  ),
                  const SizedBox(height: 8.0),
                  ConstrainedBox(
                    constraints: const BoxConstraints(maxHeight: 300),
                    child: NameListWidget(members: state.members),
                  ),
                  const SizedBox(height: 24.0),
                  StartPickerButton(canStart: state.canStartPicker),
                  const ResetButton(),
                  const SizedBox(height: 16.0),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
