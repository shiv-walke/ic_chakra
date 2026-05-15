# Mulish Font Setup

This project uses **Mulish** as the primary font family for a modern, clean look.

## Font Files Required

Download the following Mulish font files from [Google Fonts](https://fonts.google.com/specimen/Mulish) and place them in the `assets/fonts/` directory:

1. `Mulish-Light.ttf` (weight: 300)
2. `Mulish-Regular.ttf` (weight: 400)
3. `Mulish-Medium.ttf` (weight: 500)
4. `Mulish-SemiBold.ttf` (weight: 600)
5. `Mulish-Bold.ttf` (weight: 700)
6. `Mulish-ExtraBold.ttf` (weight: 800)

## Directory Structure

```
chakra/
├── assets/
│   └── fonts/
│       ├── Mulish-Light.ttf
│       ├── Mulish-Regular.ttf
│       ├── Mulish-Medium.ttf
│       ├── Mulish-SemiBold.ttf
│       ├── Mulish-Bold.ttf
│       └── Mulish-ExtraBold.ttf
└── pubspec.yaml
```

## Configuration

The font is already configured in `pubspec.yaml` and `main.dart`:

- **pubspec.yaml**: Font family registration with all weights
- **main.dart**: `fontFamily: 'Mulish'` set as the global theme font

## Automatic Font Application

Once the font files are added and you run `flutter pub get`, the Mulish font will automatically apply to:
- All text widgets
- All buttons
- Dialog text
- AppBar titles
- And all Material components using the theme

No additional configuration needed in individual widgets!

## Font Weights Available

- **Light**: 300
- **Regular**: 400 (default)
- **Medium**: 500
- **SemiBold**: 600
- **Bold**: 700
- **ExtraBold**: 800

## Usage Example

```dart
Text(
  'Hello World',
  style: TextStyle(
    fontWeight: FontWeight.w600, // SemiBold
    fontSize: 16,
  ),
)
// Font family 'Mulish' is automatically applied from the theme
```

## Download Link

Get Mulish fonts from Google Fonts:
👉 https://fonts.google.com/specimen/Mulish

Select all weights and download as a single ZIP file.
