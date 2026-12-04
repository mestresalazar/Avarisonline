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

Patch-File "Mauro.gd" @{
    '"Good luck out there, I''d still recommend for you to not go there all alone."' = '"Boa sorte por lá; ainda assim, recomendo não ir sozinho."'
    '"If you could find someone else to help, I''m sure it would be easier to fight back the snakes and collect more water."' = '"Se você conseguir alguém para ajudar, com certeza vai ser mais fácil enfrentar as cobras e pegar mais água."'
}

Patch-File "Pachua.gd" @{
    '"For generations my tribe has been crafting special clothes out of different materials."' = '"Por gerações, minha tribo fabrica roupas especiais com diferentes materiais."'
    '"Maybe if you bring me the right ones I could make something for you."' = '"Talvez, se você trouxer os materiais certos, eu possa fazer algo para você."'
    '"I don''t have all my tools here, let me think... Does a pair of jean chaps interest you?"' = '"Não tenho todas as minhas ferramentas aqui, deixe-me pensar... Uma perneira jeans interessa a você?"'
    '"For that I would need a regular Jeans Shorts and about 10 Snake Skins as those tends to tear when we manipulate them."' = '"Para isso, eu precisaria de um Shorts Jeans comum e umas 10 Peles de Cobra, porque costumam rasgar ao manusear."'
    '"Do we have a deal?"' = '"Fechado?"'
    '"Oh dear, it seems you don''t have any jeans shorts."' = '"Puxa, parece que você não tem nenhum shorts jeans."'
    '"Oh dear, it seems you don''t have enough snake skins."' = '"Puxa, parece que você não tem peles de cobra suficientes."'
    '"Here you are!"' = '"Aqui está!"'
    '"Come back any time."' = '"Volte quando quiser."'
    '"We are living in the desert cliff, west from here. The road is not open to outsiders."' = '"Vivemos no penhasco do deserto, a oeste daqui. A estrada não é aberta para forasteiros."'
    '"I come out here to trade. That is as far as most strangers get."' = '"Venho até aqui para negociar. É até onde a maioria dos forasteiros chega."'
    '"The kingdom pulled out of this land a long time ago. Said it was not worth keeping."' = '"O reino abandonou estas terras há muito tempo. Disseram que não valia a pena manter."'
    '"My people were here before them and we are still here today. We trade with Tulimshar when we need to but otherwise we prefer to keep our distances."' = '"Meu povo já estava aqui antes deles e continua aqui até hoje. Negociamos com Tulimshar quando precisamos, mas fora isso preferimos manter distância."'
    '"Alright, but you won''t get a better deal anywhere else!"' = '"Tudo bem, mas você não vai achar negócio melhor em lugar nenhum!"'
}

Patch-File "WaterPond.gd" @{
    '"You dip the jug into the pond. Hold still for a few seconds while it fills..."' = '"Você mergulha o jarro no lago. Fique parado por alguns segundos enquanto ele enche..."'
}

Patch-File "WaterPondFilthy.gd" @{
    '"This water is filthy! You do not think this is the pond Mauro had in mind."' = '"Esta água está imunda! Você não acha que este é o lago que Mauro tinha em mente."'
}

