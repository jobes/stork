# Android release and signing

The application ID is `com.inskycore.stork`. The version in `pubspec.yaml`
supplies Android's version name and version code (`0.1.0+1` means `0.1.0`,
code `1`). Increase the version code for every published update.

## Signing credentials

Release builds use `android/key.properties`; paths in `storeFile` are resolved
relative to `android/`. Debug builds keep Android's normal debug signing.
Release builds without valid signing credentials fail instead of using a debug
key. `android/key.properties.example` documents the four required properties.

The initial local signing setup uses:

- `android/keystore/stork-release.jks`: private RSA 3072-bit signing key, alias
  `stork`, certificate valid for 10,000 days from creation.
- `android/key.properties`: keystore path, alias, and randomly generated passwords.
- `android/stork-signing-certificate.pem`: public signing certificate, intended
  for version control and distribution with release assets. The original local
  export is also kept in `android/keystore/stork-release-certificate.pem`.

The public certificate contains no private key or passwords.

The private directory and credential files have owner-only filesystem
permissions and are ignored by Git. Never attach the keystore or
`key.properties` to a GitHub Release. Back up both in an encrypted location
outside this checkout before distributing the APK. Keep a second recoverable
copy. Losing the signing key prevents normal updates to existing GitHub APK
installations; creating a replacement key does not restore that identity.

For a fresh setup, copy the example and point it at the existing, backed-up
keystore. From the repository root, restrict permissions before adding passwords:

```bash
(umask 077; cp android/key.properties.example android/key.properties)
chmod 600 android/key.properties
mkdir -p android/keystore
chmod 700 android/keystore
```

Restore the backed-up keystore into `android/keystore/stork-release.jks`, then run
`chmod 600 android/keystore/stork-release.jks` so only its owner can read or write
it. Keep the directory at mode `700` and both private files at mode `600`.
Only then add the passwords and keystore path to `android/key.properties`.
Only generate a new key for a new application signing identity.

## Build and verify

Configure the local `.env`, install dependencies, and generate code as described
in the main README. Its client configuration is included in the APK.

```bash
flutter build apk --release
```

The universal APK is `build/app/outputs/flutter-apk/app-release.apk`.
Verify it with `apksigner` from the installed Android SDK build-tools:

```bash
apksigner verify --verbose --print-certs build/app/outputs/flutter-apk/app-release.apk
```

Compare the reported signer SHA-256 certificate fingerprint with the public
certificate:

```bash
keytool -printcert -file android/stork-signing-certificate.pem
```

For GitHub, give the APK a versioned name (for example,
`stork-0.1.0-android-universal.apk`) and include a SHA-256 checksum. Install it
on a physical Android device and exercise first launch, location permissions,
offline maps, and telemetry before publication. An existing debug installation
has a different signer and cannot be updated in place with this release APK.
Export any needed flight data before uninstalling a debug installation.

## Location permissions review

On a clean Android installation, tap the GPS button on the map. The location
disclosure appears before Android asks for location access. Check that Cancel
returns to the map and that the GPS works when Android grants location while
using the app. In Flight Records, tap the Background location icon in the top
bar to see the disclosure and go to Android's app settings. Open Permissions,
then Location, to review the available location options on Android 10 and later.

Before declaring background location in Google Play, compare recovery after
interrupting GPS during a test flight recording with the screen locked. Run
the same check with while-in-use access and with background access. If the
results show a need for background access, the reviewer video should show the
disclosure, the Android permission choice, and recovery in Flight Records.

## Google Play compatibility

To allow updates between GitHub APKs and Google Play installations using this
application ID, configure Play App Signing with this existing app signing key
before the first Play release. Do not have Google generate a different signing
key for that application. Follow Play Console's encrypted key export/import
procedure and use a separate upload key for subsequent AAB uploads.

An upload key alone does not determine the certificate of APKs delivered by
Google Play. See [Android app signing](https://developer.android.com/studio/publish/app-signing).
