# Firebase Setup Guide (Android)
1. Go to Firebase Console -> Add Project.
2. Add Android app: provide package name (e.g. com.example.firebase_auth).
3. Download google-services.json and place it in android/app/.
4. Add Firebase SDK lines to android/build.gradle and android/app/build.gradle as per Firebase docs.
5. Enable Email/Password authentication in Firebase Authentication -> Sign-in method.
6. Run 'flutter pub get' and then build.

Notes:
- For iOS, download GoogleService-Info.plist and add to Runner.
- Use 'flutterfire configure' CLI for easier setup.
