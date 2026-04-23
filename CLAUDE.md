# Digital Healthcare Platform

## Project Overview

Flutter mobile application for a digital healthcare platform supporting three user roles: **Patient**, **Doctor**, and **Diaspora**.

- **Framework**: Flutter + GetX (state management & routing)
- **Local storage**: Hive
- **HTTP client**: Dio
- **Architecture**: MVVM with named routes

---

## Authentication Flow

### Sign Up via Phone Number

1. User selects role (Patient / Doctor / Diaspora) on choose role screen
2. User enters phone number + accepts Terms → taps "Get OTP"
3. **Firebase** sends OTP via SMS to the phone number
4. User enters 6-digit OTP → **Firebase** verifies it on the client
5. On success, Flutter sends **only the verified phone number** to the backend
6. Backend creates the user record, returns a JWT
7. User fills personal info (name, country, age, gender, password) → sent to backend
8. Routed to home screen based on role

> Password is set by the user in the personal info screen after OTP verification.
> For subsequent logins, user uses phone + password.

### Sign In via Phone + Password (returning users)

1. User enters phone number + password on the login screen
2. Flutter sends phone + password directly to the backend (Firebase not involved)
3. Backend validates credentials, returns JWT
4. Routed to home screen based on role

### Sign In / Sign Up via Google

1. User taps "Sign in with Google"
2. **Firebase** handles the full Google OAuth flow
3. On success, Flutter sends **only the verified email** to the backend
4. Backend finds or creates the user record, returns JWT
5. Routed to home screen based on role

### Forgot Password

1. User enters phone number → Firebase sends OTP
2. User verifies OTP → Firebase confirms on client
3. User enters new password + confirm → sent to backend with phone number
4. Backend updates password → success screen → back to login

---

## Role-Based Routing

| Role | After signup | After login |
|------|-------------|------------|
| Patient | `/fill-personal-info` → `/patient-home` | `/patient-home` |
| Doctor | `/doctor-fill-personal-info` → `/doctor-license-upload` → `/doctor-under-review` | `/doctor-home` |
| Diaspora | Skips onboarding intro → goes to `/login` directly | `/diaspora-my-appointment` |

---

## Backend API Contract

| Endpoint | Method | Payload | Purpose |
|----------|--------|---------|---------|
| `/auth/phone` | POST | `{ "phone": "+27xxxxxxxxx" }` | Phone signup — create user after Firebase OTP verified |
| `/auth/google` | POST | `{ "email": "user@gmail.com" }` | Google signup/login — create or find user |
| `/auth/login` | POST | `{ "phone": "+27xxxxxxxxx", "password": "..." }` | Returning user login |
| `/auth/complete-profile` | POST | name, country, age, gender, role, password | Save personal info after signup |
| `/auth/forgot-password/reset` | POST | `{ "phone": "...", "password": "..." }` | Reset password after OTP verified |

All authenticated endpoints receive `Authorization: Bearer <jwt>` header.

---

## Firebase Usage

Firebase is used **only for client-side verification**. No Firebase ID token is sent to the backend.

| Firebase service | Used for |
|-----------------|---------|
| Firebase Phone Auth | Sending and verifying OTP during phone signup and forgot password |
| Firebase Google Auth | Handling Google OAuth and retrieving the user's email |

### Required Firebase packages
```yaml
firebase_core: ^3.0.0
firebase_auth: ^5.0.0
google_sign_in: ^6.2.1
```

---

## Key Files

