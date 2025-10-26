@echo off
echo === CLEANING USER CACHE FOR DELL ===

:: Temp
echo Cleaning Temp folder...
del /s /q "C:\Users\{UserName}\AppData\Local\Temp\*"
for /d %%i in ("C:\Users\{UserName}\AppData\Local\Temp\*") do rmdir /s /q "%%i"

:: npm
echo Cleaning npm cache...
rmdir /s /q "C:\Users\{UserName}\AppData\Roaming\npm-cache"

:: pip
echo Cleaning pip cache...
rmdir /s /q "C:\Users\{UserName}\AppData\Local\pip\cache"

:: Gradle
echo Cleaning Gradle cache...
rmdir /s /q "C:\Users\{UserName}\.gradle\caches"

:: Android
echo Cleaning Android cache...
rmdir /s /q "C:\Users\{UserName}\.android\cache"

:: Flutter
echo Cleaning Flutter pub-cache...
rmdir /s /q "C:\Users\{UserName}\flutter\.pub-cache"

:: VSCode (optional)
echo Skipping VSCode settings cleanup.

echo === CLEANUP COMPLETE ===
pause

