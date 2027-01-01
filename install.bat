@echo off
echo Installing C# and XML Code Snippets for Visual Studio...

powershell -NoProfile -Command ^
  "$paths = @([Environment]::GetFolderPath('MyDocuments'), \"$env:USERPROFILE\Documents\", \"$env:USERPROFILE\OneDrive\Documents\") | Select-Object -Unique; " ^
  "$targets = foreach ($p in $paths) { if (Test-Path $p) { Get-ChildItem -Path $p -Directory -Filter 'Visual Studio*' -ErrorAction SilentlyContinue } }; " ^
  "$installed = 0; " ^
  "foreach ($vs in $targets) { " ^
  "  $subfolders = @('Code Snippets\Visual C#\My Code Snippets', 'Code Snippets\XML\My XML Snippets', 'Code Snippets\XML\My Code Snippets'); " ^
  "  foreach ($sub in $subfolders) { " ^
  "    $dest = Join-Path $vs.FullName $sub; " ^
  "    if (Test-Path $dest) { " ^
  "      Copy-Item -Path (Join-Path '%~dp0' '*.snippet') -Destination $dest -Force; " ^
  "      Write-Host ('Installed into: ' + $vs.Name + '\' + $sub) -ForegroundColor Green; " ^
  "      $installed++ " ^
  "    } " ^
  "  } " ^
  "}; " ^
  "if ($installed -eq 0) { " ^
  "  Write-Host 'Could not find Visual Studio snippet folders automatically.' -ForegroundColor Yellow; " ^
  "  Write-Host 'Please import via Visual Studio: Tools > Code Snippets Manager.' -ForegroundColor Yellow " ^
  "} else { " ^
  "  Write-Host 'Done! Ready to use in both .cs and .snippet XML files.' -ForegroundColor Cyan " ^
  "}"

pause
