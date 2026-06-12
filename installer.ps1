Write-Host "Downloading the latest Spotify installer..." -ForegroundColor Cyan
$spotifySetupPath = "$env:TEMP\SpotifySetup.exe"
Invoke-WebRequest -Uri 'https://download.scdn.co/SpotifySetup.exe' -OutFile $spotifySetupPath

Write-Host "`nRunning Spotify Setup..." -ForegroundColor Cyan
Write-Host "IMPORTANT: Once Spotify opens, you MUST log in for the first time." -ForegroundColor Yellow
Write-Host "After you have logged in, CLOSE the Spotify app completely." -ForegroundColor Yellow
Write-Host ""
Start-Process -FilePath $spotifySetupPath

Write-Host "Press any key ONLY AFTER you have logged into Spotify and closed it completely..." -ForegroundColor Cyan
$null = $Host.UI.RawUI.ReadKey('NoEcho,IncludeKeyDown')

Write-Host "`nInstalling Spicetify and Marketplace..." -ForegroundColor Cyan
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
Invoke-Expression (Invoke-WebRequest -UseBasicParsing 'https://raw.githubusercontent.com/spicetify/cli/main/install.ps1').Content

$marketplaceInstaller = "$env:TEMP\spicetify-marketplace-install.ps1"
Invoke-WebRequest -Uri 'https://raw.githubusercontent.com/spicetify/spicetify-marketplace/main/resources/install.ps1' -OutFile $marketplaceInstaller
& $marketplaceInstaller

Write-Host "`nApplying Spicetify..." -ForegroundColor Cyan
$spicetifyExe = "$env:LOCALAPPDATA\spicetify\spicetify.exe"
& $spicetifyExe apply

Write-Host "`nAll done! Spicetify and the Marketplace have been successfully installed." -ForegroundColor Green
