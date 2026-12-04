$backupDir = ".\_backup_ptbr"

function Patch-File {
    param([string]$FilePath, [hashtable]$Replacements)
    if (-not (Test-Path $FilePath)) { return }
    $rel = Resolve-Path -Relative $FilePath
    $destBackup = Join-Path $backupDir $rel
    if (-not (Test-Path $destBackup)) {
        New-Item -ItemType Directory -Force -Path (Split-Path $destBackup) | Out-Null
        Copy-Item -Path $FilePath -Destination $destBackup -Force
    }
    $c = Get-Content -Path $FilePath -Raw -Encoding UTF8
    foreach ($k in $Replacements.Keys) {
        $c = $c.Replace($k, $Replacements[$k])
    }
    [System.IO.File]::WriteAllText((Resolve-Path $FilePath), $c, [System.Text.UTF8Encoding]::new($false))
    Write-Host "Salvo: $rel"
}

Patch-File ".\sources\gui\Social.gd" @{
    'str(count) + " player" + ("s" if count != 1 else "") + " online"' = 'str(count) + (" jogador online" if count == 1 else " jogadores online")'
}

Patch-File ".\sources\gui\Trade.gd" @{
    '"Not enough GP." if not CanAffordMerchant() else ""' = '"GP insuficiente." if not CanAffordMerchant() else ""'
    '"Completing the trade..."' = '"Concluindo a troca..."'
    '"Waiting for partner..."' = '"Aguardando o parceiro..."'
    '"Partner locked."' = '"Parceiro confirmou a trava."'
    '"Trade"' = '"Trocar"'
    '"Lock (%d)" % ceili(lockCooldownLeft)' = '"Travar (%d)" % ceili(lockCooldownLeft)'
    '"Unlock" if ownLocked else "Lock"' = '"Destravar" if ownLocked else "Travar"'
    '"Back" if state else "Cancel"' = '"Voltar" if state else "Cancelar"'
}

Patch-File ".\sources\gui\Dialogue.gd" @{
    'if buttonLabel.get_text() == "Close":' = 'if buttonLabel.get_text() == "Fechar":'
}