| File | Purpose |
|------|---------|
| `lib/features/authentication/presentation/controller/auth_controller.dart` | All auth logic and navigation |
| `lib/features/authentication/presentation/screens/sign_up_screen.dart` | Phone + terms screen |
| `lib/features/authentication/presentation/screens/login_screen.dart` | Phone + password login |
| `lib/features/authentication/presentation/screens/otp_screen.dart` | 6-digit OTP input |
| `lib/features/authentication/presentation/screens/fill_personal_info_screen.dart` | Patient profile completion |
| `lib/features/authentication/presentation/screens/enter_phone_screen.dart` | Forgot password phone entry |
| `lib/features/authentication/presentation/screens/new_password_screen.dart` | Reset password form |
| `lib/features/doctor/registration/presentation/screens/doctor_fill_personal_info_screen.dart` | Doctor profile step 1 |
| `lib/features/doctor/registration/presentation/screens/doctor_license_upload_screen.dart` | Doctor license upload step 2 |
| `lib/features/onboarding/presentation/screens/choose_role_screen.dart` | Role selection |
| `lib/features/onboarding/presentation/controller/onboarding_controller.dart` | Holds `currentRole` (static, permanent) |
| `lib/shared/widgets/google_sign_in_button.dart` | Reusable Google sign-in button widget |
| `lib/core/services/api_service.dart` | Dio HTTP client (singleton) |
| `lib/core/services/cache_service.dart` | Hive local cache (stores JWT) |
| `lib/core/constants/api_constants.dart` | All API endpoint constants |
| `lib/core/routes/app_router.dart` | Named route definitions |
| `lib/core/routes/route_names.dart` | Route string constants |

---

## State Management Notes

- GetX is used for all state and navigation
- `OnboardingController` is **permanent** and holds `static RoleType? currentRole` across screen transitions
- `AuthController` uses `fenix: true` — recreated on disposal but static fields survive
- JWT is stored in Hive under key `'auth_token'`
- On app start, check Hive for existing token to skip auth screens

---

## Session Log — 2026-04-23

### Firebase Integration (completed)

**What was decided:**
- Firebase handles OTP sending/verification (phone) and Google OAuth on the client side
- After Firebase verifies, Flutter sends only the **phone number** or **email** to the backend — no Firebase ID token
- Backend owns user records, passwords, and JWT issuance
- Phone + password login hits the backend directly (Firebase not involved)

**Files changed:**

- `android/build.gradle.kts` — added Google services Gradle plugin declaration (`com.google.gms.google-services` v4.4.4)
- `android/app/build.gradle.kts` — applied Google services plugin, added Firebase BoM (`34.12.0`) and `firebase-auth` dependency
- `pubspec.yaml` — added `firebase_core: ^3.0.0`, `firebase_auth: ^5.0.0`, `google_sign_in: ^6.2.1`
- `lib/main.dart` — added `await Firebase.initializeApp()` before `runApp`
- `lib/features/authentication/presentation/controller/auth_controller.dart` — fully wired Firebase Phone Auth and Google Sign-In; backend calls are stubbed as `TODO` comments ready to be filled when API is ready

**Firebase Console setup done:**
- Phone Authentication enabled
- Google Authentication enabled
- Android app registered with SHA-1 debug fingerprint: `6E:23:13:18:0D:EC:67:93:35:78:64:0A:BC:18:41:70:CF:9B:F9:A0`
- `google-services.json` placed at `android/app/google-services.json`

**Known limitations / pending:**
- Firebase project is on **Spark (free) plan** — real SMS not sent; upgrade to **Blaze plan** for real SMS delivery
- During development use Firebase test numbers (Firebase Console → Authentication → Sign-in method → Phone → Phone numbers for testing)
- All backend API calls in `auth_controller.dart` are still stubbed (`TODO`) — wire them in when backend endpoints are ready
- Google Sign-In button is active on sign up screen but commented out on login screen (`login_screen.dart:97`) — uncomment when needed

---

## Incomplete / Next Steps

Everything below is not yet done. Read this section to know exactly what to pick up next.

### 1. Backend API Integration — `auth_controller.dart`

All backend calls are stubbed with `TODO` comments. Once the backend is ready, wire in the following:

