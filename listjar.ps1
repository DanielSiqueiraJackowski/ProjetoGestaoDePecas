Add-Type -AssemblyName System.IO.Compression.FileSystem
$zip = [System.IO.Compression.ZipFile]::OpenRead('.mvn\\wrapper\\maven-wrapper.jar')
$zip.Entries | ForEach-Object { Write-Host $_.FullName }
$zip.Dispose()
