# Android Release Signing

## Overview

Release APK must be signed with a keystore. This doc guides you through creating a keystore and building a signed release APK.

**Secrets are never committed.** The signing config reads from `android/key.properties` (listed in `.gitignore`).

---

## Step 1: Create Keystore

Generate a keystore using `keytool` (bundled with JDK):

```bash
cd android

keytool -genkey -v \
  -keystore release-keystore.jks \
  -alias askmywhy \
  -keyalg RSA \
  -keysize 2048 \
  -validity 10000 \
  -storetype JKS
```

You will be prompted for:

| Prompt | Example |
|--------|---------|
| Keystore password | Choose a secure password |
| Key password | Can be same as keystore password |
| First/Last name | Your name or organization |
| Organizational unit | `Engineering` |
| Organization | `Genoract` |
| City/Locality | Your city |
| State/Province | Your state |
| Country code (2-letter) | `VN` |

This creates `android/release-keystore.jks`.

> **Keep this file safe.** Without it, you cannot publish updates to the Play Store.

---

## Step 2: Create `android/key.properties`

Create `android/key.properties` (this file is in `.gitignore` and will NOT be committed):

```properties
storeFile=release-keystore.jks
storePassword=your-keystore-password
keyAlias=askmywhy
keyPassword=your-key-password
```

**Never commit this file.** Add it to `.gitignore` if not already there (it is: see `.gitignore` line 24).

---

## Step 3: Build Signed Release APK

```bash
# Navigate to project root
cd askmywhy-demo

# Build signed release APK
flutter build apk --release
```

Output:

```
build/app/outputs/flutter-apk/app-release.apk
```

---

## Step 4: Verify Signing

```bash
# Check keystore contents
keytool -list -v -keystore android/release-keystore.jks -alias askmywhy

# Verify APK is signed
jarsigner -verify -verbose -certs build/app/outputs/flutter-apk/app-release.apk
```

---

## Without key.properties (Development)

If `android/key.properties` does not exist, the release build falls back to the **debug signing key**. This allows `flutter run --release` for testing but the APK **cannot be distributed** via Play Store (debug keys are not accepted).

---

## Security Notes

| Item | Rule |
|------|------|
| `release-keystore.jks` | Never commit. Back up securely. |
| `key.properties` | Never commit. Listed in `.gitignore`. |
| Passwords | Use strong, unique passwords. Store in password manager. |
| Lost keystore | Cannot sign updates. Google Play will reject. |

---

## File Locations

```
askmywhy-demo/
  android/
    app/
      build.gradle.kts      ← signing config (reads key.properties)
    release-keystore.jks    ← YOUR keystore (not committed)
    key.properties          ← YOUR passwords (not committed)
  .gitignore                ← key.properties already listed
```

---

## Troubleshooting

| Error | Cause | Fix |
|-------|-------|-----|
| `key.properties file not found` | File missing | Create `android/key.properties` |
| `Keystore was tampered with, or password was incorrect` | Wrong password | Check passwords in `key.properties` |
| `jarsigner: unable to sign jar` | Wrong keystore path | Use absolute path or relative to `android/` |
