$backupDir = ".\_backup_ptbr"

function Save-WithBackup {
    param([string]$FilePath, [string]$NewContent)
    if (-not (Test-Path $FilePath)) { return }
    $rel = Resolve-Path -Relative $FilePath
    $destBackup = Join-Path $backupDir $rel
    if (-not (Test-Path $destBackup)) {
        New-Item -ItemType Directory -Force -Path (Split-Path $destBackup) | Out-Null
        Copy-Item -Path $FilePath -Destination $destBackup -Force
    }
    [System.IO.File]::WriteAllText((Resolve-Path $FilePath), $NewContent, [System.Text.UTF8Encoding]::new($false))
    Write-Host "Salvo: $rel"
}

$deathPath = ".\sources\gui\DeathMessages.gd"
if (Test-Path $deathPath) {
    $d = Get-Content -Path $deathPath -Raw -Encoding UTF8
    $deathMap = @{
        '"You are dead."' = '"Você está morto."'
        '"We regret to inform you that your character was killed in battle."' = '"Lamentamos informar que o seu personagem foi morto em batalha."'
        '"You are not that alive anymore."' = '"Você já não está tão vivo assim."'
        '"Game Over!"' = '"Fim de Jogo!"'
        '"Insert coin to continue."' = '"Insira uma ficha para continuar."'
        '"No, kids. Your character did not really die. It... err... went to a better place."' = '"Não, crianças. O seu personagem não morreu de verdade. Ele... hum... foi para um lugar melhor."'
        '"You''ve outlived your usefulness. Mommy now wants you to help with supper."' = '"Você já cumpriu seu papel por aqui. Agora sua mãe quer ajuda com o jantar."'
        '"I guess this did not run too well."' = '"Acho que isso não deu muito certo."'
        '"You are no more."' = '"Você não é mais."'
        '"You have ceased to be."' = '"Você deixou de existir."'
        '"You''ve expired and gone to meet your maker."' = '"Você expirou e foi encontrar o seu criador."'
        '"You''re a stiff."' = '"Você virou estátua."'
        '"Bereft of life, you rest in peace."' = '"Sem vida, você descansa em paz."'
        '"If you weren''t so animated, you''d be pushing up the daisies."' = '"Se você não fosse tão animado, estaria comendo grama pela raiz."'
        '"You''re off the twig."' = '"Você bateu as botas."'
        '"You''ve kicked the bucket."' = '"Você chutou o balde."'
        '"You are an ex-player."' = '"Você virou um ex-jogador."'
        '"Right now, you would just love to be resurrected."' = '"Agora mesmo, você adoraria ser ressuscitado."'
        '"Wait, did I just die?"' = '"Espera, eu acabei de morrer?"'
        '"What just happened?"' = '"O que acabou de acontecer?"'
    }
    foreach ($k in $deathMap.Keys) { $d = $d.Replace($k, $deathMap[$k]) }
    Save-WithBackup $deathPath $d
}

$agreePath = ".\data\db\agreement.json"
if (Test-Path $agreePath) {
    $a = Get-Content -Path $agreePath -Raw -Encoding UTF8
    $agreeMap = @{
        '"Account Policies"' = '"Políticas da Conta"'
        '"By registering for and using any of Source of Mana''s services, including game servers and related platforms, you agree to the following terms. These policies are designed to ensure a safe, respectful, and enjoyable community for everyone.\n"' = '"Ao se cadastrar e utilizar qualquer um dos serviços do Source of Mana, incluindo servidores de jogo e plataformas relacionadas, você concorda com os termos a seguir. Estas políticas foram criadas para garantir uma comunidade segura, respeitosa e agradável para todos.\n"'
        '"Code of Conduct"' = '"Código de Conduta"'
        '"Respect and Cooperation"' = '"Respeito e Cooperação"'
        '"Inclusivity"' = '"Inclusão"'
        '"Responsibility"' = '"Responsabilidade"'
        '"Positive Engagement"' = '"Convivência Positiva"'
        '"Game Rules"' = '"Regras do Jogo"'
        '"No AFK Botting"' = '"Proibido Uso de Bots AFK"'
        '"Language and Names"' = '"Linguagem e Nomes"'
        '"Spam-Free Environment"' = '"Ambiente Livre de Spam"'
        '"Speak English in Public Areas"' = '"Idioma nas Áreas Públicas"'
        '"No Begging"' = '"Proibido Pedir Esmolas"'
        '"No Multiboxing"' = '"Proibido Multiboxing"'
        '"Social Convention"' = '"Diretrizes da Comunidade"'
        '"Privacy and Security"' = '"Privacidade e Segurança"'
        '"Account Protection"' = '"Proteção da Conta"'
        '"Personal Information"' = '"Informações Pessoais"'
        '"Emails for Account Identification"' = '"E-mails para Identificação da Conta"'
        '"Data Collection"' = '"Coleta de Dados"'
        '"Account Termination"' = '"Encerramento da Conta"'
        '"Enforcement and Disclaimers"' = '"Aplicação das Regras e Avisos Legais"'
        '"Ban Policy"' = '"Política de Banimento"'
        '"Rule Changes"' = '"Alterações nas Regras"'
        '"Compliance with Laws"' = '"Conformidade com as Leis"'
        '"Staff Authority"' = '"Autoridade da Equipe"'
    }
    foreach ($k in $agreeMap.Keys) { $a = $a.Replace($k, $agreeMap[$k]) }
    Save-WithBackup $agreePath $a
}
