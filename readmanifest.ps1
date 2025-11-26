Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip=[System.IO.Compression.ZipFile]::OpenRead(".mvn\\wrapper\\maven-wrapper.jar")
$entry=$zip.GetEntry("META-INF/MANIFEST.MF")
$sr=$entry.Open()
$r=New-Object System.IO.StreamReader($sr)
$content=$r.ReadToEnd()
$r.Close()
$zip.Dispose()
Write-Host $content
