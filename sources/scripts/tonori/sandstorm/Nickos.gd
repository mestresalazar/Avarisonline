extends NpcScript

const QUEST_ID = ProgressCommons.Quest.MINE_EXPLORATION

#
func OnStart():
	var state : ProgressCommons.MINE_EXPLORATION = GetQuest(QUEST_ID) as ProgressCommons.MINE_EXPLORATION
	if state <= ProgressCommons.MINE_EXPLORATION.STARTED:
		Mes("Socorro.")
	elif state <= ProgressCommons.MINE_EXPLORATION.FIND_NICKOS:
		OnMeetNickos()
	elif state <= ProgressCommons.MINE_EXPLORATION.DEFEATED:
		OnRemindStranger()
	else:
		OnComplete()

func OnMeetNickos():
	Mes("Quem é você? Por favor, preciso da sua ajuda!")
	Choice("I was sent by Watchman Ryan to find you.", OnFoundNickos)

func OnFoundNickos():
	Mes("Ah. Achei que ele ia me deixar morrer.")
	Mes("Ele parecia não ligar nenhum pouco para o que ia acontecer comigo aqui embaixo quando me mandou sozinho.")
	Choice("What happened to you?", OnWhatHappened)

func OnWhatHappened():
	Mes("Eu fui atacado por... Alguém?")
	Mes("Não esperava encontrar ninguém aqui embaixo, mas tinha um homem estranho usando um manto escuro.")
	Mes("Ele parecia estar inspecionando as paredes da caverna. Tentei falar com ele, mas ele me atacou na hora sem dizer nada.")
	Choice("Did you see where he went?", OnPursueStranger)
	Choice("Are you okay?", OnCheckNickos)

func OnCheckNickos():
	Mes("Eu vou ficar. Preciso recuperar o fôlego.")
	Mes("Você tem alguma coisa aí que possa ajudar?")
	var cactusPotionID : int = DB.GetCellHash("Cactus Potion")
	var pitayaID : int = DB.GetCellHash("Pitaya")
	if HasItem(cactusPotionID):
		Choice("Yes. Try this. [x1 Cactus Potion]", OnCactusPotion)
	if HasItem(pitayaID):
		Choice("Yes. Try this. [x1 Pitaya]", OnPitaya)
	Choice("No, I'm sorry. I have nothing.", OnNothingOnMe)

func OnCactusPotion():
	var id : int = DB.GetCellHash("Cactus Potion")
	if HasItem(id):
		RemoveItem(id)
		Action(OnUsedItem)
	else:
		Action(OnNothingOnMe)

func OnPitaya():
	var id : int = DB.GetCellHash("Pitaya")
	if HasItem(id):
		RemoveItem(id)
		Action(OnUsedItem)
	else:
		Action(OnNothingOnMe)

func OnUsedItem():
	Mes("Obrigado! Estou me sentindo bem melhor. Vou descansar um pouco aqui e depois sair deste lugar.")
	Mes("Valeu por me salvar! Eu estava com medo de o homem voltar para me acabar.")
	Choice("Did you see where he went?", OnPursueStranger)

func OnNothingOnMe():
	Mes("Tudo bem. Só vou precisar descansar um pouco aqui e depois já consigo sair deste lugar.")
	Mes("Que bom que você me achou. Eu estava com medo de o homem voltar para me acabar.")
	Choice("Did you see where he went?", OnPursueStranger)

func OnPursueStranger():
	Mes("Ele foi embora seguindo este corredor. A última vez que ouvi foi abaixo desta saliência.")
	Mes("Parecia que ele estava andando na água. Depois ouvi pedras desmoronando.")
	Mes("A próxima vez que ouvi barulho acabou sendo você vindo na minha direção.")
	SetQuest(QUEST_ID, ProgressCommons.MINE_EXPLORATION.STRANGER_SPOTTED)

func OnRemindStranger():
	Mes("Parecia que ele estava andando na água. Depois ouvi pedras desmoronando.")
	Mes("Deve haver uma fenda nas paredes em algum lugar abaixo desta saliência. Foi lá que ele sumiu.")

func OnComplete():
	Mes("Que bom que você me achou. Eu estava com medo de o homem voltar para me acabar.")
