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

Patch-File "Elias.gd" @{
    '"You can follow that path to the north up to the city wall."' = '"Você pode seguir por aquele caminho para o norte até a muralha da cidade."'
    '"You can''t miss it, the city wall is almost visible from there!"' = '"Não tem como errar; a muralha da cidade já dá quase para ver de lá!"'
}

Patch-File "ManaTree.gd" @{
    '"Go forward. I will keep you safe."' = '"Siga em frente. Eu vou manter você em segurança."'
    '"Thank you."' = '"Obrigado."'
    '"I could have defended myself just as I defended you, but he would have left, as he just did."' = '"Eu poderia ter me defendido assim como defendi você, mas ele teria ido embora, como acabou de fazer."'
    '"My location is known now and I need an ally against this new threat."' = '"Minha localização agora é conhecida e eu preciso de um aliado contra essa nova ameaça."'
    '"Yes. I am an Uru, or a Mana Tree."' = '"Sim. Eu sou uma Uru, ou uma Árvore de Mana."'
    '"My kind was the first life on our world of Aemil and, until today, I thought I would be the last."' = '"A minha espécie foi a primeira forma de vida no nosso mundo de Aemil e, até hoje, achei que seria a última."'
    '"The person you just fought was after my Kano. You would call it a Mana Seed."' = '"A pessoa que você acabou de enfrentar estava atrás da minha Kano. Você chamaria de Semente de Mana."'
    '"It is an exceptionally rare thing, as it can sprout into a new Uru. It is particularly precious at this time in our history, as I am the last Uru that is left alive."' = '"É algo excepcionalmente raro, pois pode brotar em uma nova Uru. É especialmente preciosa neste momento da nossa história, já que sou a última Uru viva."'
    '"Although I would like to see it, I do not need the Sun''s light to live."' = '"Apesar de querer ver a luz do sol, não preciso dela para viver."'
    '"My roots extend deep into the earth and share in the source of life that empowers all of us: Mana."' = '"Minhas raízes se estendem fundo na terra e compartilham a fonte de vida que fortalece a todos nós: a Mana."'
    '"As long as I can connect to its flow, I am alive."' = '"Enquanto eu puder me conectar ao fluxo dela, estarei viva."'
    '"Many years ago this world was full of Uru like me. Our roots were interconnected and Mana flowed more powerfully than it does now."' = '"Há muitos anos este mundo era cheio de Uru como eu. Nossas raízes eram interligadas e a Mana fluía com mais força do que hoje."'
    '"Mana can behave in unexpected ways."' = '"A Mana pode se comportar de formas inesperadas."'
    '"When it disrupted the lives of people for a time, a belief that it could be harmful developed."' = '"Quando ela atrapalhou a vida das pessoas por um tempo, surgiu a crença de que poderia ser prejudicial."'
    '"This quickly spread to many cultures and it became customary to cut down the Uru to limit the flow of Mana."' = '"Isso se espalhou rápido por várias culturas e virou costume cortar as Uru para limitar o fluxo da Mana."'
    '"When the Uru were threatened, a group of druids that intended to protect us planted a Kano here in this cave."' = '"Quando as Uru foram ameaçadas, um grupo de druidas que queria nos proteger plantou uma Kano aqui nesta caverna."'
    '"Then, they founded an order called Manayir somewhere nearby, to study and use the flow of Mana close to my roots."' = '"Depois, fundaram uma ordem chamada Manayir ali perto, para estudar e usar o fluxo da Mana próximo às minhas raízes."'
    '"I was born here, hidden from the world. Over time the Manayir let their knowledge of my existence fade, even from their own, so that I would remain hidden."' = '"Nasci aqui, escondida do mundo. Com o tempo, os Manayir deixaram o conhecimento da minha existência se apagar, até entre os deles, para que eu continuasse oculta."'
    '"I would ask you to never speak to anyone of my existence."' = '"Eu pediria para você nunca falar a ninguém sobre a minha existência."'
    '"Take the Kano, the Mana Seed."' = '"Pegue a Kano, a Semente de Mana."'
    '"The druid Nina of Tulimshar is someone I know you can trust with it. She is very attuned to the flow of Mana and I have come to know her presence."' = '"A druida Nina de Tulimshar é alguém em quem sei que você pode confiar com isso. Ela é muito sintonizada ao fluxo da Mana e eu já senti a presença dela."'
    '"You should tell the guards inspecting the mines around here that you found great dangers and that it is not safe to access the lower levels."' = '"Você deve avisar os guardas que inspecionam as minas por aqui que encontrou grandes perigos e que não é seguro acessar os níveis inferiores."'
    '"I have no choice but to trust that you will take good decisions."' = '"Não tenho escolha a não ser confiar que você vai tomar boas decisões."'
    '"Whatever you do, it won''t be as bad as what the person you fought here would have done."' = '"Faça o que fizer, não será pior do que o que a pessoa que você enfrentou aqui teria feito."'
    '"Be careful. What you have discovered here today has been hidden for thousands of years."' = '"Tenha cuidado. O que você descobriu hoje está escondido há milhares de anos."'
    '"As chance has dictated, you are now a warden of a powerful Source of Mana."' = '"Como o acaso determinou, agora você é guardião de uma poderosa Fonte de Mana."'
    '"He used to be one of the Manayir. His intentions are different now."' = '"Ele costumava ser um dos Manayir. Agora as intenções dele são outras."'
    '"You should speak to those who belong to his order. They will tell you who he is."' = '"Você deve falar com os membros da ordem dele. Eles vão dizer quem ele é."'
}

