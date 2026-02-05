# Team Treat Picker

## Overview

A fun, interactive Flutter app that randomly selects a team member who will treat the team to food, drinks, or other rewards through a gamified random selection process.

## Feature Description

Team Treat Picker makes team treat decisions fair, fun, and entertaining. Users can input team member names, trigger an animated random selection process, and see who gets chosen to treat the team. The app provides a simple, engaging user experience with visual feedback and celebration effects.

## User Stories

### As a team member, I want to:
- Add team member names to the picker so that everyone can participate
- Remove names from the list if someone is added by mistake
- See all entered names displayed clearly
- Start an animated selection process to randomly pick someone
- See a celebration when the winner is selected
- Reset the picker to start a new selection
- Be prevented from starting the picker with fewer than 2 names

## Acceptance Criteria

### Name Input Management
- User can enter a name in an input field
- User can tap an "Add" button to add the name to the list
- Entered names are displayed in a visible list
- Each name has a remove button next to it
- Tapping remove deletes that name from the list
- The picker requires a minimum of 2 names to activate

### Random Selection Animation
- A "Start/Spin" button triggers the random selection
- The button is disabled when fewer than 2 names are present
- Animation displays names cycling through for 3-5 seconds
- Animation ends with one name selected
- Selected name is highlighted prominently
- A celebration effect displays (color change or confetti)
- Winner message shows: "[Name] will treat the team! 🎉"

### Reset Functionality
- A reset button clears all names and results
- Reset allows starting a new selection from scratch
- One-click reset operation

## UI/UX Requirements

### Layout
- Clean, minimal design aesthetic
- Input field with Add button at the top
- List of entered names in the middle section
- Large, animated spinner/wheel area for selection display
- Prominent Start Picker button
- Reset button at the bottom

### Visual Design
- Simple and intuitive interface
- Clear visual hierarchy
- Responsive layout for different screen sizes
- Smooth animations during selection process
- Celebratory visual feedback for winner

## Technical Considerations

### Feature Organization
Following Clean Architecture with Feature-First organization:
- Feature name: `team_treat_picker`
- Location: `lib/features/team_treat_picker/`

### State Management
- Use BLoC pattern for managing:
  - List of team member names
  - Selection state (idle, spinning, completed)
  - Winner selection
  - Input validation

### Domain Layer
- Entities: TeamMember, PickerResult
- Use Cases: AddTeamMember, RemoveTeamMember, SelectRandomWinner, ResetPicker
- Repository interfaces for any persistence needs

### Data Layer
- Local data source for storing names (if persistence needed)
- Models with JSON serialization
- Repository implementation

### Presentation Layer
- BLoC for state management
- Main page widget
- Component widgets: NameInput, NameList, AnimatedPicker, WinnerDisplay
- Animation controllers for spinning effect

## Dependencies

Potential packages to consider:
- `flutter_bloc` - Already in project for state management
- `confetti` - For celebration effects (optional)
- Animation using Flutter's built-in AnimationController

## Testing Requirements

Following TDD (Test-Driven Development):

### Unit Tests
- Use case tests for all business logic
- Entity validation tests
- BLoC state transition tests
- Repository implementation tests

### Widget Tests
- Input field and add button interaction
- Name list display and removal
- Picker button enable/disable logic
- Animation widget behavior
- Winner display

### Integration Tests (using Patrol)
- Use Patrol (^4.1.0) for advanced UI testing
- Full user flow from adding names to selection
- Reset functionality
- Edge cases (minimum names, empty list)
- End-to-end testing of animations and state transitions

## Out of Scope

- Persistent storage of names between sessions (can be added later)
- User accounts or authentication
- History of past selections
- Customization of animation duration
- Sound effects
- Sharing results

## Future Enhancements

- Save teams for reuse
- History log of past selections
- Customizable celebration animations
- Sound effects toggle
- Different picker themes/styles
- Export/share results
