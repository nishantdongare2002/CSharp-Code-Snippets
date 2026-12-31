@echo off
echo Installing C# Code Snippets for Visual Studio...

for /f "usebackq tokens=3*" %%A in (`reg query "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\User Shell Folders" /v Personal`) do set DOCS=%%B
call set DOCS=%DOCS%

if exist "%DOCS%\Visual Studio 2022\Code Snippets\Visual C#\My Code Snippets" (
    copy /Y "*.snippet" "%DOCS%\Visual Studio 2022\Code Snippets\Visual C#\My Code Snippets\"
    echo Installed into Visual Studio 2022!
)

if exist "%DOCS%\Visual Studio 2026\Code Snippets\Visual C#\My Code Snippets" (
    copy /Y "*.snippet" "%DOCS%\Visual Studio 2026\Code Snippets\Visual C#\My Code Snippets\"
    echo Installed into Visual Studio 2026!
)

echo.
echo Done! Open any C# file in Visual Studio, type 'empclass', and press Tab twice.
pause
