extends NpcScript

#
func OnStart():
	match GetQuest(ProgressCommons.Quest.SPLATYNA_OFFERING):
		ProgressCommons.SPLATYNA_OFFERING.INACTIVE: Inactive()
		ProgressCommons.SPLATYNA_OFFERING.STARTED: OnRecap()
		_: OnFinish()

func Inactive():
	Mes("Salve Splatyna, a poderosa Rainha Slime!")
	Mes("Você aí! Veio oferecer ouro à nossa soberana viscosa?")
	InfoChoice()

func InfoChoice(previousText : int = -1):
	var questState : int = GetQuest(ProgressCommons.Quest.SPLATYNA_OFFERING)
	if previousText != 0:
		if questState == ProgressCommons.SPLATYNA_OFFERING.INACTIVE:
			Choice("Sure, I'll bring her the offering.", OnAcceptQuest)
		else:
			Choice("What should I do?", OnRecap)
	if previousText != 1:
		Choice("This is nonsense, I’m leaving.", OnDecline)
	if previousText != 2:
		Choice("Who is Splatyna?", OnAskAboutSplatyna)
	if previousText != 3:
		Choice("What is this place?", OnAskAboutPlace)

func OnRecap():
	Mes("Você ainda não ofereceu nenhuma riqueza à Splatyna?")
	Mes("Entre na caverna dela, encontre os seguidores e dê o ouro a ela!")
	Mes("Os três mais leais guardam as chaves, lembre-se disso!")
	InfoChoice(0)

func OnFinish():
	Mes("Espera... Eu ouvi alguma coisa. Um grito!")
	Mes("Aconteceu alguma coisa com a Splatyna?! O que você fez?")

	Choice("Nothing! Everything’s fine...", OnDeny)
	Choice("She’s... gone.", OnAdmit)

func OnDeny():
	Mes("Ótimo, ótimo! Vou ficar aqui garantindo que a Rainha continue feliz.")

func OnAdmit():
	Mes("Se foi?! Não, não! Você está mentindo! Splatyna não pode morrer!")
	Mes("Só... vá embora, antes que eu perca a cabeça!")

func OnAskAboutSplatyna():
	Mes("Splatyna não é como os outros slimes. Ela é poderosa! Foi abençoada pelo Kaore!")
	Mes("Ela já foi uma grande rainha. A alma dela foi banida e veio parar aqui. Agora ela pode voltar a ser uma grande rainha!")
	Mes("Minha rainha ama ouro. Isso deixa a nova forma dela bem bonita! Ela prefere assim.")
	Mes("Precisamos dar o ouro que ela exige. Se a deixarmos irritada, ela vai devorar todos nós!")
	InfoChoice(2)

func OnAskAboutPlace():
	Mes("Este é o Reino Dourado de Splatyna! Antes era só uma caverna, mas agora a minha rainha governa aqui.")
	Mes("Os slimes daqui são fiéis à Splatyna. Eles protegem ela e seus tesouros imensos.")
	Mes("Três deles são especiais, realmente leais. Eles têm as chaves da câmara dela, mas não vão entregá-las assim de graça. Você vai ter que merecer!")
	Mes("Mas não se preocupe. Se trouxer ouro suficiente, talvez a Splatyna deixe você passar...")
	InfoChoice(3)

func OnAcceptQuest():
	Mes("Muito bem, pegue este ouro e ofereça à Splatyna. Ela vai avaliar o seu valor.")
	SetQuest(ProgressCommons.Quest.SPLATYNA_OFFERING, ProgressCommons.SPLATYNA_OFFERING.STARTED)
	Farewell()

func OnDecline():
	Chat("Blasphemy! You dare refuse Splatyna’s offering?!")
