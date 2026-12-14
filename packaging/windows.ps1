param(
    [string]$Qt = 'C:/Langs/Qt/6.12.1/msvc2022_64',
    [string]$Build = 'build/release-windows',
    [string]$Version = '1.0.0-win'
)
$ErrorActionPreference = 'Stop'
$root = Split-Path $PSScriptRoot
$package = Join-Path $root "build/release-artifacts/LinCtrl-$Version-x64"
if (Test-Path $package) { throw "Package already exists: $package" }
New-Item -ItemType Directory -Path $package | Out-Null
Copy-Item (Join-Path $root "$Build/applinctrl_desktop.exe") $package
Copy-Item (Join-Path $root 'src/copy/*') $package -Recurse
$env:PATH = "$Qt/bin;" + $env:PATH
& "$Qt/bin/windeployqt.exe" --release --no-translations --no-compiler-runtime --qmldir "$root/src" "$package/applinctrl_desktop.exe"
if ($LASTEXITCODE -ne 0) { throw 'windeployqt failed' }
Copy-Item "$Qt/plugins/platforms/qoffscreen.dll" "$package/platforms/"
$vswhere = "${env:ProgramFiles(x86)}/Microsoft Visual Studio/Installer/vswhere.exe"
$vs = & $vswhere -latest -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
$redist = Get-ChildItem "$vs/VC/Redist/MSVC" -Directory | Where-Object Name -Match '^\d' | Sort-Object Name -Descending | Select-Object -First 1
$crt = Get-ChildItem "$($redist.FullName)/x64" -Directory -Filter 'Microsoft.VC*.CRT' | Select-Object -First 1
Copy-Item "$($crt.FullName)/*.dll" $package
"[Paths]`nPrefix=.`nPlugins=.`nQmlImports=qml" | Set-Content "$package/qt.conf" -Encoding ascii
New-Item -ItemType Directory "$package/licenses" | Out-Null
Copy-Item "$root/packaging/licenses/*" "$package/licenses/"
Copy-Item "$root/packaging/THIRD-PARTY-NOTICES.txt" "$package/licenses/"
Copy-Item "$root/packaging/README-windows.txt" "$package/README.txt"
Compress-Archive -LiteralPath $package -DestinationPath "$package.zip"
Write-Output "$package.zip"
