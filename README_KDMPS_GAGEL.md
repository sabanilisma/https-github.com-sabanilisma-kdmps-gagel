# KDMPS Gagel – Build & Pasang APK

Project ini sudah dikonfigurasi agar nama aplikasi menjadi **KDMPS Gagel**.
Ikuti langkah berikut untuk menghasilkan APK siap pasang.

## 1) Siapkan platform Android
```bash
flutter pub get
flutter create .
```

## 2) (Opsional tapi disarankan) Ubah applicationId (package) ke `com.kdmps.gagel`
- Buka `android/app/build.gradle` lalu pastikan:
```
defaultConfig {
    applicationId "com.kdmps.gagel"
    minSdkVersion 21
    targetSdkVersion 34
    versionCode 2
    versionName "1.1.0"
}
```
- Buka `android/app/src/main/AndroidManifest.xml` dan pastikan `package="com.kdmps.gagel"`
- Di `android/app/src/main/res/values/strings.xml` ubah `<string name="app_name">KDMPS Gagel</string>`

## 3) Ganti nama aplikasi di AndroidManifest (jika belum terbaca dari strings):
Di tag `<application ... android:label="KDMPS Gagel" ...>`

## 4) (Pilihan) Ganti ikon aplikasi
Tambahkan di `pubspec.yaml`:
```
dev_dependencies:
  flutter_launcher_icons: ^0.13.1

flutter_icons:
  android: true
  ios: true
  image_path: assets/icon.png
```
Lalu:
```bash
flutter pub get
dart run flutter_launcher_icons
```

## 5) Buat keystore & signing release
```bash
keytool -genkey -v -keystore kdmps-release.keystore -alias kdmps -keyalg RSA -keysize 2048 -validity 10000
```
Letakkan file `kdmps-release.keystore` di folder `android/`.

Buat file `android/key.properties` dengan isi:
```
storePassword=GANTI_DENGAN_PASSWORD
keyPassword=GANTI_DENGAN_PASSWORD
keyAlias=kdmps
storeFile=kdmps-release.keystore
```

Di `android/app/build.gradle` pastikan ada konfigurasi:
```
def keystorePropertiesFile = rootProject.file("key.properties")
def keystoreProperties = new Properties()
keystoreProperties.load(new FileInputStream(keystorePropertiesFile))

android {
  ...
  signingConfigs {
    release {
      keyAlias keystoreProperties['keyAlias']
      keyPassword keystoreProperties['keyPassword']
      storeFile file(keystoreProperties['storeFile'])
      storePassword keystoreProperties['storePassword']
    }
  }
  buildTypes {
    release {
      signingConfig signingConfigs.release
      minifyEnabled true
      shrinkResources true
      proguardFiles getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro'
    }
  }
}
```

## 6) Build APK Release
```bash
flutter build apk --release
```
Hasil: `build/app/outputs/flutter-apk/app-release.apk`

## 7) Pasang di HP
Kirim `app-release.apk` ke HP dan install (aktifkan *Install from Unknown Sources* jika perlu).

---

### Catatan nama & kredensial aplikasi
- Nama app (launcher & title): **KDMPS Gagel**
- Package (disarankan): **com.kdmps.gagel**

### Login default
- admin / admin
- pengurus / 1234
