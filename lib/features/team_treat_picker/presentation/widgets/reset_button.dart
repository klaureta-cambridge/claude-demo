import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/team_treat_picker_bloc.dart';
import '../bloc/team_treat_picker_event.dart';

/// Secondary button to reset the picker and clear all data.
class ResetButton extends StatelessWidget {
  /// Creates a [ResetButton].
  const ResetButton({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .all(16.0),
      child: OutlinedButton(
        onPressed: () {
          context.read<TeamTreatPickerBloc>().add(ResetPickerEvent());
        },
        child: const Text('Reset'),
      ),
    );
  }
}
