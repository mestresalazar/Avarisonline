$backupDir = ".\_backup_ptbr"

function Patch-File {
    param([string]$FilePath, [hashtable]$Replacements)
    $matches = Get-ChildItem -Path ".\sources\scripts" -Recurse -Filter $FilePath -ErrorAction SilentlyContinue
    foreach ($item in $matches) {
        $rel = Resolve-Path -Relative $item.FullName
        $destBackup = Join-Path $backupDir $rel
        if (-not (Test-Path $destBackup)) {
            New-Item -ItemType Directory -Force -Path (Split-Path $destBackup) | Out-Null
            Copy-Item -Path $item.FullName -Destination $destBackup -Force
        }
        $c = Get-Content -Path $item.FullName -Raw -Encoding UTF8
        foreach ($k in $Replacements.Keys) {
            $c = $c.Replace($k, $Replacements[$k])
        }
        [System.IO.File]::WriteAllText($item.FullName, $c, [System.Text.UTF8Encoding]::new($false))
        Write-Host "Salvo: $rel"
    }
}

Patch-File "Nathan.gd" @{
    '"There''s a well here, but it''s been dry for a long time."' = '"Tem um poço aqui, mas já secou faz tempo."'
    '"I''m going to be honest with you. It''s not even for drinking. I have that with me."' = '"Vou ser sincero com você. Nem é para beber. Isso eu já tenho comigo."'
    '"I just want to pour it on my face so I feel less cooked by this heat."' = '"Só quero jogar no rosto para ver se sinto menos esse calor infernal."'
    '"Is that a silly request?"' = '"É um pedido bobo?"'
    '"Oh... I understand. No problem. Forget I even asked."' = '"Ah... entendi. Sem problemas. Esquece que eu perguntei."'
    '"I guess this is why they put me out here... I must be so annoying."' = '"Acho que é por isso que me colocaram aqui fora... Eu devo ser muito chato."'
    '"I knew you''d understand. Hydration is important! I''ll be waiting for you, friend."' = '"Eu sabia que você ia entender. Hidratação é importante! Vou ficar te esperando, amigo."'
    '"Not that I can go anywhere, even if I wanted to..."' = '"Não que eu possa ir a lugar nenhum, mesmo se quisesse..."'
    '"Did you manage to find a bottle of water?"' = '"Conseguiu achar uma garrafa de água?"'
    '"Thank you, friend! It''s good to have some relief, finally!"' = '"Valeu, amigo! Bom ter um alívio, finalmente!"'
    '"That was exactly what I needed. You have no idea."' = '"Era exatamente disso que eu precisava. Você não tem ideia."'
    '"Now I just need someone to bring me another one..."' = '"Agora só falta alguém me trazer mais uma..."'
}

Patch-File "Nickos.gd" @{
    '"Help."' = '"Socorro."'
    '"Who are you? Please, I need your help!"' = '"Quem é você? Por favor, preciso da sua ajuda!"'
    '"Oh. I thought that he would leave me to die."' = '"Ah. Achei que ele ia me deixar morrer."'
    '"He seemed to really not care what would happen to me down here when he sent me out alone."' = '"Ele parecia não ligar nenhum pouco para o que ia acontecer comigo aqui embaixo quando me mandou sozinho."'
    '"I was attacked by... Someone?"' = '"Eu fui atacado por... Alguém?"'
    '"I didn''t expect to find anyone down here, but there was a strange man wearing a dark robe."' = '"Não esperava encontrar ninguém aqui embaixo, mas tinha um homem estranho usando um manto escuro."'
    '"He seemed to be inspecting the walls of the cave. I tried talking to him, but he immediately attacked me without saying anything."' = '"Ele parecia estar inspecionando as paredes da caverna. Tentei falar com ele, mas ele me atacou na hora sem dizer nada."'
    '"I will be. I need to catch my breath."' = '"Eu vou ficar. Preciso recuperar o fôlego."'
    '"Do you have anything on you that could help?"' = '"Você tem alguma coisa aí que possa ajudar?"'
    '"Thank you! I feel much better. I''ll rest here for a bit and then make my way out of this place."' = '"Obrigado! Estou me sentindo bem melhor. Vou descansar um pouco aqui e depois sair deste lugar."'
    '"Thanks for saving me! I was worried that the man would come back to finish me."' = '"Valeu por me salvar! Eu estava com medo de o homem voltar para me acabar."'
    '"That''s fine. I will just need to rest here a bit and then I''ll be able to make my way out of this place."' = '"Tudo bem. Só vou precisar descansar um pouco aqui e depois já consigo sair deste lugar."'
    '"I''m glad you found me. I was worried that the man would come back to finish me."' = '"Que bom que você me achou. Eu estava com medo de o homem voltar para me acabar."'
    '"He walked away following this corridor. The last time I heard him was below this ledge."' = '"Ele foi embora seguindo este corredor. A última vez que ouvi foi abaixo desta saliência."'
    '"It sounded like he was walking in water. Then I heard crumbling rocks."' = '"Parecia que ele estava andando na água. Depois ouvi pedras desmoronando."'
    '"The next time I heard something it turned out to be you walking towards me."' = '"A próxima vez que ouvi barulho acabou sendo você vindo na minha direção."'
    '"There must be a crack in the walls somewhere below this ledge. That''s where he disappeared."' = '"Deve haver uma fenda nas paredes em algum lugar abaixo desta saliência. Foi lá que ele sumiu."'
}

Patch-File "Ryan.gd" @{
    '"Who are you?"' = '"Quem é você?"'
    '"He sent YOU? I told that sand brained idiot to send NEW RECRUITS."' = '"Ele mandou VOCÊ? Eu falei para aquele cabeça de areia mandar RECRUTAS NOVOS."'
    '"Not some random desert wanderer."' = '"Não um andarilho qualquer do deserto."'
    '"You''ll probably be running away at the first sight of a scorpion, won''t you?"' = '"Provavelmente vai sair correndo na primeira vez que vir um escorpião, né?"'
    '"Right... whatever. Stop talking."' = '"Tá... tanto faz. Para de falar."'
    '"Your voice is annoying. The last thing I need is to hear it echo through this cave."' = '"Sua voz é irritante. A última coisa que eu preciso é ouvir isso ecoando nesta caverna."'
    '"As you can see I already have some sorry beggars here who are desperate enough to dig through the dirt and see if there''s any valuable metals left in this miserable place."' = '"Como você pode ver, já tenho uns coitados aqui desesperados o bastante para cavar na terra e ver se sobrou algum metal valioso neste lugar miserável."'
    '"I''m getting to it!"' = '"Já vou falar!"'
    '"I have sent one of these idiots to scout ahead, but it seems that he got lost."' = '"Mandei um desses idiotas fazer o reconhecimento na frente, mas parece que ele se perdeu."'
    '"His name is Nickos. He hasn''t been back for a while."' = '"O nome dele é Nickos. Já faz um tempo que não volta."'
    '"Look for him."' = '"Procure por ele."'
    '"Bring him back if he''s alive. If he''s dead, then you will probably die as well and we will know there''s danger down there."' = '"Traga ele de volta se estiver vivo. Se estiver morto, provavelmente você também vai morrer e a gente vai saber que tem perigo lá embaixo."'
    '"How does that sound?"' = '"O que você acha?"'
    '"Good. I wasn''t going to give you a choice anyway."' = '"Ótimo. Eu não ia te dar escolha mesmo."'
    '"Go! Don''t wait for me to kiss you goodbye."' = '"Vai logo! Não fica esperando beijo de despedida."'
    '"You''re still alive."' = '"Você ainda tá vivo."'
}
