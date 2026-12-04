extends NpcScript

const DESERT_SEED_ID : int = ProgressCommons.Quest.DESERT_SEED

#
func OnStart():
	Mes("Bem-vindo a Manayir.")
	DisplayChoices()

func DisplayChoices():
	if GetQuest(DESERT_SEED_ID) == ProgressCommons.DESERT_SEED.SEEK_MANAYIR:
		Choice("I was sent by Nina of Tulimshar.", OnKano)
	Choice("What is this place?", OnAboutManayir)
	Choice("What are the Uru?", OnUru)
	Choice("Farewell.", Farewell)

func OnAboutManayir():
	Mes("Somos os Makutu. Uma ordem de druidas reunida para pesquisar, ensinar e proteger a ordem da Mana em nosso mundo.")
	Mes("Há muito tempo estávamos espalhados pela região, cada um cuidando de uma Uru que crescia por perto. Esse tempo já ficou para trás.")
	Mes("Também tivemos presença em Tulimshar por muito tempo. Tentamos impedir que a Mana virasse questão política. Esse tempo também já passou.")
	Mes("Agora preservamos o que ainda sabemos e continuamos nossos estudos.")
	DisplayChoices()

func OnUru():
	Mes("As Uru, ou Árvores de Mana como também são conhecidas, eram os pilares da Mana no nosso mundo.")
	Mes("Elas conectavam todos os seres vivos pelo fluxo da Mana. Cada uma mantinha a terra ao redor viva e impedia que a Mana se degradasse em Kaore.")
	Mes("Quando as pessoas passaram a temer a Mana, cortaram as árvores. Isso se espalhou rápido. Os Aukati deram a isso uma doutrina e um propósito, e em pouco tempo não sobrou nenhuma.")
	Mes("Éramos os guardiões delas. Falhamos nisso.")
	Mes("O que resta do nosso propósito é guardar o conhecimento do que elas foram. Estudamos os fluxos e vestígios de Mana que deixaram para trás. E esperamos.")
	DisplayChoices()

func OnKano():
	Mes("Você carrega algo.")
	Mes("Uma Kano, uma Semente de Mana.")
	Mes("Eu só tinha lido sobre isso, todos nós tínhamos. Nunca achei que veríamos uma de novo.")
	Choice("Nina said you could be trusted.", OnNinaSentMe)

func OnNinaSentMe():
	Mes("Bom, ela sabia que era a escolha certa.")
	Mes("Mas antes de tudo, preciso te dizer uma coisa.")
	Choice("What is it?", OnEndPrototype)

func OnEndPrototype():
	Mes("O caminho termina aqui, por enquanto.")
	Mes("O pessoal que construiu este mundo ainda está trabalhando no que vem a seguir. Você alcançou o ponto atual deles.")
	Mes("Parabéns por chegar até aqui e obrigado por fazer parte desta jornada com a gente!")
	Mes("Fique o tempo que quiser e venha nos visitar e dar um oi no nosso Discord.")
	Mes("Até lá, Manayir e a região de Tonori são suas para continuar explorando.")
	Choice("I'll stay a while.", Farewell)
