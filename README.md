# Flutter Supabase Quotes App

A modern quote browsing app built using Flutter, BLoC, and Supabase.

Users can:
- Sign up and log in
- Browse paginated quotes
- Favorite quotes
- View daily quotes
- Organize quotes into collections

---

## 🚀 Setup Instructions

### 1. Clone the repository

git clone https://github.com/Sayaliiiii/quote_app.git

### 2. Install dependencies

flutter pub get

### 3. Setup Supabase

Create a project at https://supabase.com

Add these tables:
- quotes
- favorites
- quote_collections
- collection_quotes
- daily_quotes

(See `/supabase/schema.sql` for full SQL)

### 4. Add Supabase keys

Create `lib/core/supabase_client.dart`

Add:

const supabaseUrl = "YOUR_PROJECT_URL";  
const supabaseAnonKey = "YOUR_PUBLIC_KEY";

### 5. Run the app

flutter run

---

## 🤖 AI-Assisted Development Approach

This project was built using a human-in-the-loop AI workflow:

1. The architecture (Clean Architecture + BLoC) was designed by the developer.
2. ChatGPT was used to:
    - Generate boilerplate code
    - Design database schemas
    - Suggest UI layouts
3. All AI-generated code was reviewed, refactored, and tested manually.
4. Business logic, data flow, and UI behavior were verified through debugging and real device testing.

AI was used as a productivity tool, not as a decision-maker.

---

## 🛠 AI Tools Used

- ChatGPT (architecture, Flutter UI, BLoC, Supabase SQL)
- GitHub Copilot (optional – if you used it)
- Figma Make && Stitch (UI design)

---

## 🎨 Design Links

Figma / Stitch designs:  
https://www.figma.com/design/NZ7N5y45PvBkbD9V9385ne/screen?node-id=0-1&t=vewzOPdLBrVsYyZw-1

---

## ⚠️ Known Limitations

- Offline mode is not implemented
- Quote search is not implemented
- Push notifications for daily quotes are not yet added
- UI animations are minimal

---

## 🧪 Tested On

- Android Emulator
- iOS Simulator

---

## 👩‍💻 Author

Sayali Shingare  
Flutter Developer
