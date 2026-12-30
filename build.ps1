$ErrorActionPreference = 'Stop'
$root = $PSScriptRoot
$msys = 'C:\msys64\ucrt64\bin'
if (Test-Path -LiteralPath $msys) { $env:PATH = "$msys;$env:PATH" }
$cmake = (Get-Command cmake -ErrorAction Stop).Source
& $cmake -S $root -B (Join-Path $root 'build') -G 'MinGW Makefiles' -DCMAKE_BUILD_TYPE=Release
if ($LASTEXITCODE -ne 0) { throw 'CMake configuration failed' }
& $cmake --build (Join-Path $root 'build') --parallel 4
if ($LASTEXITCODE -ne 0) { throw 'Build failed' }
Copy-Item -LiteralPath (Join-Path $root 'build\F1Racing.exe') -Destination (Join-Path $root 'F1Racing.exe') -Force
Write-Host 'Built F1Racing.exe'
