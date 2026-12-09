# Telebirr Flutter Mobile App

An authentic, feature-rich clone of the **Telebirr** mobile money application developed with Flutter, ready to be built into an Android APK.

---

## 📱 Features Included

1. **Authentication & Security**:
   - Ethiopian phone number login (`+251 9...`).
   - Secure 6-digit PIN pad overlay (Default demo PIN: `123456`).
   - Biometric authentication button (Fingerprint / Face ID).

2. **Telebirr Home & Wallet**:
   - Signature royal blue and lime green branding.
   - Live Ethiopian Birr (ETB) balance with hide/show toggle.
   - Account number and KYC Level 2 badge.
   - Promo cashback banner.
   - Quick actions grid: Send Money, Buy Airtime, Receive QR, Pay Bill, Cash Out, Deposit.

3. **Send Money (P2P Transfer)**:
   - Contact selector and Ethiopian phone validation.
   - Instant amount selector chips (50, 100, 200, 500, 1000 ETB).
   - Remark / Transfer purpose field.
   - 6-digit transaction PIN confirmation sheet.
   - Real-time wallet balance deduction and success confirmation.

4. **Buy Airtime & Packages**:
   - Direct airtime top-up for self or another number.
   - Ethio Telecom packages (Daily, Weekly, Monthly data packages).

5. **Receive Money (My QR)**:
   - Dynamic QR code generation containing wallet ID and phone number.
   - Save QR and Share buttons.

6. **Transaction History & Digital Receipts**:
   - Category filtering (All, Sent, Received, Airtime, Bills).
   - Interactive transaction modal with full receipt breakdown (Reference ID, timestamp, fee).

7. **My Account / Profile**:
   - Profile information & KYC status.
   - Daily limit progress indicator (75,000 ETB limit).
   - Language selector and customer service link (994).

---

## 📦 How to Build the APK

### Method 1: Automated Cloud Build (Zero Setup Required)
This project includes a GitHub Actions workflow located at [`.github/workflows/build_apk.yml`](.github/workflows/build_apk.yml).
1. Create a repository on [GitHub](https://github.com) and push this folder:
   ```bash
   git init
   git add .
   git commit -m "Initial commit of telebirr app"
   git remote add origin https://github.com/YOUR_USERNAME/telebirr_app.git
   git push -u origin main
   ```
2. Navigate to the **Actions** tab on your GitHub repository.
3. The APK will compile automatically. Once finished, download the ready-to-install `.apk` file directly under the **Artifacts** section!

---

### Method 2: Local Build on Windows

1. **Install Flutter**:
   Download the Flutter SDK from [flutter.dev](https://docs.flutter.dev/get-started/install/windows) or run:
   ```powershell
   choco install flutter
   ```
2. **Install Android Command-line Tools / Android Studio**:
   Ensure Android Studio or the Android SDK with `cmdline-tools` is installed and run:
   ```bash
   flutter doctor --android-licenses
   ```
3. **Build the APK**:
   Inside this directory (`C:\Users\melek\Documents\Expierment\telebirr_app`):
   ```bash
   flutter pub get
   flutter build apk --release
   ```
4. The generated APK will be located at:
   `build/app/outputs/flutter-apk/app-release.apk`
