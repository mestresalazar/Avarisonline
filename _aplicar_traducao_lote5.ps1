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

Patch-File "Gabz.gd" @{
    '"Welcome to the Heart of Candor, where Mana comes to die!"' = '"Bem-vindo ao Coração de Candor, onde a Mana vem morrer!"'
    '"This is the Heart of Candor. It is a cave system that has always contained high concentrations of Kaore."' = '"Este é o Coração de Candor. É um sistema de cavernas que sempre teve altas concentrações de Kaore."'
    '"As Mana flows across Aemil, some of the energy decays and settles in particular areas."' = '"Conforme a Mana flui por Aemil, parte da energia se degrada e se acumula em certas áreas."'
    '"This is one of those areas. A place where Mana stops flowing and becomes Kaore."' = '"Esta é uma dessas áreas. Um lugar onde a Mana para de fluir e vira Kaore."'
    '"The board where we are standing is a catalyst that uses the energy of this cave to summon all sorts of creatures."' = '"A pedra onde estamos é um catalisador que usa a energia desta caverna para invocar todo tipo de criatura."'
    '"They will come in progressive waves and try to wear you down."' = '"Elas virão em ondas progressivas tentando desgastar você."'
    '"If you survive enough waves, the summoning will stop and you will have conquered the Heart of Candor."' = '"Se você sobreviver a ondas suficientes, a invocação para e você terá conquistado o Coração de Candor."'
    '"I never thought about that... I don''t know! I have always been here, I think?"' = '"Nunca parei para pensar nisso... Sei lá! Acho que sempre estive aqui?"'
    '"I am Gabz."' = '"Eu sou Gabz."'
    '"No one really knows. Some say its tunnels lead down to the core of Aemil and that it''s all filled with Kaore."' = '"Ninguém sabe ao certo. Alguns dizem que os túneis vão até o núcleo de Aemil, tudo tomado por Kaore."'
    '"Others think that something about the rock attracts Kaore from all directions."' = '"Outros acham que há algo na rocha que atrai Kaore de todo lado."'
    '"I don''t ask myself too many questions."' = '"Eu não fico me fazendo perguntas demais."'
    '"Luckily for you, I hold the power of life and death in this place!"' = '"Ainda bem para você que eu controlo a vida e a morte por aqui!"'
    '"When you perish in this cave, I will use your Zielite Amulet to have your living essence restored at a Soul Menhir."' = '"Quando você morrer nesta caverna, vou usar seu Amuleto de Zielita para restaurar sua essência vital em um Menir da Alma."'
    '"If I didn''t save you, I''d quickly run out of pawns to play with."' = '"Se eu não te salvasse, logo ficaria sem peças para brincar."'
    '"A high concentration of Mana could perhaps change the balance of energies."' = '"Uma alta concentração de Mana talvez pudesse mudar o equilíbrio das energias."'
    '"But I am here to keep the Kaore at bay, so why not let me enjoy it?"' = '"Mas estou aqui para conter o Kaore, então por que não aproveitar isso?"'
    '"Kaore can turn creatures hostile and, over time, undead."' = '"O Kaore pode deixar criaturas hostis e, com o tempo, transformá-las em mortos-vivos."'
    '"It powers them to act against living creatures and their connection to Mana."' = '"Isso dá força para elas agirem contra seres vivos e sua ligação com a Mana."'
    '"You might feel it too if you stay here too long."' = '"Você também pode sentir isso se ficar aqui por tempo demais."'
    '"The fight has already begun. You can''t start another one now."' = '"A luta já começou. Não dá para iniciar outra agora."'
    '"You''ll need to bring me 5 apples as a tribute before we begin."' = '"Você vai precisar me trazer 5 maçãs como tributo antes de começarmos."'
    '"You''re not strong enough for this fight. Come back when you''ve reached level %d." % playerLevelRequirement' = '"Você ainda não é forte o bastante para essa luta. Volte quando alcançar o nível %d." % playerLevelRequirement'
}

