# BMI Calculator — Figma to Flutter

A complete Flutter app rebuilt from a [Figma community design](https://www.figma.com/design/irZNG0swkYbsDBavSnPGPP/BMI-calculator--Community-?node-id=6-19).
Both screens, the palette, the type scale and the interactions are taken from the
file; the logic underneath is real.

**Live demo:** <https://mostafa-ghonime.github.io/flutter-bmi-calculator/>

| Input | Result |
| --- | --- |
| ![Input screen](docs/screenshots/input-screen.png) | ![Result screen](docs/screenshots/result-screen.png) |

The widget tree of the whole project is drawn in
[docs/widget-tree.png](docs/widget-tree.png).

## What it does

- **Gender** — two cards, tap to switch. The selected card carries the accent outline.
- **Height** — slider from 100 to 250 cm, with the value riding in a pill above the thumb.
- **Weight and age** — steppers that stop at the edges of their ranges instead of going past them.
- **Calculate** — pushes the result screen with a fade and lift.
- **Result** — the BMI value to one decimal, the band it falls in, and a line of plain advice. The band drives the colour.
- **Re-calculate** — returns to the input screen with every value kept.

## The logic

```
BMI = weight (kg) / height (m)²
```

The four bands are the WHO adult cut-offs, and each one carries its own colour:

| Band | BMI | Colour |
| --- | --- | --- |
| Underweight | below 18.5 | `#4FC3F7` |
| Normal | 18.5 – 24.9 | `#09FF7A` |
| Overweight | 25 – 29.9 | `#FFB020` |
| Obese | 30 and above | `#F10606` |

## Architecture

Small, and one direction only: the widgets never compute anything, the
controller owns the inputs, and the calculator is pure Dart.

```
lib/
├── main.dart                     runApp
├── app.dart                      MaterialApp + theme
├── core/
│   ├── constants/
│   │   ├── app_dimensions.dart   sizes measured from the Figma file
│   │   └── bmi_limits.dart       accepted input ranges and defaults
│   └── theme/
│       ├── app_colors.dart       every colour in the design
│       ├── app_text_styles.dart  one style per role
│       └── app_theme.dart        the single ThemeData
└── features/bmi/
    ├── domain/
    │   ├── bmi_calculator.dart   the formula
    │   ├── bmi_category.dart     WHO bands, colour and copy
    │   ├── bmi_result.dart       a value and its band
    │   └── gender.dart           the two options
    ├── state/
    │   └── bmi_controller.dart   ChangeNotifier: inputs, limits, result
    └── presentation/
        ├── bmi_input_page.dart   screen 1
        ├── bmi_result_page.dart  screen 2
        └── widgets/              the shared widgets the tree names
```

There is no third-party package: no state-management library, no font package,
no icon package. Poppins is bundled in `assets/fonts`, the state is one
`ChangeNotifier`, and `pubspec.yaml` holds nothing the app does not use.

## Running it

Requires Flutter 3.35 or newer (Dart 3.9).

```bash
flutter pub get
flutter run                # a connected device or emulator
flutter run -d chrome      # or straight in a browser
flutter test               # 16 tests
flutter build apk --release
```

To open it in Android Studio: **File → Open** and pick this folder, then run the
`main.dart` configuration on a device or emulator. Nothing else needs setting up.

## Tests

```bash
flutter test
```

- `test/domain` — the formula, the formatting and every band boundary (18.4 / 18.5 / 24.9 / 25 / 29.9 / 30).
- `test/state` — defaults, notifications, the no-op guard and range clamping.
- `test/widget` — the input screen renders, the steppers move the value, calculate
  opens the result with the right reading, re-calculate comes back.
- `test/golden` — both screens rendered at the design's 414 × 896 frame, so any
  layout drift shows up as a failed test.

## Two decisions worth knowing

1. **Re-calculate.** The result frame in the file has no action on it, so the flow
   dead-ends there. The red button at the foot of the result screen is the one
   element added to the design.
2. **Real values.** The file's own numbers are placeholders (a 30 cm height, a
   lorem description). The app uses accepted ranges instead and real advice per band.

## Credits

Design: [BMI calculator (Community)](https://www.figma.com/design/irZNG0swkYbsDBavSnPGPP/BMI-calculator--Community-?node-id=6-19) on Figma.
Code: [Mostafa Ghonime](https://github.com/mostafa-ghonime).

## License

MIT — see [LICENSE](LICENSE).
