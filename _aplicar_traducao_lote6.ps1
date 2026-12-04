$backupDir = ".\_backup_ptbr"
$apo = [string][char]0x2019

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

Patch-File "Bicies.gd" @{
    ('"You still haven' + $apo + 't offered any riches to Splatyna?"') = '"Você ainda não ofereceu nenhuma riqueza à Splatyna?"'
    '"Go into her cave, find her followers, and give her the gold!"' = '"Entre na caverna dela, encontre os seguidores e dê o ouro a ela!"'
    '"The three loyal ones hold the keys, remember that!"' = '"Os três mais leais guardam as chaves, lembre-se disso!"'
    '"Wait... I heard something. A scream!"' = '"Espera... Eu ouvi alguma coisa. Um grito!"'
    '"Did something happen to Splatyna?! What have you done?"' = '"Aconteceu alguma coisa com a Splatyna?! O que você fez?"'
    '"Good, good! I will be here making sure the Queen is happy."' = '"Ótimo, ótimo! Vou ficar aqui garantindo que a Rainha continue feliz."'
    ('"Gone?! No, no! You' + $apo + 're lying! Splatyna can' + $apo + 't die!"') = '"Se foi?! Não, não! Você está mentindo! Splatyna não pode morrer!"'
    '"Just... go, before I lose my mind!"' = '"Só... vá embora, antes que eu perca a cabeça!"'
    '"Splatyna is not like the other slimes. She''s powerful! She''s been blessed by Kaore!"' = '"Splatyna não é como os outros slimes. Ela é poderosa! Foi abençoada pelo Kaore!"'
    '"She was once a great queen. Her soul was banished and found its way here. Now she can be a great queen again!"' = '"Ela já foi uma grande rainha. A alma dela foi banida e veio parar aqui. Agora ela pode voltar a ser uma grande rainha!"'
    '"My queen loves gold. It makes her new form so pretty! She likes it better that way."' = '"Minha rainha ama ouro. Isso deixa a nova forma dela bem bonita! Ela prefere assim."'
    '"We must give her the gold she demands. If we anger her, she will consume us all!"' = '"Precisamos dar o ouro que ela exige. Se a deixarmos irritada, ela vai devorar todos nós!"'
    '"This is Splatyna''s Golden Kingdom! It was once just a cave, but my queen now rules here."' = '"Este é o Reino Dourado de Splatyna! Antes era só uma caverna, mas agora a minha rainha governa aqui."'
    '"The slimes here are loyal to Splatyna. They guard her and her immense treasures."' = '"Os slimes daqui são fiéis à Splatyna. Eles protegem ela e seus tesouros imensos."'
    '"Three of them are special, real loyal ones. They have the keys to her chamber, but they won''t just hand them over. You''ll have to earn them!"' = '"Três deles são especiais, realmente leais. Eles têm as chaves da câmara dela, mas não vão entregá-las assim de graça. Você vai ter que merecer!"'
    '"But don''t worry. If you bring enough gold, maybe Splatyna will let you through..."' = '"Mas não se preocupe. Se trouxer ouro suficiente, talvez a Splatyna deixe você passar..."'
    '"Very well, take this gold and offer it to Splatyna. She will judge your worth."' = '"Muito bem, pegue este ouro e ofereça à Splatyna. Ela vai avaliar o seu valor."'
}

Patch-File "Locks.gd" @{
    '"You notice three different key locks, what would you like to do?"' = '"Você vê três fechaduras diferentes; o que deseja fazer?"'
}

for ($i = 1; $i -le 5; $i++) {
    Patch-File "Clue$i.gd" @{
        ('"Clue ' + $i + '"') = ('"Pista ' + $i + '"')
        ('"You find a key hidden beneath the clue ' + $i + '."') = ('"Você encontra uma chave escondida embaixo da pista ' + $i + '."')
    }
}

Patch-File "Mauro.gd" @{
    '"My water is all gone! I don''t know how I will get back to Tulimshar now."' = '"Minha água acabou! Não sei como vou voltar para Tulimshar agora."'
    '"A few days ago I decided to confront the desert and explore this area."' = '"Há alguns dias decidi encarar o deserto e explorar esta região."'
    '"The cave here has an underground pond of very fresh and pure water."' = '"A caverna daqui tem um lago subterrâneo de água bem fresca e pura."'
    '"People used to come here to collect water, but a few years ago the place became infested with snakes."' = '"O pessoal costumava vir buscar água aqui, mas há alguns anos o lugar ficou infestado de cobras."'
    '"I thought I could fight the snakes back, but I did not expect to find this many!"' = '"Achei que conseguiria afastar as cobras, mas não esperava encontrar tantas assim!"'
    '"I tried to reach the pond but the snakes keep attacking and I spill all the water that I collect."' = '"Tentei chegar ao lago, mas as cobras não param de atacar e eu acabo derramando toda a água que pego."'
    '"Do you think you could give it a try? I am so tired. I will need at least one full jug to journey back to the city."' = '"Você acha que pode tentar? Estou exausto. Vou precisar de pelo menos um jarro cheio para voltar até a cidade."'
    '"These are not venomous snakes, but they are aggressive and there are so many..."' = '"Não são cobras venenosas, mas são agressivas e há muitas delas..."'
    '"The pond is deep inside the cave. The best way to find it is to get lost, you''ll see it eventually."' = '"O lago fica bem no fundo da caverna. O melhor jeito de achar é se embrenhar e ir andando; uma hora você encontra."'
    '"Fill my jug if you find it and bring it back here."' = '"Encha meu jarro se encontrar e traga de volta aqui."'
    '"But watch out, you will lose some water along the way if one of those snakes bites you!"' = '"Mas tome cuidado: você vai perder um pouco de água no caminho se alguma cobra te morder!"'
    '"You made it! And with the water!"' = '"Você conseguiu! E com a água!"'
    '"Here, take this. It''s all I have left."' = '"Tome isto aqui. É tudo o que me restou."'
    '"I will go back to Tulimshar now, this area is way too dangerous."' = '"Vou voltar para Tulimshar agora; esta região é perigosa demais."'
    '"We will keep relying on the much safer wells inside the city. I guess this water belongs to the snakes now."' = '"Vamos continuar usando os poços da cidade, que são bem mais seguros. Acho que essa água agora é das cobras."'
    '"Thank you for getting me that water. Maybe now I can relax a bit and take my time on the way back."' = '"Obrigado por pegar essa água para mim. Talvez agora eu possa descansar um pouco e voltar com calma."'
    '"These days in the desert were my happiest but I think it''s time for me to go back to civilization now."' = '"Esses dias no deserto foram os mais felizes da minha vida, mas acho que já é hora de voltar para a civilização."'
    '"I understand. Come back if you change your mind."' = '"Tudo bem, eu entendo. Volte se mudar de ideia."'
    '"Here is the jug. The water source is deep inside the cave."' = '"Aqui está o jarro. A fonte de água fica bem no fundo da caverna."'
    '"Here is an important tip for you: to find it, I remember I first went north then east..."' = '"Aqui vai uma dica importante: para achar, lembro que fui primeiro para o norte e depois para o leste..."'
    '"Then south? Or maybe I went further to the east then north again..."' = '"Depois para o sul? Ou será que fui mais para o leste e depois para o norte de novo..."'
    '"Truth be told, all I remember are the snakes and their sharp bites. Thankfully this kind doesn''t have venom."' = '"Para falar a verdade, só lembro das cobras e das mordidas afiadas delas. Ainda bem que esse tipo não tem veneno."'
}
