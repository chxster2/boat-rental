# Run Arvin Chester's Boat Rental without installing Maven globally (first run downloads Maven).
$ErrorActionPreference = "Stop"
$Root = if ($PSScriptRoot) { $PSScriptRoot } else { Split-Path -Parent $MyInvocation.MyCommand.Path }
Set-Location $Root

$mvnCmd = Get-Command mvn -ErrorAction SilentlyContinue
if ($mvnCmd) {
    Write-Host "Using Maven from PATH: $($mvnCmd.Source)"
    & mvn spring-boot:run
    exit $LASTEXITCODE
}

$Tools = Join-Path $Root ".tools"
$MavenHome = Join-Path $Tools "apache-maven-3.9.9"
$mvnExe = Join-Path $MavenHome "bin\mvn.cmd"

if (-not (Test-Path $mvnExe)) {
    Write-Host "Maven not found. Downloading Apache Maven 3.9.9 (one-time)..."
    New-Item -ItemType Directory -Force -Path $Tools | Out-Null
    $zip = Join-Path $Tools "apache-maven-3.9.9-bin.zip"
    $url = "https://dlcdn.apache.org/maven/maven-3/3.9.9/binaries/apache-maven-3.9.9-bin.zip"
    Invoke-WebRequest -Uri $url -OutFile $zip -UseBasicParsing
    Expand-Archive -Path $zip -DestinationPath $Tools -Force
    Remove-Item $zip -Force
}

Write-Host "Starting Spring Boot (http://localhost:8080) ..."
& $mvnExe -f "$Root\pom.xml" spring-boot:run
