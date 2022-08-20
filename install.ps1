$result = Start-Process "cmd.exe" "/c .\win\install.cmd" -Wait -PassThru -NoNewWindow
$stdout = $result.StandardOutput
$stderr = $result.StandardError
Write-Host $stdout
Write-Host $stderr
