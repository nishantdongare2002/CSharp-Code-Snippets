@echo off
echo Installing C# Code Snippets for Visual Studio...

powershell -NoProfile -Command ^
  "$paths = @([Environment]::GetFolderPath('MyDocuments'), \"$env:USERPROFILE\Documents\", \"$env:USERPROFILE\OneDrive\Documents\") | Select-Object -Unique; " ^
  "$targets = foreach ($p in $paths) { if (Test-Path $p) { Get-ChildItem -Path $p -Directory -Filter 'Visual Studio*' -ErrorAction SilentlyContinue } }; " ^
  "$installed = 0; " ^
  "foreach ($vs in $targets) { " ^
  "  $dest = Join-Path $vs.FullName 'Code Snippets\Visual C#\My Code Snippets'; " ^
  "  if (Test-Path $dest) { " ^
  "    Copy-Item -Path (Join-Path '%~dp0' '*.snippet') -Destination $dest -Force; " ^
  "    Write-Host ('Installed into: ' + $vs.Name) -ForegroundColor Green; " ^
  "    $installed++ " ^
  "  } " ^
  "}; " ^
  "if ($installed -eq 0) { " ^
  "  Write-Host 'Could not find My Code Snippets folder automatically.' -ForegroundColor Yellow; " ^
  "  Write-Host 'Please import via Visual Studio: Tools > Code Snippets Manager > CSharp.' -ForegroundColor Yellow " ^
  "} else { " ^
  "  Write-Host 'Done! Open any .cs file and type your shortcut + Tab + Tab.' -ForegroundColor Cyan " ^
  "}"

pause