| Method | File location | What to add |
|--------|--------------|-------------|
| `onVerifyCode()` | `auth_controller.dart` ~line 110 | `POST /auth/phone` with `{ phone }` → receive JWT → store in Hive |
| `onLoginWithGoogle()` | `auth_controller.dart` ~line 145 | `POST /auth/google` with `{ email }` → receive JWT → store in Hive |
| `onLogin()` | `auth_controller.dart` ~line 163 | `POST /auth/login` with `{ phone, password }` → receive JWT → store in Hive |
| `onConfirmPersonalInfo()` | `auth_controller.dart` ~line 174 | `POST /auth/complete-profile` with `{ name, country, age, gender, role, password }` → store response |
| `onResetPassword()` | `auth_controller.dart` ~line 168 | `POST /auth/forgot-password/reset` with `{ phone, password }` |

After receiving the JWT, always store it: `await CacheService().put('auth_token', jwt)`

### 2. Create Auth Repository

No repository or datasource layer exists for auth yet. Create:
- `lib/features/authentication/data/datasources/auth_remote_datasource.dart` — raw API calls using `ApiService`
- `lib/features/authentication/data/repositories/auth_repository.dart` — called by `AuthController` instead of calling `ApiService` directly

### 3. Fix `api_constants.dart` — Replace Placeholder URL

`lib/core/constants/api_constants.dart` still has a food-delivery placeholder base URL and endpoints. Replace with the real backend base URL and add auth endpoints:
```dart
static const String baseUrl = 'YOUR_REAL_BACKEND_URL';
static const String sendOtp          = '/auth/phone';
static const String googleAuth       = '/auth/google';
static const String login            = '/auth/login';
static const String completeProfile  = '/auth/complete-profile';
static const String resetPassword    = '/auth/forgot-password/reset';
```

### 4. App Startup — Auth Token Check

On app start, check if a JWT already exists in Hive and skip auth screens if so. This needs to be added to the splash screen or `app.dart` initial route logic:
```dart
final token = CacheService().get<String>('auth_token');
// if token exists → navigate to home based on stored role
// if not → navigate to choose role / onboarding
```
The stored role also needs to be persisted to Hive after signup/login so it survives app restarts.

### 5. Google Sign-In on Login Screen

`login_screen.dart` line 97 has `GoogleSignInButton` commented out. Uncomment it once Google auth is confirmed working end-to-end with the backend.

### 6. Doctor Registration — Backend Integration

`DoctorRegistrationController` (`lib/features/doctor/registration/presentation/controller/doctor_registration_controller.dart`) has no backend calls wired. After doctor fills personal info and uploads license, the data needs to be submitted to the backend. Endpoints needed from backend team:
- `POST /auth/complete-profile` (doctor variant with specialty, country, language, experience, biography)
- `POST /doctor/license` — upload license document (multipart/form-data)

### 7. Forgot Password — Firebase OTP + Backend Reset

`onGetOtpForgotPassword()` is wired to Firebase but `onResetPassword()` does not send the new password to the backend yet. After Firebase verifies the OTP, the new password from `newPasswordController` needs to be posted to the backend along with the phone number.

### 8. Upgrade Firebase to Blaze Plan (when ready for real SMS)

Currently on Spark (free) plan — real SMS delivery is blocked (`BILLING_NOT_ENABLED`). Upgrade when moving beyond development/testing phase.

---

## Client Firebase Account Setup (Production Handoff)

Do this when you get access to the client's Firebase account. Current setup uses a personal dev account — everything below must be redone on the client's project before production release.

### Step 1 — Rename Package ID First
Current package `com.example.digital_healthcare` is a placeholder. Rename it **before** registering in the client's Firebase Console so everything matches from the start.

Changes needed:
- `android/app/build.gradle.kts` → change `applicationId`
- `android/app/src/main/AndroidManifest.xml` → update package attribute
- `android/app/src/main/kotlin/...` → rename folder structure to match new package name

### Step 2 — Register App in Client's Firebase Console
1. Go to client's Firebase Console → **Add app → Android**
2. Enter the new package name from Step 1
3. Download `google-services.json` → replace `android/app/google-services.json`
4. If targeting iOS: register iOS app → download `GoogleService-Info.plist` → replace `ios/Runner/GoogleService-Info.plist` → update `REVERSED_CLIENT_ID` URL scheme in Xcode

