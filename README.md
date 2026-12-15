# Assignment 2: Styling, Input and Forms

**Student:** Khaled Yahya Bnhomaed

**Repository:** https://github.com/Itzcskh/assignment2

**Where to start:** open `lib/main.dart` first. It holds the light and dark themes, the custom font setup and the theme toggle. Then open `lib/registration_screen.dart` for the validated registration form. Screenshots are at the end of this file.

Builds on Assignment 1 (Profile Card + Catalog).

## Part 1: Theme the A1 app (3 marks)
1. **Light and dark themes:** `lib/main.dart` defines both themes in `MaterialApp` with `ColorScheme.fromSeed(seedColor: Colors.teal, brightness: ...)`. `themeMode` starts as `ThemeMode.system`.
2. **Manual toggle:** a `Switch` in the `AppBar` of every screen switches between light and dark.
3. **Custom font:** `GoogleSansCustom` is declared in `pubspec.yaml` and applied once through the theme's `textTheme`. No `Text` widget sets a font.
4. **Theme values only:** `ProfileScreen` and `CatalogScreen` take all colors from `Theme.of(context).colorScheme` and all text styles from `Theme.of(context).textTheme`. There are no hard-coded colors in the screen widgets. Fixed colors exist only in the theme definition.

## Part 2: Registration form (5 marks)
`lib/registration_screen.dart` contains a `Form` with a `GlobalKey<FormState>`.

| Field | Widget | Validation |
|---|---|---|
| Full name | `TextFormField` | required, min 3 characters |
| Email | `TextFormField` with email keyboard | required, regex pattern |
| Password | `TextFormField` with `obscureText` | required, min 8 characters, eye button shows or hides it |
| Age or phone | `TextFormField` | required, `FilteringTextInputFormatter.digitsOnly` |
| Major | `DropdownButtonFormField` | required |
| Experience level | `Slider` with `divisions: 4` and a `label` | value 1 to 5 |
| Terms | `Checkbox` inside a `FormField` | must be ticked |

Behavior:
- **Validate:** Submit calls `_formKey.currentState!.validate()` and shows an error message under each field.
- **Autovalidate:** after the first failed submit, the form switches to `AutovalidateMode.onUserInteraction`, so fields re-check as the user types.
- **Success:** Submit calls `save()`, shows a `SnackBar` with `ScaffoldMessenger`, and opens an `AlertDialog` with the entered values.
- **Reset:** Reset clears all fields and errors.
- **Gestures:** long-press the Full Name field to clear it (`GestureDetector`); swipe a submitted entry to the left to delete it (`Dismissible`).
- **Buttons:** `ElevatedButton`, `OutlinedButton` and `FilledButton` are styled through theme `styleFrom` values.

## Structure
- `pubspec.yaml` - dependencies and `GoogleSansCustom` font
- `lib/main.dart` - light and dark `ThemeData`, `ThemeMode.system`, bottom navigation
- `lib/profile_screen.dart` - themed Profile Card screen
- `lib/catalog_screen.dart` - themed Menu Catalog screen
- `lib/catalog_item.dart` - `CatalogItem` model and 10 sample items
- `lib/registration_screen.dart` - Registration form, validation and gestures
- `bin/dart_problems.dart` - Dart problems from Assignment 1
- `screenshots/` - app screenshots

## Run
```bash
flutter pub get
flutter run          # or: flutter run -d chrome
```

## Screenshots

### Light theme
![Light theme](screenshots/light_theme.png)

### Dark theme
![Dark theme](screenshots/dark_theme.png)

### Form validation errors
![Validation errors](screenshots/validation_errors.png)

### Successful submit (dialog and SnackBar)
![Success dialog](screenshots/success_dialog.png)
