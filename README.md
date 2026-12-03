# AI Kids Chatbot App AI — All-in-One Platform

## Included starter
Flutter Android frontend + Node.js/Express backend. Includes AI Kids Chat, AI Tuition/Homework, Kids Coding, Kids Science, Quiz, Story, Book, Novel, image/video/music prompt writing, translation, sentence correction, marketing, game design/code assistance, and push-to-talk voice chat.

This is a development starter, not a production-ready child service. The text AI modes and local device voice flow are implemented. Kids Experiments provides safe activity guidance; Quran Learning supports beginner Arabic/Quran study while explicitly avoiding invented scripture. Quick-start cards launch suggested daily practice prompts; they do not send notifications or automatically play lessons. Image generation, real-time duplex voice, cloud accounts, persistent memory, file/PDF processing, and hosted game previews need additional providers/services.

## Requirements
Node.js 18+, Flutter stable, Android Studio/SDK, VS Code with Flutter and Dart extensions, and an OpenAI-compatible API key.

## Backend
In `backend/`:
```bash
npm install
cp .env.example .env
```
Edit `.env` and set `AI_API_KEY`, `AI_BASE_URL`, and `AI_MODEL`, then:
```bash
npm run dev
```
Check `http://localhost:3000/health`.

## Flutter
In `flutter_app/`, generate Android platform files if absent:
```bash
flutter create . --platforms=android
```
Add the permissions in `android/README_ANDROID.md`, then:
```bash
flutter pub get
flutter run
```
Android emulator uses `10.0.2.2` to reach the host computer. For a physical phone, change `apiBaseUrl` in `lib/config.dart` to the computer's LAN IP. Production must use HTTPS.

## Voice
Push-to-talk speech recognition + device TTS. The app prefers an installed English voice whose name indicates female speech, but Android voices vary; this cannot guarantee a specific young female voice. Install a suitable voice in Android settings if available. For a guaranteed selected voice, integrate a hosted TTS provider. The current female voice setting is a preference only; Android device voice availability varies.

## Child safety
Quran accuracy: the AI must not invent Quran verses, Arabic scripture, hadith, or translations. Add a verified Quran text/recitation source before displaying exact scripture in-app. A system prompt is not sufficient moderation. Before public release, implement server-side moderation, parental consent where legally required, age-appropriate account flows, data minimization/retention controls, rate limits, reporting, parental controls, and review Google Play Families requirements and applicable child privacy laws. Never ask children for addresses, phone numbers, school names, passwords, or precise location.

See `docs/ROADMAP.md`.