### Step 3 — Add SHA-1 Fingerprints
Client's Firebase project needs both fingerprints registered:
- **Debug SHA-1** (for development): `6E:23:13:18:0D:EC:67:93:35:78:64:0A:BC:18:41:70:CF:9B:F9:A0`
- **Release SHA-1** (for Play Store): generate from the release keystore using `./gradlew signingReport` after signing config is set up

After adding fingerprints, re-download `google-services.json` and replace it again.

### Step 4 — Enable Auth Providers in Client's Firebase Console
Client's project starts with nothing enabled. Re-enable:
- **Authentication → Sign-in method → Phone → Enable**
- **Authentication → Sign-in method → Google → Enable** (add a support email)

### Step 5 — Upgrade Client's Project to Blaze Plan
Required for real SMS delivery. The client must do this themselves as it needs their billing/payment info.
**Firebase Console → bottom left → Upgrade → Blaze (pay-as-you-go)**

### Step 6 — Test Everything on Client's Project
- OTP flow with a real phone number (SMS should arrive)
- Google Sign-In flow
- Forgot password OTP flow

### What Does NOT Change
No Flutter/Dart code needs to change — `auth_controller.dart`, `main.dart`, `pubspec.yaml`, and all Gradle plugin config stay exactly the same. Only the config files (`google-services.json` / `GoogleService-Info.plist`) and Firebase Console settings are swapped.

### Handoff Checklist

| Task | Who |
|------|-----|
| Rename package ID | Developer |
| Create Firebase project on client's account | Client or Developer |
| Enable Phone + Google auth | Developer |
| Add debug + release SHA-1 fingerprints | Developer |
| Upgrade to Blaze plan | Client (needs their billing info) |
| Download and replace `google-services.json` | Developer |
| Test OTP + Google Sign-In end to end | Developer |

---

## Payment Methods

The app supports three payment methods: **Stripe**, **MTN Mobile Money**, and **Orange Money**.

### Current Status

| Payment Method | Development | Production |
|---------------|-------------|------------|
| Stripe | Our company's test account — ready to integrate | Need client's live API keys |
| MTN Mobile Money | Waiting for client's sandbox credentials | Need client's production credentials |
| Orange Money | Waiting for client's sandbox credentials | Need client's production credentials |

---

### Stripe

- **Development**: Our company already has a Stripe test account — we can build and test the full payment flow without the client
- **Production**: Need the following from the client's Stripe account at **dashboard.stripe.com**:
  - Live **Publishable Key** (Developers → API Keys)
  - Live **Secret Key** (Developers → API Keys)
  - Invite developer as team member: Dashboard → Settings → Team → invite `siamshupriyo2@gmail.com`
- **Cost**: No subscription fee — Stripe charges ~2.9% + $0.30 per transaction only when real payments are processed

---

### MTN Mobile Money

- **Development**: Need client to provide sandbox credentials from **momodeveloper.mtn.com**:
  - Sandbox API User
  - Sandbox API Key
  - Subscription Key
  - Collection API access
  - Disbursement API access
- **Production**: Need the same credentials from the client's production MTN merchant account
- **Cost**: No upfront cost — MTN charges a transaction fee per payment based on merchant agreement
- **Status**: Not yet integrated — waiting for sandbox credentials from client

---

### Orange Money

- **Development**: Need client to provide sandbox credentials from **developer.orange.com**:
  - Client ID
  - Client Secret
  - Subscription Key
  - Collection API access
  - Disbursement API access
- **Production**: Need the same credentials from the client's production Orange Money merchant account
- **Cost**: No upfront cost — Orange charges a transaction fee per payment based on merchant agreement
- **Status**: Not yet integrated — waiting for sandbox credentials from client

---

### Payment Integration — Next Steps

1. Integrate **Stripe** first using our company's test account (no client input needed)
2. Once client provides MTN sandbox credentials → integrate MTN Mobile Money
3. Once client provides Orange sandbox credentials → integrate Orange Money
4. Before production release → swap all test credentials for client's live credentials
