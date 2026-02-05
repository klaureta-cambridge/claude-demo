import 'package:flutter/material.dart';
import '../../domain/entities/team_member.dart';
import '../../domain/entities/picker_result.dart';
import '../bloc/team_treat_picker_state.dart';

/// Animated widget that displays the picker status and winner.
///
/// Shows different UI based on picker status:
/// - idle: Hidden placeholder
/// - spinning: Animated cycling through names
/// - completed: Winner with celebration
class AnimatedPickerWidget extends StatefulWidget {
  /// Creates an [AnimatedPickerWidget].
  const AnimatedPickerWidget({
    super.key,
    required this.status,
    required this.members,
    this.result,
  });

  /// Current picker status.
  final PickerStatus status;

  /// List of team members.
  final List<TeamMember> members;

  /// The picker result when completed.
  final PickerResult? result;

  @override
  State<AnimatedPickerWidget> createState() => _AnimatedPickerWidgetState();
}

class _AnimatedPickerWidgetState extends State<AnimatedPickerWidget>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  int _currentIndex = 0;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 200),
    )..addStatusListener((status) {
        if (status == AnimationStatus.completed && mounted) {
          _controller.reset();
          if (widget.status == PickerStatus.spinning && mounted) {
            setState(() {
              _currentIndex = (_currentIndex + 1) % widget.members.length;
            });
            _controller.forward();
          }
        }
      });
  }

  @override
  void didUpdateWidget(AnimatedPickerWidget oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (oldWidget.status != widget.status) {
      if (widget.status == PickerStatus.spinning) {
        _currentIndex = 0;
        _controller.forward();
      } else {
        _controller.stop();
        _controller.reset();
      }
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Container(
      height: 200,
      margin: .all(16.0),
      padding: .all(24.0),
      decoration: BoxDecoration(
        color: theme.colorScheme.primaryContainer,
        borderRadius: .circular(16.0),
      ),
      child: Center(
        child: _buildContent(theme),
      ),
    );
  }

  Widget _buildContent(ThemeData theme) {
    switch (widget.status) {
      case PickerStatus.idle:
        return Text(
          'Ready to pick!',
          style: theme.textTheme.headlineSmall?.copyWith(
            color: theme.colorScheme.onPrimaryContainer,
          ),
        );

      case PickerStatus.spinning:
        if (widget.members.isEmpty) return const SizedBox.shrink();
        return AnimatedBuilder(
          animation: _controller,
          builder: (context, child) {
            return FadeTransition(
              opacity: _controller,
              child: Text(
                widget.members[_currentIndex].name,
                style: theme.textTheme.headlineMedium?.copyWith(
                  color: theme.colorScheme.onPrimaryContainer,
                  fontWeight: .bold,
                ),
                textAlign: .center,
              ),
            );
          },
        );

      case PickerStatus.completed:
        if (widget.result == null) return const SizedBox.shrink();
        return Column(
          mainAxisAlignment: .center,
          children: [
            Text(
              '🎉',
              style: theme.textTheme.displayLarge,
            ),
            const SizedBox(height: 16.0),
            Text(
              widget.result!.winner.name,
              style: theme.textTheme.headlineLarge?.copyWith(
                color: theme.colorScheme.onPrimaryContainer,
                fontWeight: .bold,
              ),
              textAlign: .center,
            ),
            const SizedBox(height: 8.0),
            Text(
              'will treat the team!',
              style: theme.textTheme.titleMedium?.copyWith(
                color: theme.colorScheme.onPrimaryContainer,
              ),
            ),
          ],
        );
    }
  }
}
