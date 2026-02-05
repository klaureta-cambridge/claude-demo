import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/team_treat_picker_bloc.dart';
import '../bloc/team_treat_picker_event.dart';

/// Large button to start the random picker.
///
/// Enabled only when there are at least 2 team members.
/// Shows a tooltip when disabled explaining why.
class StartPickerButton extends StatelessWidget {
  /// Creates a [StartPickerButton].
  const StartPickerButton({
    super.key,
    required this.canStart,
  });

  /// Whether the picker can be started (at least 2 members).
  final bool canStart;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: .all(16.0),
      child: SizedBox(
        width: double.infinity,
        height: 56.0,
        child: Tooltip(
          message: canStart ? '' : 'Add at least 2 team members',
          child: FilledButton(
            onPressed: canStart
                ? () {
                    context.read<TeamTreatPickerBloc>().add(StartPickerEvent());
                  }
                : null,
            style: FilledButton.styleFrom(
              backgroundColor: theme.colorScheme.primary,
              foregroundColor: theme.colorScheme.onPrimary,
            ),
            child: const Text(
              'Start Picker',
              style: TextStyle(fontSize: 18.0),
            ),
          ),
        ),
      ),
    );
  }
}
