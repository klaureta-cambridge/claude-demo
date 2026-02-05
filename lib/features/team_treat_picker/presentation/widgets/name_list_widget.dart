import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import '../../domain/entities/team_member.dart';
import '../bloc/team_treat_picker_bloc.dart';
import '../bloc/team_treat_picker_event.dart';

/// Displays a list of team members with remove buttons.
///
/// Shows an empty state message when there are no members.
/// Each member can be removed by tapping the delete icon.
class NameListWidget extends StatelessWidget {
  /// Creates a [NameListWidget].
  const NameListWidget({
    super.key,
    required this.members,
  });

  /// The list of team members to display.
  final List<TeamMember> members;

  @override
  Widget build(BuildContext context) {
    if (members.isEmpty) {
      return const Center(
        child: Padding(
          padding: .all(32.0),
          child: Text(
            'Add team members to get started',
            style: TextStyle(
              fontSize: 16.0,
              color: Colors.grey,
            ),
          ),
        ),
      );
    }

    return ListView.builder(
      shrinkWrap: true,
      itemCount: members.length,
      itemBuilder: (context, index) {
        final member = members[index];
        return ListTile(
          key: ValueKey(member.id),
          leading: CircleAvatar(
            child: Text(
              member.name.substring(0, 1).toUpperCase(),
            ),
          ),
          title: Text(member.name),
          trailing: IconButton(
            icon: const Icon(Icons.delete),
            onPressed: () {
              context.read<TeamTreatPickerBloc>().add(
                    RemoveTeamMemberEvent(member.id),
                  );
            },
          ),
        );
      },
    );
  }
}
