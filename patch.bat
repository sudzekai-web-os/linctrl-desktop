@echo off
setlocal

set "TARGET=%USERPROFILE%\.nuget\packages\qtgroup.qt.bridge.csharp.win-x64\0.5.1\build\net8.0\Qt.Bridge.targets"

if not exist "%TARGET%" (
    echo Qt Bridge targets not found.
    pause
    exit /b 1
)

powershell -NoProfile -ExecutionPolicy Bypass -Command "$ErrorActionPreference = 'Stop'; $p = $env:TARGET; $xml = New-Object System.Xml.XmlDocument; $xml.PreserveWhitespace = $true; $xml.Load($p); $task = $xml.SelectSingleNode('//*[local-name()=''UsingTask'' and @TaskName=''Qt.Bridge.CSharp.Build.Tasks.PatchNativeHostManifest'']'); if (!$task) { throw 'Task not found' }; if ($task.GetAttribute('Runtime') -eq 'NET') { Write-Host 'Already patched'; exit 0 }; if (!(Test-Path ($p + '.bak'))) { Copy-Item $p ($p + '.bak') }; $task.SetAttribute('Runtime', 'NET'); $xml.Save($p); Write-Host 'Qt Bridge patched successfully'"

if errorlevel 1 (
    echo Patch failed.
    pause
    exit /b 1
)

pause