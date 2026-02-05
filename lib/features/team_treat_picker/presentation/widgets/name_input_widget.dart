import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../bloc/team_treat_picker_bloc.dart';
import '../bloc/team_treat_picker_event.dart';

/// Input field for adding team member names.
///
/// Displays a text field with an add button. When the button is pressed,
/// dispatches an [AddTeamMemberEvent] and clears the input field.
class NameInputWidget extends StatefulWidget {
  /// Creates a [NameInputWidget].
  const NameInputWidget({super.key});

  @override
  State<NameInputWidget> createState() => _NameInputWidgetState();
}

class _NameInputWidgetState extends State<NameInputWidget> {
  final _controller = TextEditingController();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _addMember() {
    if (_controller.text.trim().isEmpty) return;

    context.read<TeamTreatPickerBloc>().add(
          AddTeamMemberEvent(_controller.text),
        );
    _controller.clear();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: .all(16.0),
      child: Row(
        children: [
          Expanded(
            child: TextField(
              controller: _controller,
              decoration: const InputDecoration(
                labelText: 'Team Member Name',
                hintText: 'Enter a name',
                border: OutlineInputBorder(),
              ),
              textInputAction: .done,
              onSubmitted: (_) => _addMember(),
            ),
          ),
          const SizedBox(width: 8.0),
          FilledButton(
            onPressed: _addMember,
            child: const Text('Add'),
          ),
        ],
      ),
    );
  }
}