Patch-File "Barber.gd" @{
    '"Would you like to change your hair style or color today?"' = '"Quer mudar o penteado ou a cor do cabelo hoje?"'
}

Patch-File "DryWell.gd" @{
    '"You lower the bucket but it comes back up empty."' = '"Você desce o balde, mas ele volta vazio."'
    '"This well has run dry."' = '"Este poço secou."'
}

Patch-File "Well.gd" @{
    '"You would need a bottle to draw water from this well."' = '"Você precisa de uma garrafa para tirar água deste poço."'
    '"You don''t have any available space on your inventory."' = '"Você não tem espaço livre no inventário."'
    '"Hold still while your bottle is filling..."' = '"Fique parado enquanto a garrafa enche..."'
    '"Your bottle is now filled with fresh water. You have another empty bottle."' = '"Sua garrafa agora está cheia de água fresca. Você tem outra garrafa vazia."'
    '"Your bottle is now filled with fresh water."' = '"Sua garrafa agora está cheia de água fresca."'
}

Patch-File "Nard.gd" @{
    '"You want to keep sailing?"' = '"Quer continuar navegando?"'
    '"Take the helm on the upper deck. Me and the crew will handle the sails."' = '"Assuma o leme no convés superior. Eu e a tripulação cuidamos das velas."'
}

Patch-File "Peter.gd" @{
    '"You''re too young to wander around here, finish school first then we''ll talk."' = '"Você é novo demais para ficar andando por aqui; termine os estudos primeiro e depois a gente conversa."'
    '"What are you doing up here? The job''s below deck. Move it!"' = '"O que você está fazendo aqui em cima? O serviço é no porão. Mexa-se!"'
    '"Aye? Make it quick, I''m busy."' = '"Sim? Seja rápido, estou ocupado."'
    '"Something''s been chewing through our stores in the hold. I bet it''s again some Rattos... I need someone to deal with them."' = '"Tem alguma coisa roendo nossos mantimentos no porão. Aposto que são os Rattos de novo... Preciso de alguém para dar um jeito neles."'
    '"Here''s the job."' = '"Aqui está o serviço."'
    '"Back again? Good. That hold hasn''t cleaned itself."' = '"Voltou? Ótimo. O porão não vai se limpar sozinho."'
    '"Rattos found something to sink their teeth into. Clear them out and you''ll be paid for it."' = '"Os Rattos acharam coisa boa para roer. Limpe o local e você recebe pelo serviço."'
    '"I found a new nest, there are more of them down there now, and bolder too. Pay''s better this time."' = '"Achei um ninho novo; agora tem mais deles lá embaixo e estão mais atrevidos. Desta vez o pagamento é melhor."'
    '"Forget the rattos. We''ve got bats down there now. Bats, can you believe that?"' = '"Esqueça os rattos. Agora tem morcegos lá embaixo. Morcegos, dá para acreditar?"'
    '"Close the door fast after you, the air there is quite nauseating."' = '"Feche a porta rápido depois de passar; o ar lá é bem enjoativo."'
    '"You again? Good. Rattos don''t know when to quit, they''re back."' = '"Você de novo? Beleza. Os Rattos não sabem parar, voltaram."'
    '"Same as always. Go down, clear them out, come up for your coin."' = '"Como sempre. Desça, limpe o porão e suba para pegar suas moedas."'
    '"You again? Hold is quiet today, I won''t need your help you can move on."' = '"Você de novo? O porão está tranquilo hoje; não vou precisar de ajuda, pode seguir em frente."'
}

Patch-File "Bicies.gd" @{
    '"Praise Splatyna, the mighty Slime Queen!"' = '"Salve Splatyna, a poderosa Rainha Slime!"'
    '"You, there! Do you come to offer gold to our viscous lady?"' = '"Você aí! Veio oferecer ouro à nossa soberana viscosa?"'
}
