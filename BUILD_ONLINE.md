# Build the apps online (no Flutter install needed)

1. Create a **private** GitHub repository and upload this whole folder as the repo root. Keep `.env` out.
2. Put your backend online first (Render, Railway, ...) to get an **https** address.
3. In GitHub: Settings > Secrets and variables > Actions > **Variables** > New variable:
   name `API_BASE_URL`, value your https server address (no slash at the end).
   The build stops with an error if this is missing.
4. Open the **Actions** tab > "Build Android APK and Web" > **Run workflow**.
5. When it finishes (about 10 minutes), open the run and download the **website** artifact (a ZIP).
6. Unzip it and upload the whole folder to your hosting (Netlify, Firebase Hosting, Cloudflare Pages, ...).
   It contains:
   - `index.html` – the download page
   - `downloads/AIKids.apk` – the Android file
   - `app/` – the web app (also the way to use the app on iPhone)

Set `CORS_ORIGIN` in your backend settings to your website address.

iPhone: this workflow does not build iOS (that needs an Apple account and a Mac or cloud build service).
Use the web app on iPhone: open it in Safari > Share > Add to Home Screen.

Android: the APK is signed with a debug key, which is fine for testing and sharing a download link.
Before Google Play you need your own signing key.
