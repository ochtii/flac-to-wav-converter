Get-ChildItem 'input\*.flac' | Where-Object { $_.Name -match '!' } | ForEach-Object { 
    $newName = $_.Name -replace '!', ''
    Write-Host "Benenne um: $($_.Name) -> $newName"
    Rename-Item $_.FullName $newName
}
