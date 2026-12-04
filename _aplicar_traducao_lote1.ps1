$backupDir = ".\_backup_ptbr"
New-Item -ItemType Directory -Force -Path $backupDir | Out-Null

function Patch-File {
    param([string]$FilePath, [hashtable]$Replacements)
    if (-not (Test-Path $FilePath)) { return }
    $rel = Resolve-Path -Relative $FilePath
    $destBackup = Join-Path $backupDir $rel
    New-Item -ItemType Directory -Force -Path (Split-Path $destBackup) | Out-Null
    Copy-Item -Path $FilePath -Destination $destBackup -Force

    $content = Get-Content -Path $FilePath -Raw -Encoding UTF8
    foreach ($k in $Replacements.Keys) {
        $content = $content.Replace($k, $Replacements[$k])
    }
    [System.IO.File]::WriteAllText((Resolve-Path $FilePath), $content, [System.Text.UTF8Encoding]::new($false))
    Write-Host "Atualizado: $rel"
}

Patch-File ".\sources\gui\QuitBox.gd" @{
    '"Any time spent in the real world is less time spent in the mana world!"' = '"Qualquer tempo passado no mundo real é menos tempo no mundo de Mana!"'
    '"Stay"' = '"Ficar"'
    '"Log Out"' = '"Sair da Conta"'
    '"Quit"' = '"Sair"'
}

Patch-File ".\sources\gui\Character.gd" @{
    '"Character is already logged in."' = '"O personagem já está conectado."'
    '"Could not connect to the server (Error %d)."' = '"Não foi possível conectar ao servidor (Erro %d)."'
    '"Some character information are missing."' = '"Algumas informações do personagem estão faltando."'
    '"Character name not available."' = '"Nome de personagem indisponível."'
    '"Name should should only include alpha-numeric characters and symbols."' = '"O nome deve conter apenas caracteres alfanuméricos e símbolos."'
    '"Name length should be inbetween %d and %d character long."' = '"O tamanho do nome deve ficar entre %d e %d caracteres."'
    '"Unknown character issue (Error %d).\nPlease contact us via our [url=%s][color=#%s]Discord server[/color][/url].\n"' = '"Erro desconhecido no personagem (Erro %d).\nEntre em contato pelo nosso [url=%s][color=#%s]servidor do Discord[/color][/url].\n"'
}

Patch-File ".\sources\gui\Login.gd" @{
    '"Invalid token, enter your password"' = '"Token inválido, digite sua senha"'
    '"Another connection happened with the same login."' = '"Outra conexão ocorreu com o mesmo login."'
    '"Invalid account name or password."' = '"Nome de conta ou senha inválidos."'
    '"Password should not include control characters such as tabs or line breaks."' = '"A senha não deve conter caracteres de controle, como tabulações ou quebras de linha."'
    '"Password length should be inbetween %d and %d character long."' = '"O tamanho da senha deve ficar entre %d e %d caracteres."'
    '"Account name not available."' = '"Nome de conta indisponível."'
    '"Name should should only include alpha-numeric characters and symbols."' = '"O nome deve conter apenas caracteres alfanuméricos e símbolos."'
    '"Name length should be inbetween %d and %d character long."' = '"O tamanho do nome deve ficar entre %d e %d caracteres."'
    '"Passwords do not match."' = '"As senhas não conferem."'
    '"Email is incorrect, please us a normal email format."' = '"O e-mail está incorreto; use um formato de e-mail válido."'
    '"Password reset is not available on this server."' = '"A redefinição de senha não está disponível neste servidor."'
    '"If this email is registered, a reset code has been sent. Check your inbox."' = '"Se este e-mail estiver cadastrado, um código de redefinição foi enviado. Verifique sua caixa de entrada."'
    '"Invalid or expired reset code."' = '"Código de redefinição inválido ou expirado."'
    '"Password updated successfully. You can now log in."' = '"Senha atualizada com sucesso. Agora você já pode entrar."'
    '"Could not connect to the server (Error %d).\nPlease contact us via our [url=%s][color=#%s]Discord server[/color][/url].\nMeanwhile be sure to test the offline mode!"' = '"Não foi possível conectar ao servidor (Erro %d).\nEntre em contato pelo nosso [url=%s][color=#%s]servidor do Discord[/color][/url].\nEnquanto isso, experimente o modo offline!"'
    '"New Password" if enteringCode else "Password"' = '"Nova Senha" if enteringCode else "Senha"'
    '"Switch Online" if serverStarted else "Switch Offline"' = '"Alternar para Online" if serverStarted else "Alternar para Offline"'
    '"Playing Offline" if serverStarted else "Playing Online"' = '"Jogando Offline" if serverStarted else "Jogando Online"'
    '"Send Code"' = '"Enviar Código"'
    '"Cancel"' = '"Cancelar"'
    '"Reset Password"' = '"Redefinir Senha"'
    '"Create"' = '"Criar"'
    '"Create Account"' = '"Criar Conta"'
    '"Connect"' = '"Conectar"'
    '"Switch Online"' = '"Alternar Online"'
    '"Forgot Password"' = '"Esqueci a Senha"'
    '"Connecting..."' = '"Conectando..."'
}

foreach ($jsonFile in @(".\data\db\agreement.json", ".\data\db\news.json")) {
    if (Test-Path $jsonFile) {
        $rel = Resolve-Path -Relative $jsonFile
        $destBackup = Join-Path $backupDir $rel
        New-Item -ItemType Directory -Force -Path (Split-Path $destBackup) | Out-Null
        Copy-Item -Path $jsonFile -Destination $destBackup -Force

        $txt = Get-Content -Path $jsonFile -Raw -Encoding UTF8
        $txt = $txt.Replace([string][char]0x00E2 + [string][char]0x20AC + [string][char]0x2122, "'")
        $txt = $txt.Replace([string][char]0x00E2 + [string][char]0x20AC + [string][char]0x0153, '"')
        $txt = $txt.Replace([string][char]0x00E2 + [string][char]0x20AC + [string][char]0x009D, '"')
        [System.IO.File]::WriteAllText((Resolve-Path $jsonFile), $txt, [System.Text.UTF8Encoding]::new($false))
        Write-Host "Encoding corrigido com backup: $rel"
    }
}
