# TaskFlow — Flutter Task Manager

A clean Task Manager app built with Flutter and **Provider** state management.

## Requirements covered

- Task list with title, description, and completion status
- Add Task bottom sheet
- Immediate UI updates after adding
- Mark tasks Completed / Incomplete
- Delete task using menu or swipe
- Total, Pending, and Completed statistics
- Filter: All / Pending / Completed
- Empty-state UI
- `ChangeNotifier` provider
- `ChangeNotifierProvider`
- `context.watch()` / `Consumer`-style reactive rebuilding
- `context.read()` for actions
- **No `setState()` is used for task data**
- Separate Model / Provider / Screens / Widgets files

## Project structure

```text
lib/
├── main.dart
├── models/
│   └── task.dart
├── providers/
│   └── task_provider.dart
├── screens/
│   └── home_screen.dart
└── widgets/
    ├── add_task_sheet.dart
    └── task_card.dart
```

## Run

```bash
flutter pub get
flutter run
```

If you want Android/iOS/web platform folders, create them with:

```bash
flutter create .
```

Then run:

```bash
flutter pub get
flutter run
```

## Provider flow

`TaskProvider extends ChangeNotifier` owns the task list and all task-related mutations.

- `addTask()` → inserts a new task and calls `notifyListeners()`
- `toggleTask()` → changes completion status and calls `notifyListeners()`
- `deleteTask()` → removes a task and calls `notifyListeners()`
- `setFilter()` → changes the visible task filter and calls `notifyListeners()`
- statistics are derived from the provider's task list

The UI reads provider state with `context.watch<TaskProvider>()` and performs mutations with `context.read<TaskProvider>()`.
