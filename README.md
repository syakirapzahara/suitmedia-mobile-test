# Suitmedia Mobile Developer Intern Test (Flutter)

A 3-screen Flutter mobile application built with **Flutter 3.50.4** (3.38+) and **Provider** state management.

## Features

1. **First Screen**
   - `Name` and `Palindrome` text inputs with Figma-matched styling.
   - **CHECK** button validates palindrome sentences (case-insensitive, ignoring spaces and punctuation) and shows a dialog displaying `"isPalindrome"` or `"not palindrome"`.
   - **NEXT** button validates name input, stores it in `UserSessionProvider`, and navigates to the Second Screen.

2. **Second Screen**
   - Displays static `"Welcome"` label, dynamic name from First Screen, and dynamic `"Selected User Name"` label.
   - **Choose a User** button navigates to the Third Screen.

3. **Third Screen**
   - Fetches paginated users (`id`, `email`, `first_name`, `last_name`, `avatar`) from `https://reqres.in/api/users` with the `x-api-key` header.
   - Supports **pull-to-refresh**, **infinite scroll pagination** (`page` & `per_page`), **empty state**, and **error/retry state**.
   - Tapping a user updates `"Selected User Name"` in `UserSessionProvider` and pops back to the existing Second Screen without creating a new screen.

## Tech Stack & Architecture

- **Flutter**: `3.50.4` (Dart `^3.14.4`)
- **State Management**: `provider` (`UserSessionProvider`, `UserListProvider`)
- **Networking**: `http`
- **Typography**: `google_fonts` (`Poppins`)

```text
lib/
├── core/
│   ├── constants/   # AppColors, ApiConstants
│   ├── theme/       # AppTheme
│   └── utils/       # PalindromeChecker
├── models/          # UserModel, UserResponseModel
├── providers/       # UserSessionProvider, UserListProvider
├── screens/         # FirstScreen, SecondScreen, ThirdScreen
├── services/        # UserApiService
├── widgets/         # CustomAppBar, CustomTextField, UserListTile
└── main.dart
```

## Setup & Running Locally

1. **Install dependencies:**
   ```bash
   flutter pub get
   ```

2. **Configure ReqRes API key:**
   Copy `.env.example` to `.env` and set your API key from [https://app.reqres.in](https://app.reqres.in):
   ```env
   REQRES_API_KEY=your_reqres_api_key_here
   ```
   *(`.env` is gitignored to keep personal API keys private.)*

3. **Run the app:**
   ```bash
   flutter run --dart-define-from-file=.env
   ```
   Or pass the key inline:
   ```bash
   flutter run --dart-define=REQRES_API_KEY=your_reqres_api_key_here
   ```

## Verification

Run static analysis and automated unit + widget tests:

```bash
flutter analyze
flutter test
```
