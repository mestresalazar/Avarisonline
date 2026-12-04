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

Patch-File "Ryan.gd" @{
    '"I was starting to think you''d gotten lost too. What happened down there?"' = '"Já estava achando que você tinha se perdido também. O que aconteceu lá embaixo?"'
    '"Flooded?"' = '"Alagado?"'
    '"I wonder where the water came from."' = '"Queria saber de onde veio essa água."'
    '"There is a well just outside of here, maybe there was underground water nearby."' = '"Tem um poço logo aqui fora; talvez houvesse água subterrânea por perto."'
    '"We should not mess with flooded caves. The tunnels could collapse and trap us all inside. I''ll report back that the mine is too far gone."' = '"Não devemos mexer com cavernas alagadas. Os túneis podem desabar e prender todo mundo lá dentro. Vou reportar que a mina já era."'
    '"Fire-breathing? I have never seen that before."' = '"Cuspidor de fogo? Nunca vi nada parecido."'
    '"I''ve seen scorpions down there big enough to swallow a man whole. I guess it wouldn''t be so unthinkable for them to breathe fire."' = '"Já vi escorpiões lá embaixo grandes o bastante para engolir um homem inteiro. Acho que não é tão impossível soltarem fogo."'
    '"Maybe we should avoid this place. It doesn''t seem like we''ll find much of use anyway."' = '"Talvez seja melhor evitar este lugar. Parece que não vamos achar muita coisa útil mesmo."'
    '"G...goblins? Are... are you sure?"' = '"G... goblins? Você... tem certeza?"'
    '"I''m... I''m not scared! If that''s what you were wondering. I AM NOT SCARED OF GOBLINS!"' = '"Eu... eu não tô com medo! Só para você saber. EU NÃO TENHO MEDO DE GOBLINS!"'
    '"You know what? We should just leave this place. Yes, let''s just go."' = '"Quer saber? A gente devia ir embora deste lugar. Sim, vamos logo."'
    '"It''s way too dangerous down here. It''s not worth the risk just to look for forgotten ores."' = '"É perigoso demais aqui embaixo. Não vale o risco só para procurar minérios esquecidos."'
    '"A tree. A magical tree. A magical TALKING tree."' = '"Uma árvore. Uma árvore mágica. Uma árvore mágica que FALA."'
    '"What''s next, you''ll tell me the scorpions were breathing fire? Did a goblin sing you a song?"' = '"Qual é a próxima, vai dizer que os escorpiões estavam cuspindo fogo? Algum goblin cantou uma música pra você?"'
    '"You''ve lost your mind. Whatever happened down there made you stupid!"' = '"Você perdeu a cabeça. O que quer que tenha acontecido lá embaixo te deixou maluco!"'
    '"Maybe this is one of those haunted caves. I''m starting to think we shouldn''t go down at all."' = '"Talvez seja uma dessas cavernas assombradas. Estou começando a achar que nem deveríamos descer."'
    '"Speaking of which. What about Nickos? Did you find him?"' = '"Falando nisso... E o Nickos? Você achou ele?"'
    '"No surprise, I''ve seen him get scared by at the sight of a maggot walking towards him."' = '"Sem surpresa nenhuma; já vi ele se assustar só de ver uma larva andando na direção dele."'
    '"He''d better not waste my time up here and get back quickly, or I may just leave him."' = '"É bom ele não me fazer perder tempo aqui em cima e voltar logo, senão eu deixo ele pra trás."'
    '"..."' = '"..."'
    '"Right."' = '"Certo."'
    '"He knew the risks. Everyone who does this job knows that."' = '"Ele sabia dos riscos. Todo mundo que faz esse trabalho sabe disso."'
    '"We''re not going to get his body. Don''t even suggest it."' = '"Não vamos buscar o corpo dele. Nem sugira isso."'
    '"If I lose anyone else I''ll never be allowed to lead anyone outside the city walls again."' = '"Se eu perder mais alguém, nunca mais vão deixar eu liderar ninguém fora das muralhas da cidade."'
    '"His pay was his own to collect. Consider it yours for the report."' = '"O pagamento era dele para buscar. Considere seu pelo relatório."'
    '"At least now I''m sure we won''t be going down there. First person I send died. Not a good sign."' = '"Pelo menos agora tenho certeza de que não vamos descer lá. A primeira pessoa que eu mando morreu. Não é um bom sinal."'
}

