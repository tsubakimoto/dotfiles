# Merge Copilot settings into %USERPROFILE%\.copilot\settings.json

# JSONファイルのパス
$settingsPath = "$env:USERPROFILE\.copilot\settings.json"

# マージするオブジェクト
$newSettings = @{
    statusLine = @{
        type = "command"
        # command = "C:\Users\yuta\.copilot\statusline.cmd"
        command = "C:\Users\yuta\dotfiles\win\copilot\statusline.cmd"
        padding = 1
    }
    feature_flags = @{
        enabled = @("STATUS_LINE")
    }
    experimental = $true
}

# ディープマージ関数
function Merge-Hashtable {
    param([hashtable]$base, [hashtable]$new)
    foreach ($key in $new.Keys) {
        if ($base.ContainsKey($key) -and $base[$key] -is [hashtable] -and $new[$key] -is [hashtable]) {
            Merge-Hashtable $base[$key] $new[$key]
        } else {
            $base[$key] = $new[$key]
        }
    }
    return $base
}

# ファイルが存在する場合のみマージして保存
if (Test-Path $settingsPath) {
    Write-Host "既存のsettings.jsonを読み込み中: $settingsPath"
    $existingSettings = Get-Content $settingsPath -Raw | ConvertFrom-Json -AsHashtable
    $mergedSettings = Merge-Hashtable $existingSettings $newSettings
    Write-Host "設定をマージしました"

    # JSONファイルに保存
    $mergedSettings | ConvertTo-Json -Depth 10 | Set-Content $settingsPath -Encoding UTF8
    Write-Host "設定を保存しました: $settingsPath"
    Write-Host ""
    Write-Host "保存された設定:"
    Get-Content $settingsPath
} else {
    Write-Host "設定ファイルが存在しません: $settingsPath"
    Write-Host "処理をスキップします"
}
