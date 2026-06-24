# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

A Flutter UI application displaying FINDEP loan offers ("Ofertas Anticipadas"). The app shows customer loan information including amounts, terms, and interest rates in a card-based interface.

## Development Commands

### Run the app
```bash
flutter run
```

### Run on specific device
```bash
flutter devices                    # List available devices
flutter run -d <device-id>         # Run on specific device
flutter run -d chrome              # Run on Chrome
```

### Build
```bash
flutter build apk                  # Android APK
flutter build appbundle            # Android App Bundle
flutter build ios                  # iOS (macOS only)
flutter build web                  # Web build
```

### Linting & Analysis
```bash
flutter analyze                    # Run static analysis
dart format lib/ --set-exit-if-changed  # Check formatting
dart format lib/ -w                # Auto-format code
```

### Testing
```bash
flutter test                       # Run all tests
flutter test test/<file>_test.dart # Run specific test file
```

### Dependencies
```bash
flutter pub get                    # Install dependencies
flutter pub upgrade                # Upgrade dependencies
flutter pub outdated               # Check for outdated packages
```

### Clean build artifacts
```bash
flutter clean                      # Remove build/ directory
flutter pub get                    # Reinstall after clean
```

## Architecture & Patterns

### Widget Organization
- **Public widgets**: Top-level screens and reusable components (e.g., `InformationView`)
- **Private widgets**: Internal composition components prefixed with `_` (e.g., `_SliderChips`, `_InformationCard`, `_DescriptionCard`)
- Private widgets are colocated in the same file as their parent for better locality

### Styling Approach
- **Typography**: Using `google_fonts` package with Inter font family
- **Colors**: Currently hard-coded hex values throughout components
  - Primary blue: `0xff1565c0`
  - Backgrounds: `0xffe3f2fd`, `0xfff7f9ff`
  - Text colors: `0xff1a2033`, `0xff6b7a99`
- **Best practice**: Consider extracting repeated color values into a theme or constants file if adding more screens

### UI Patterns
- **Chip sizing**: Uses `materialTapTargetSize: MaterialTapTargetSize.shrinkWrap` and `visualDensity` to create compact tag-style chips
- **Cards**: Use `clipBehavior: Clip.hardEdge` with rounded corners for modern card design
- **Layout**: Column-based layouts with `Expanded` for responsive sizing

## Domain Context

This app displays Mexican financial data (FINDEP microfinance):
- **Ofertas Anticipadas**: Early/advance loan offers
- **Monto a Disponer**: Amount available to disburse
- **Monto Estimado**: Estimated payment amount
- **Plazo Sugerido**: Suggested term (in "quincenas" = bi-weekly periods)
- **Tasa Oferta**: Offer interest rate

Customer data shown includes customer number format `#XXXXXXXX` and branch info `Suc.X`.
