@echo off
REM Builds the Android APK and the web app, and puts them in the website folder.
REM Run this by double-clicking it, or from a terminal in the project folder.
REM Before running: flutter doctor must pass, you must have run
REM "flutter create . --platforms=android,web" inside flutter_app once,
REM and edited AndroidManifest.xml as described in flutter_app\android\README_ANDROID.md.
REM The script asks for your HTTPS backend address.

set /p API_BASE_URL=Type your https server address (no slash at the end):
if "%API_BASE_URL%"=="" (
  echo You must type the server address.
  goto fail
)

cd /d "%~dp0flutter_app"

call flutter pub get
if errorlevel 1 goto fail

echo.
echo === Building Android APK ===
call flutter build apk --release --dart-define=API_BASE_URL=%API_BASE_URL%
if errorlevel 1 goto fail

echo.
echo === Building web app ===
call flutter build web --release --base-href /app/ --dart-define=API_BASE_URL=%API_BASE_URL%
if errorlevel 1 goto fail

cd /d "%~dp0"
if not exist website\downloads mkdir website\downloads
copy /Y flutter_app\build\app\outputs\flutter-apk\app-release.apk website\downloads\AIKids.apk
if exist website\app rmdir /S /Q website\app
xcopy /E /I /Y flutter_app\build\web website\app >nul

echo.
echo Done. Upload the whole "website" folder to your hosting.
echo   Download page:  website\index.html
echo   Android file:   website\downloads\AIKids.apk
echo   Web app:        website\app\
pause
exit /b 0

:fail
echo.
echo Build failed. Scroll up to see the first error and send it to Claude with any keys hidden.
pause
exit /b 1