Patch-File "Naem.gd" @{
    '"My grandad used to work in this mine. When I was younger he would tell me about it."' = '"Meu avô costumava trabalhar nesta mina. Quando eu era mais novo, ele me contava histórias sobre ela."'
    '"It goes down deep. I wonder how far they want us to go; and I wonder if anything lives down there now."' = '"Vai bem fundo. Quero ver até onde eles querem que a gente vá; e fico me perguntando se ainda vive alguma coisa lá embaixo."'
    '"What do you think?"' = '"O que você acha?"'
    '"I''m not venturing much further if I can help it. Here, I have a spare helmet."' = '"Não vou me arriscar muito mais longe se puder evitar. Toma, tenho um capacete sobrando."'
    '"There''s an artisan in Tulimshar who makes these from palm fibers and a cactus-derived resin. Strong stuff. The quenchiest."' = '"Tem um artesão em Tulimshar que faz esses com fibras de palmeira e uma resina de cacto. Material resistente. Bem refrescante."'
    '"Never mind. Good luck down there!"' = '"Deixa pra lá. Boa sorte lá embaixo!"'
}

Patch-File "Nathan.gd" @{
    '"Hi! I''m Watchman Nathan."' = '"Oi! Eu sou o Vigia Nathan."'
    '"I''m normally guarding the port of Tulimshar, but today I have the honour of GETTING ABSOLUTELY BAKED TO A CRISP OUT HERE."' = '"Normalmente eu fico guardando o porto de Tulimshar, mas hoje tenho a honra de ESTAR VIRANDO TORRADA AQUI FORA."'
    '"Sorry. My bad."' = '"Foi mal. Vacilei."'
    '"The Sun is getting to me."' = '"O sol tá pegando pesado comigo."'
    '"Oh that''s you! Sorry I didn''t recognize you with all of this sand."' = '"Ah, é você! Desculpa não te reconhecer com tanta areia."'
    '"It is indeed! I can see why this place was abandoned."' = '"Pois é! Dá para entender por que este lugar foi abandonado."'
    '"I have sand in my teeth from the storm. I can only imagine what the miners who used to work here went though, walking here every day."' = '"Tô com areia até nos dentes por causa da tempestade. Só imagino o que os mineiros que trabalhavam aqui passaram, andando até aqui todo dia."'
    '"Now those people inside will have to deal with this."' = '"Agora o pessoal lá de dentro vai ter que lidar com isso."'
    '"I just hope I can go back to guarding the port. If they station me here permanently I might just go feed myself to a goblin."' = '"Só espero poder voltar a guardar o porto. Se me deixarem aqui de vez, acho que vou me entregar para um goblin."'
    '"Really? You don''t look like a miner. Where is your pickaxe?"' = '"Sério? Você não tem cara de mineiro. Cadê a sua picareta?"'
    '"Ah, I see."' = '"Ah, entendi."'
    '"Well, sorry for keeping you. It gets boring standing out here all alone."' = '"Bom, desculpa te segurar. Fica meio chato ficar aqui fora sozinho."'
    '"Come on, go inside. They must be waiting for you."' = '"Vai lá, entra. Devem estar te esperando."'
    '"Well, since you''re asking... I could use some extra water!"' = '"Bom, já que você perguntou... Eu aceitaria uma água extra!"'
}
