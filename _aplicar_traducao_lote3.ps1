$backupDir = ".\_backup_ptbr"
$charPath = ".\sources\gui\character\Character.gd"

if (Test-Path $charPath) {
    $rel = Resolve-Path -Relative $charPath
    $destBackup = Join-Path $backupDir $rel
    if (-not (Test-Path $destBackup)) {
        New-Item -ItemType Directory -Force -Path (Split-Path $destBackup) | Out-Null
        Copy-Item -Path $charPath -Destination $destBackup -Force
    }

    $c = Get-Content -Path $charPath -Raw -Encoding UTF8
    $charMap = @{
        '"Character is already logged in."' = '"O personagem já está conectado."'
        '"Could not connect to the server (Error %d)."' = '"Não foi possível conectar ao servidor (Erro %d)."'
        '"Some character information are missing."' = '"Algumas informações do personagem estão faltando."'
        '"Character name not available."' = '"Nome de personagem indisponível."'
        '"Name should should only include alpha-numeric characters and symbols."' = '"O nome deve conter apenas caracteres alfanuméricos e símbolos."'
        '"Name length should be inbetween %d and %d character long."' = '"O tamanho do nome deve ficar entre %d e %d caracteres."'
        '"Unknown character issue (Error %d).\nPlease contact us via our [url=%s][color=#%s]Discord server[/color][/url].\n"' = '"Erro desconhecido no personagem (Erro %d).\nEntre em contato pelo nosso [url=%s][color=#%s]servidor do Discord[/color][/url].\n"'
    }
    foreach ($k in $charMap.Keys) { $c = $c.Replace($k, $charMap[$k]) }
    [System.IO.File]::WriteAllText((Resolve-Path $charPath), $c, [System.Text.UTF8Encoding]::new($false))
    Write-Host "Salvo: $rel"
}
