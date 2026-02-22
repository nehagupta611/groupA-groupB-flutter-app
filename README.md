# GroupA & GroupB Flutter App

## Description
A Flutter app where GroupA members can create a profile and add multiple GroupB members. Uses Firebase Firestore as the backend.  

This app works on **Android and iOS**.

---

## Setup Instructions (Beginner-Friendly)

### 1. Install Flutter

#### Windows:
1. Download Flutter SDK: [Flutter Windows Install](https://docs.flutter.dev/get-started/install/windows)  
2. Extract the zip to `C:\flutter`.  
3. Add Flutter to PATH:
   - Search **Environment Variables** → Edit system environment variables → Environment Variables  
   - Under **System Variables**, select `Path` → Edit → Add `C:\flutter\bin`  
4. Check installation:
```bash
flutter doctor

macOS:

Download Flutter SDK: Flutter macOS Installation

Extract to /Users/<your-username>/flutter

Add Flutter to PATH (edit .zshrc or .bash_profile):

export PATH="$PATH:/Users/<your-username>/flutter/bin"

Open Terminal and run:

flutter doctor

flutter doctor will tell you if you need Android Studio, Xcode, or VS Code.

2. Install Android Studio (for Android)

Download: Android Studio

During setup, select Android SDK, Android SDK Platform, and Android Virtual Device (AVD)

Open Android Studio → Configure → SDK Manager → Install latest SDK Platform

Create an emulator: Tools → AVD Manager → Create Virtual Device → Pixel 5 → Finish

3. Install Xcode (for iOS, macOS only)

Install from App Store

Open Xcode → Preferences → Locations → Command Line Tools → select Xcode

Run in Terminal:

sudo xcode-select --switch /Applications/Xcode.app/Contents/Developer
sudo xcodebuild -license

4. Install VS Code

Download: VS Code

Install Flutter and Dart extensions from Extensions Marketplace

5. Clone the Project
git clone https://github.com/nehagupta611/groupA-groupB-flutter-app.git
cd groupA-groupB-flutter-app

6. Install Project Dependencies
flutter pub get

7. Firebase Setup

android/app/google-services.json is included for Android

ios/Runner/GoogleService-Info.plist is included for iOS

To use your own Firebase project, replace these files with your own

8. Run the App

Android:

flutter run

iOS (macOS only):

flutter run

Make sure your emulator/device is running before executing the command.

9. Useful Flutter Commands

Check connected devices:

flutter devices

Clean project:

flutter clean

Build APK (Android):

flutter build apk

Build iOS app (macOS only):

flutter build ios

10. Notes for Beginners

Always run flutter pub get after cloning or adding dependencies

Use VS Code or Android Studio to open the project

Firebase Firestore requires an internet connection

Read console errors carefully—they usually tell you how to fix issues