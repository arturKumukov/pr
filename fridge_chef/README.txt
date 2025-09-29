FridgeChef (Flutter)

This is a starter scaffold for the FridgeChef app.

Quick start:
1) Install Flutter SDK and add it to PATH (Windows example)
   - Download and unzip Flutter stable
   - Enable Developer Mode: start ms-settings:developers
   - New PowerShell:
     $env:Path="C:\Users\user\Downloads\flutter_windows_3.35.4-stable\flutter\bin;" + $env:Path
     flutter doctor
2) cd fridge_chef
3) flutter pub get
4) Generate Hive adapters:
   dart run build_runner build --delete-conflicting-outputs
5) (optional) flutter config --enable-windows-desktop
6) flutter run

Structure:
- lib/main.dart - entry point and basic routes
- lib/app/** - app wrapper, routes, theme
- lib/features/** - feature modules and screens
- assets/** - images, icons, animations, fonts

Next steps:
- Configure Firebase if needed
- Implement services (API, Auth, Camera, Speech, Notifications)
- Replace placeholder screens with full UI
