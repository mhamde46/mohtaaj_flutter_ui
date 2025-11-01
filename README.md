// ------------------- Security & Production Notes (copy into README) -------------------
/*
Security checklist & hardening notes (apply before production):
1. **Auth & Tokens**
- Do NOT store sensitive tokens in plain SharedPreferences. Use flutter_secure_storage for access/refresh tokens.
- Set short access token lifetime, rotate refresh tokens, implement server-side revocation.
2. **Transport**
- Always use HTTPS with certificate pinning (e.g., via dio's certificate verification or native).
- Reject self-signed certs in production builds.
3. **Input validation**
- Validate and sanitize all user input client-side and server-side.
- Limit upload file types and sizes; scan on server for malicious content.
4. **Dependencies**
- Pin dependency versions and regularly run `flutter pub outdated`.
- Avoid packages with known vulnerabilities; monitor dependency advisories.
5. **Secrets**
- Do NOT hardcode API keys in the app. Use backend to sign requests or use remote config + secure storage.
6. **Logging**
- Disable verbose logging in production. Avoid logging PII.
7. **Third-party assets**
- Validate images and sanitize filenames. Use presigned URLs for direct uploads.
8. **Deep links / Routing**
- Validate incoming deep-link params; avoid executing arbitrary routes without auth checks.
9. **Proguard / Obfuscation**
- Enable Dart obfuscation and symbol stripping if needed: `flutter build apk --obfuscate --split-debug-info=...`
10. **Pen-testing**
- Run OWASP mobile top 10 checks and dynamic analysis before public release.
*/


// ------------------- How to copy files into your project -------------------
/*
- Create the directory structure under lib/ as in filenames above (core/, l10n/, features/...)
- Paste each code block into its respective file (e.g., lib/features/auth/login_screen.dart)
- Update pubspec.yaml with dependencies listed in the original starter (hooks_riverpod, go_router, dio, flutter_secure_storage, etc.)
- Run `flutter pub get` then `flutter run`.
*/


// ------------------- If you want, next I can: -------------------
// - Produce separate smaller files for utilities: storage, api client (dio) with secure interceptors.
// - Add unit tests for providers and widget tests for the main screens.
// - Create an assets folder + SVG icons and a small logo.


// =============================
// End of file. Paste each section into your project and run. If you want, I will now split the content into separate downloadable files or a zip.
// =============================