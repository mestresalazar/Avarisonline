extends NpcScript

#
func OnStart():
	match GetQuest(WaterPondGlobal.QUEST_ID):
		ProgressCommons.SNAKE_PIT_BITING_THIRST.INACTIVE:
			OnInactive()
		ProgressCommons.SNAKE_PIT_BITING_THIRST.STARTED:
			OnCheckProgress()
		ProgressCommons.SNAKE_PIT_BITING_THIRST.REWARDS_WITHDREW:
			OnComplete()
		_:
			OnInProgress()

# Quest states
func OnInactive():
	Mes("Minha água acabou! Não sei como vou voltar para Tulimshar agora.")
	Mes("Há alguns dias decidi encarar o deserto e explorar esta região.")
	Mes("A caverna daqui tem um lago subterrâneo de água bem fresca e pura.")
	Mes("O pessoal costumava vir buscar água aqui, mas há alguns anos o lugar ficou infestado de cobras.")
	Mes("Achei que conseguiria afastar as cobras, mas não esperava encontrar tantas assim!")
	Mes("Tentei chegar ao lago, mas as cobras não param de atacar e eu acabo derramando toda a água que pego.")
	Mes("Você acha que pode tentar? Estou exausto. Vou precisar de pelo menos um jarro cheio para voltar até a cidade.")
	Mes("Não são cobras venenosas, mas são agressivas e há muitas delas...")
	Choice("I can give it a try.", OnAccept)
	Choice("Not today.", OnDecline)

func OnCheckProgress():
	var rid : int = own.get_rid().get_id()
	if WaterPondGlobal.biteCounters.get(rid, 0) == 0:
		OnInProgress()
	else:
		OnDeliverWater()

func OnInProgress():
	Mes("O lago fica bem no fundo da caverna. O melhor jeito de achar é se embrenhar e ir andando; uma hora você encontra.")
	Mes("Encha meu jarro se encontrar e traga de volta aqui.")
	Mes("Mas tome cuidado: você vai perder um pouco de água no caminho se alguma cobra te morder!")

func OnDeliverWater():
	WaterPondGlobal.StopJugTransport(own)
	ClearTracker()
	Mes("Você conseguiu! E com a água!")
	Mes("Tome isto aqui. É tudo o que me restou.")
	SetQuest(WaterPondGlobal.QUEST_ID, ProgressCommons.SNAKE_PIT_BITING_THIRST.REWARDS_WITHDREW)
	AddItem(DB.GetCellHash("Pitaya"), 10)
	AddExp(50)
	AddGP(1000)
	AddKarma(1)
	Mes("Vou voltar para Tulimshar agora; esta região é perigosa demais.")
	Mes("Vamos continuar usando os poços da cidade, que são bem mais seguros. Acho que essa água agora é das cobras.")

func OnComplete():
	Mes("Obrigado por pegar essa água para mim. Talvez agora eu possa descansar um pouco e voltar com calma.")
	Mes("Esses dias no deserto foram os mais felizes da minha vida, mas acho que já é hora de voltar para a civilização.")

func OnDecline():
	Mes("Tudo bem, eu entendo. Volte se mudar de ideia.")

# Transitions
func OnAccept():
	SetQuest(WaterPondGlobal.QUEST_ID, ProgressCommons.SNAKE_PIT_BITING_THIRST.STARTED)
	Mes("Aqui está o jarro. A fonte de água fica bem no fundo da caverna.")
	Mes("Aqui vai uma dica importante: para achar, lembro que fui primeiro para o norte e depois para o leste...")
	Mes("Depois para o sul? Ou será que fui mais para o leste e depois para o norte de novo...")
	Mes("Para falar a verdade, só lembro das cobras e das mordidas afiadas delas. Ainda bem que esse tipo não tem veneno.")
	Mes("Boa sorte por lá; ainda assim, recomendo não ir sozinho.")
	Mes("Se você conseguir alguém para ajudar, com certeza vai ser mais fácil enfrentar as cobras e pegar mais água.")