Patch-File "Hommer.gd" @{
    '"Welcome to Manayir."' = '"Bem-vindo a Manayir."'
    '"We are Makutu. An order of druids gathered to research, teach and protect the order of Mana in our world."' = '"Somos os Makutu. Uma ordem de druidas reunida para pesquisar, ensinar e proteger a ordem da Mana em nosso mundo."'
    '"Long ago we were spread across the region, each of us tending to Uru that grew nearby. That time is behind us now."' = '"Há muito tempo estávamos espalhados pela região, cada um cuidando de uma Uru que crescia por perto. Esse tempo já ficou para trás."'
    '"We also had a presence in Tulimshar for a long time. Tried to keep Mana from being made into a matter of politics. That time is also behind us."' = '"Também tivemos presença em Tulimshar por muito tempo. Tentamos impedir que a Mana virasse questão política. Esse tempo também já passou."'
    '"Now we preserve what we still know and continue our studies."' = '"Agora preservamos o que ainda sabemos e continuamos nossos estudos."'
    '"The Uru, or Mana Trees as they are also known, were the pillars of Mana in our world."' = '"As Uru, ou Árvores de Mana como também são conhecidas, eram os pilares da Mana no nosso mundo."'
    '"They connected all living things through the flow of Mana. Each one kept the land around it alive and prevented Mana from decaying into Kaore."' = '"Elas conectavam todos os seres vivos pelo fluxo da Mana. Cada uma mantinha a terra ao redor viva e impedia que a Mana se degradasse em Kaore."'
    '"When people came to fear Mana, they cut them down. It spread fast. The Aukati gave it a doctrine and a purpose, and before long there were none left."' = '"Quando as pessoas passaram a temer a Mana, cortaram as árvores. Isso se espalhou rápido. Os Aukati deram a isso uma doutrina e um propósito, e em pouco tempo não sobrou nenhuma."'
    '"We were their guardians. We failed at that."' = '"Éramos os guardiões delas. Falhamos nisso."'
    '"What remains of our purpose is keeping the knowledge of what they were. We study the flows and traces of Mana they left behind. We wait."' = '"O que resta do nosso propósito é guardar o conhecimento do que elas foram. Estudamos os fluxos e vestígios de Mana que deixaram para trás. E esperamos."'
    '"You carry something."' = '"Você carrega algo."'
    '"A Kano, a Mana Seed."' = '"Uma Kano, uma Semente de Mana."'
    '"I have only read about these, we all have. I never thought we would see one again."' = '"Eu só tinha lido sobre isso, todos nós tínhamos. Nunca achei que veríamos uma de novo."'
    '"Good, she knew it was the right choice."' = '"Bom, ela sabia que era a escolha certa."'
    '"But before everything I should tell you something."' = '"Mas antes de tudo, preciso te dizer uma coisa."'
    '"The road ends here, for now."' = '"O caminho termina aqui, por enquanto."'
    '"The people who built this world are still working on what comes next. You have caught up to them."' = '"O pessoal que construiu este mundo ainda está trabalhando no que vem a seguir. Você alcançou o ponto atual deles."'
    '"Congratulation for getting this far and thank you for being part of this journey with us!"' = '"Parabéns por chegar até aqui e obrigado por fazer parte desta jornada com a gente!"'
    '"Stay as long as you like and please do come visit us and come say hi on our Discord."' = '"Fique o tempo que quiser e venha nos visitar e dar um oi no nosso Discord."'
    '"Until then, Manayir and the Tonori region is yours to continue to explore."' = '"Até lá, Manayir e a região de Tonori são suas para continuar explorando."'
}

Patch-File "Dausen.gd" @{
    '"You''re the one Ekinu is sending down there?"' = '"É você que Ekinu está mandando lá para baixo?"'
    '"I won''t lie to you, he probably thinks you won''t make it back..."' = '"Não vou mentir para você; ele provavelmente acha que você não volta..."'
    '"Head south-east of here. The entrance to the mine will be next to an old well."' = '"Siga para sudeste daqui. A entrada da mina fica ao lado de um poço antigo."'
    '"If you find yourself crossing outside of this valley, you''ll know it''s the wrong direction."' = '"Se você acabar saindo deste vale, já sabe que está no caminho errado."'
    '"Look for Watchman Nathan, he should be the one stationed at the mine''s entrance."' = '"Procure o Vigia Nathan; ele deve estar postado na entrada da mina."'
    '"Good luck."' = '"Boa sorte."'
}

Patch-File "DeepLevelEntrance.gd" @{
    '"I don''t feel the same dark presence that I felt with the first one who came through here. Please come forward."' = '"Não sinto a mesma presença sombria que senti com o primeiro que passou por aqui. Por favor, aproxime-se."'
    '"For the first time in thousands of years, I will be needing someone''s help."' = '"Pela primeira vez em milhares de anos, vou precisar da ajuda de alguém."'
}

Patch-File "Elias.gd" @{
    '"If you follow the western pass right there you''ll leave Tulimshar Valley and venture into the Zuni Mesas."' = '"Se você seguir pela passagem a oeste ali, vai sair do Vale de Tulimshar e entrar nas Mesas de Zuni."'
    '"Do you know where you''re going?"' = '"Você sabe para onde está indo?"'
    '"If you follow this road you will be walking further away from the Sandstorm Mines."' = '"Se seguir por esta estrada, vai se afastar cada vez mais das Minas da Tempestade de Areia."'
    '"You should head back west and aim for the southern side of this valley."' = '"Você deve voltar para oeste e mirar no lado sul deste vale."'
}
