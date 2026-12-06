# VitaAtlas — Interactive Human Organ & Health Atlas (Android & Windows)

**VitaAtlas** is a cross-platform Flutter application for **Android** and **Windows** featuring a complete **35-organ interactive human anatomy atlas** with live **Male / Female** anatomical toggling.

## Features

- **35 Organs in Male Mode & 35 Organs in Female Mode** (31 shared organs + 4 Male-specific: Prostate, Testes, Epididymis & Vas Deferens, Seminal Vesicles + 4 Female-specific: Uterus, Ovaries, Fallopian Tubes, Mammary Glands — 39 unique organ profiles total).
- **Android ↔ Windows Device Sync (v1.3)**: Transfer all family profiles, health history, vitals logs, bookmarks, hydration & reminders seamlessly between Android and Windows via **Direct Same-Wi-Fi Sync (6-digit PIN + QR pairing)**, **Portable `.vitaatlas` Backup Files** (Google Drive / Quick Share / USB), or **Compressed `VITA1:...` Sync Codes** with Smart Two-Way Merge.
- **Multi-Profile Family Mode (v1.2)**: Create separate profiles for Self, Spouse, Parents, and Children—each with their own Male/Female anatomy mode, health profile, conditions, bookmarks, hydration tracker, reminders, and vitals log.
- **Personalized "My Health" Hub**: Enter height (`cm` or `ft/in`), weight (`kg` or `lbs`), auto-calculated BMI, blood group (with donor/recipient compatibility), allergies, medications, lifestyle, 18 selectable health conditions, and free-text medical history—dynamically generating Priority Organs, tailored condition-specific exercises with safety tips, daily hydration tracking, smart fruit/drug alerts, and preventive screenings.
- **Local Daily Reminders (Water, Medicine & Exercise) (v1.2)**: Native Android daily alarm notifications (`POST_NOTIFICATIONS` + reboot persistence) and cross-platform reminders manager with time picker, quick-fill medication suggestions, and test notification button.
- **One-Tap PDF Doctor-Visit Report Export (v1.2)**: Generates a clean multi-page A4 medical summary PDF (Blood Group, BMI, Allergies, Medications, Conditions, Priority Organs, Exercises, Screenings & Vitals Table) saved directly to Android Downloads + Share Sheet or instant Windows Downloads export.
- **Interactive Male / Female Body Map**: Anatomically proportioned Male & Female silhouettes with body-region filters (`Head & Neck`, `Chest`, `Abdomen`, `Pelvis`, `Whole Body`), pinch/scroll zoom, and glowing clickable organ markers.
- **Diseases & Clinical Red Flags**: 3 major conditions per organ (100+ total) with symptoms, urgent care warning signs, and evidence-based prevention.
- **Fruits & Nutrition**: Verified real internet photographs of organ-protective fruits, bioactive nutrients, serving tips, and dietary guidelines.
- **Doctor-Approved Medicines**: Clinically recognized Rx and OTC medication classes with common generic examples, clinical purpose, and doctor guidance + medical safety disclaimer.
- **Targeted Organ Exercises + Guided Timer**: 70+ organ-specific cardio, breathing, strength, mobility, balance, sensory, and pelvic-floor exercises with a built-in interactive countdown timer.
- **Real Internet Medical Illustrations & Fruit Photos**: Verified HTTPS Wikimedia Commons imagery (Blausen Medical Gallery, OpenStax Anatomy & Physiology, SEER Training) with fullscreen pinch-to-zoom viewer and graceful offline fallback.
- **Responsive Android & Windows UI**: Material 3 light & dark themes, bottom navigation on Android phones, and side-by-side NavigationRail + Master-Detail split view on Windows desktops.

## Building From Source

### Android APK
```bash
flutter pub get
flutter build apk --release
```
Output: `build/app/outputs/flutter-apk/app-release.apk`

### Windows Native Executable (on Windows 10/11 with Flutter & Visual Studio C++ Desktop workload)
```bat
build_windows.bat
```
Or run:
```bash
flutter pub get
flutter build windows --release
```
Output: `build\windows\x64\runner\Release\vita_atlas.exe`

> **Medical Disclaimer**: VitaAtlas is for educational and wellness awareness only and does not replace professional medical diagnosis, treatment, or emergency care. Always consult a licensed physician or pharmacist before starting or changing any medication.
