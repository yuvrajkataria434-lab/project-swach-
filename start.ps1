$ErrorActionPreference = "Stop"
$Root = Split-Path -Parent $MyInvocation.MyCommand.Path
$Port = if ($args.Count -gt 0) { $args[0] } else { "8080" }
$Exe = Join-Path $Root "SwachhServer.exe"
$Src = Join-Path $Root "server\Program.cs"

if (-not (Test-Path $Exe) -or ((Get-Item $Src).LastWriteTime -gt (Get-Item $Exe).LastWriteTime)) {
    Write-Host "Compiling PROJECT SWACHH Server..." -ForegroundColor Green
    & "C:\Windows\Microsoft.NET\Framework64\v4.0.30319\csc.exe" /nologo /optimize /reference:System.Web.Extensions.dll /out:$Exe $Src
}

Set-Location $Root
Write-Host "Starting PROJECT SWACHH at http://localhost:$Port/" -ForegroundColor Cyan
& $Exe $Port