Patch-File "Sawyl.gd" @{
    '"If you follow this road the the east you''ll be leaving the Tulimshar Valley and heading towards the Manayir Coast."' = '"Se seguir por esta estrada para o leste, você vai sair do Vale de Tulimshar e ir em direção à Costa de Manayir."'
    '"Are you lost?"' = '"Você está perdido?"'
    '"You''ll find them directly south of here."' = '"Você vai encontrá-las bem ao sul daqui."'
    '"They''ve been abandonded for a long time, but I just saw a group of people heading in that direction earlier."' = '"Estão abandonadas faz tempo, mas vi um grupo de pessoas indo para aquele lado há pouco."'
    '"Looked like Tulimshar folks. I wonder what they''re up to..."' = '"Pareciam ser gente de Tulimshar. Fico me perguntando o que estão aprontando..."'
    '"Tulimshar Valley is a low-lying protected area where the city of Tulimshar hides from the open Tonori Desert."' = '"O Vale de Tulimshar é uma área baixa e protegida onde a cidade de Tulimshar se esconde do deserto aberto de Tonori."'
    '"The city walls close off the city between the valley and the open sea."' = '"As muralhas fecham a cidade entre o vale e o mar aberto."'
    '"Apart from the sand storm that blows through the valley, this area is relatively safe compared to farther parts of Tonori where all sorts of dangers hide among the hot sands."' = '"Tirando a tempestade de areia que sopra pelo vale, esta área é relativamente segura em comparação às partes mais distantes de Tonori, onde todo tipo de perigo se esconde nas areias quentes."'
    '"It''s a quiet area of Tonori close to the sea. It probably has the mildest climate out of any area in this desert."' = '"É uma área tranquila de Tonori perto do mar. Provavelmente tem o clima mais ameno de qualquer parte deste deserto."'
    '"The most notable feature is the peninsula that extends from the beach."' = '"O destaque principal é a península que se estende da praia."'
    '"We call it Nawah in our language. It''s where the Manayir Order makes their home."' = '"Na nossa língua chamamos de Nawah. É onde a Ordem Manayir tem seu lar."'
    '"They are a powerful organisation of wise mages and experts of Mana. They have been around for a very long time, almost as long as my people."' = '"São uma organização poderosa de magos sábios e especialistas em Mana. Existem há muitíssimo tempo, quase tanto quanto o meu povo."'
    '"Our old tales talk of how they used to rule Tulimshar in ancient times. Now they mostly keep to themselves."' = '"Nossos contos antigos falam de como costumavam governar Tulimshar na antiguidade. Hoje em dia, ficam mais na deles."'
    '"We trade with them occasionally and we have always shared our knowledge and admiration of The Spirit - Mana - with them."' = '"Negociamos com eles de vez em quando e sempre compartilhamos com eles o nosso conhecimento e admiração pelo Espírito — a Mana."'
}

Patch-File "Sema.gd" @{
    '"This place doesn''t feel right."' = '"Este lugar não parece certo."'
    '"It has an eerie feel to it. Maybe it''s just because it was abandoned for so long?"' = '"Tem um clima esquisito aqui. Talvez seja só por estar abandonado há tanto tempo?"'
    '"Or maybe it''s why it was abandoned in the first place..."' = '"Ou talvez seja o motivo de terem abandonado isso aqui desde o começo..."'
    '"I heard some noises coming from further below. I really don''t want to go there..."' = '"Ouvi uns barulhos vindo mais de baixo. Eu realmente não quero ir para lá..."'
}

Patch-File "Xakelbael.gd" @{
    '"You are stronger than I thought."' = '"Você é mais forte do que eu imaginava."'
    '"We will meet again..."' = '"Nós vamos nos encontrar de novo..."'
    '"I came here for the Kano. I did not expect to find a living Uru hiding in the dark. How does it survive?"' = '"Vim aqui pela Kano. Não esperava encontrar uma Uru viva escondida no escuro. Como ela sobrevive?"'
    '"Is it the last one or are there more?"' = '"É a última ou existem outras?"'
    '"This is a bad time for you Tulimshar folk to intrude on this place."' = '"Essa é uma má hora para vocês, gente de Tulimshar, invadirem este lugar."'
}
