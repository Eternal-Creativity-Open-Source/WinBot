@echo off
echo Clearing browser caches...
echo.

:: Google Chrome
echo Clearing Google Chrome cache...
del /q /s "%LOCALAPPDATA%\Google\Chrome\User Data\Default\Cache\*.*"
del /q /s "%LOCALAPPDATA%\Google\Chrome\User Data\Default\Code Cache\*.*"
del /q /s "%LOCALAPPDATA%\Google\Chrome\User Data\Default\Media Cache\*.*"
echo Google Chrome cache cleared.
echo.

:: Microsoft Edge
echo Clearing Microsoft Edge cache...
del /q /s "%LOCALAPPDATA%\Microsoft\Edge\User Data\Default\Cache\*.*"
del /q /s "%LOCALAPPDATA%\Microsoft\Edge\User Data\Default\Code Cache\*.*"
del /q /s "%LOCALAPPDATA%\Microsoft\Edge\User Data\Default\Media Cache\*.*"
echo Microsoft Edge cache cleared.
echo.

:: Mozilla Firefox (generic path, might need adjustment)
echo Clearing Mozilla Firefox cache...
for /d %%x in ("%APPDATA%\Mozilla\Firefox\Profiles\*") do (
    del /q /s "%%x\cache2\entries\*.*"
)
echo Mozilla Firefox cache cleared.
echo.

:: Internet Explorer
echo Clearing Internet Explorer cache...
RunDll32.exe InetCpl.cpl,ClearMyTracksByProcess 8
echo Internet Explorer cache cleared.
echo.

echo All browser caches cleared.
pause
