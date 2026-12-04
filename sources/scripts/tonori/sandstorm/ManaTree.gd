extends NpcScript

const QUEST_ID : int = ProgressCommons.Quest.MINE_EXPLORATION

#
func OnStart():
	match GetQuest(QUEST_ID):
		ProgressCommons.MINE_EXPLORATION.REWARDS_WITHDREW, ProgressCommons.MINE_EXPLORATION.MANA_TREE_MET:
			OnComplete()
		ProgressCommons.MINE_EXPLORATION.DEFEATED:
			OnPostFight()
		_:
			Mes("Siga em frente. Eu vou manter você em segurança.")

func OnPostFight():
	Mes("Obrigado.")
	Mes("Eu poderia ter me defendido assim como defendi você, mas ele teria ido embora, como acabou de fazer.")
	Mes("Minha localização agora é conhecida e eu preciso de um aliado contra essa nova ameaça.")
	Choice("Are you... A tree?", OnTree)

func OnTree():
	Mes("Sim. Eu sou uma Uru, ou uma Árvore de Mana.")
	Mes("A minha espécie foi a primeira forma de vida no nosso mundo de Aemil e, até hoje, achei que seria a última.")
	Mes("A pessoa que você acabou de enfrentar estava atrás da minha Kano. Você chamaria de Semente de Mana.")
	Mes("É algo excepcionalmente raro, pois pode brotar em uma nova Uru. É especialmente preciosa neste momento da nossa história, já que sou a última Uru viva.")
	Action(OnTreeBranch)

func OnTreeBranch():
	Choice("How do you survive down here?", OnHowSurvive)
	Choice("What should I do now?", OnWhatNext)
	Choice("How did you end up in this cave?", OnLocation)
	Choice("What happened since that time?", OnWhatHappened)

func OnHowSurvive():
	Mes("Apesar de querer ver a luz do sol, não preciso dela para viver.")
	Mes("Minhas raízes se estendem fundo na terra e compartilham a fonte de vida que fortalece a todos nós: a Mana.")
	Mes("Enquanto eu puder me conectar ao fluxo dela, estarei viva.")
	Mes("Há muitos anos este mundo era cheio de Uru como eu. Nossas raízes eram interligadas e a Mana fluía com mais força do que hoje.")
	Action(OnTreeBranch)

func OnWhatHappened():
	Mes("A Mana pode se comportar de formas inesperadas.")
	Mes("Quando ela atrapalhou a vida das pessoas por um tempo, surgiu a crença de que poderia ser prejudicial.")
	Mes("Isso se espalhou rápido por várias culturas e virou costume cortar as Uru para limitar o fluxo da Mana.")
	Action(OnTreeBranch)

func OnLocation():
	Mes("Quando as Uru foram ameaçadas, um grupo de druidas que queria nos proteger plantou uma Kano aqui nesta caverna.")
	Mes("Depois, fundaram uma ordem chamada Manayir ali perto, para estudar e usar o fluxo da Mana próximo às minhas raízes.")
	Mes("Nasci aqui, escondida do mundo. Com o tempo, os Manayir deixaram o conhecimento da minha existência se apagar, até entre os deles, para que eu continuasse oculta.")
	Action(OnTreeBranch)

func OnWhatNext():
	Mes("Eu pediria para você nunca falar a ninguém sobre a minha existência.")
	Mes("Pegue a Kano, a Semente de Mana.")
	Mes("A druida Nina de Tulimshar é alguém em quem sei que você pode confiar com isso. Ela é muito sintonizada ao fluxo da Mana e eu já senti a presença dela.")
	Mes("Você deve avisar os guardas que inspecionam as minas por aqui que encontrou grandes perigos e que não é seguro acessar os níveis inferiores.")
	Mes("Não tenho escolha a não ser confiar que você vai tomar boas decisões.")
	Mes("Faça o que fizer, não será pior do que o que a pessoa que você enfrentou aqui teria feito.")
	Choice("I will go to Nina then.", OnTellNina)
	Choice("What do you know about that man?", OnXakelbael)

func OnTellNina():
	Mes("Tenha cuidado. O que você descobriu hoje está escondido há milhares de anos.")
	Mes("Como o acaso determinou, agora você é guardião de uma poderosa Fonte de Mana.")
	SetQuest(QUEST_ID, ProgressCommons.MINE_EXPLORATION.MANA_TREE_MET)
	SetQuest(ProgressCommons.Quest.DESERT_SEED, ProgressCommons.DESERT_SEED.SEEK_NINA)

func OnXakelbael():
	Mes("Ele costumava ser um dos Manayir. Agora as intenções dele são outras.")
	Mes("Você deve falar com os membros da ordem dele. Eles vão dizer quem ele é.")
	Choice("I will go to Nina then.", OnTellNina)

func OnComplete():
	Chat("Remember what you carry.")
