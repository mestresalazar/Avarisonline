extends NpcScript

const QUEST_ID = ProgressCommons.Quest.SANDSTORM_NATHAN_WATER

#
func OnStart():
	match GetQuest(QUEST_ID):
		ProgressCommons.SANDSTORM_NATHAN_WATER.INACTIVE:
			Mes("Oi! Eu sou o Vigia Nathan.")
			Mes("Normalmente eu fico guardando o porto de Tulimshar, mas hoje tenho a honra de ESTAR VIRANDO TORRADA AQUI FORA.")
			Mes("Foi mal. Vacilei.")
			Mes("O sol tá pegando pesado comigo.")
			Choice("Is this the entrance to the Sandstorm Mines?", OnEntrance)
		ProgressCommons.SANDSTORM_NATHAN_WATER.STARTED:
			Mes("Ah, é você! Desculpa não te reconhecer com tanta areia.")
			Choice("About that bottle of water.", OnWaitingWater)
		ProgressCommons.SANDSTORM_NATHAN_WATER.REWARDS_WITHDREW:
			OnComplete()
	Choice("Nevermind, I thought you were a sandman.", Farewell)

func Farewell():
	Express("I got sand everywhere... EVERYWHERE.")

# Default dialogue flow
func OnEntrance():
	Mes("Pois é! Dá para entender por que este lugar foi abandonado.")
	Mes("Tô com areia até nos dentes por causa da tempestade. Só imagino o que os mineiros que trabalhavam aqui passaram, andando até aqui todo dia.")
	Mes("Agora o pessoal lá de dentro vai ter que lidar com isso.")
	Mes("Só espero poder voltar a guardar o porto. Se me deixarem aqui de vez, acho que vou me entregar para um goblin.")

	Choice("I'm actually supposed to join them.", OnJoinThem)

func OnJoinThem():
	Mes("Sério? Você não tem cara de mineiro. Cadê a sua picareta?")

	Choice("I'm not here to mine, just scout the place.", OnJustScouting)

func OnJustScouting():
	Mes("Ah, entendi.")
	Mes("Bom, desculpa te segurar. Fica meio chato ficar aqui fora sozinho.")
	Mes("Vai lá, entra. Devem estar te esperando.")

	Choice("Thanks Nathan. Have a nice day!", OnNiceDay)
	if GetQuest(QUEST_ID) == ProgressCommons.SANDSTORM_NATHAN_WATER.INACTIVE:
		Choice("Is there anything I can do to make your job here easier?", OnJobEasier)

func OnNiceDay():
	Express("I'll have a great day when I can get back to staring at the sea! See you later.")

# Water quest
func OnJobEasier():
	Mes("Bom, já que você perguntou... Eu aceitaria uma água extra!")
	Mes("Tem um poço aqui, mas já secou faz tempo.")
	Mes("Vou ser sincero com você. Nem é para beber. Isso eu já tenho comigo.")
	Mes("Só quero jogar no rosto para ver se sinto menos esse calor infernal.")
	Mes("É um pedido bobo?")

	Choice("Not at all. I understand what it's like to overheat in this land.", AcceptQuest)
	Choice("Yes, actually. I have more important things to do.", RefuseQuest)

func RefuseQuest():
	Mes("Ah... entendi. Sem problemas. Esquece que eu perguntei.")
	Mes("Acho que é por isso que me colocaram aqui fora... Eu devo ser muito chato.")
	Action(Farewell)

func AcceptQuest():
	Mes("Eu sabia que você ia entender. Hidratação é importante! Vou ficar te esperando, amigo.")
	Think("Nathan thinks to himself")
	Mes("Não que eu possa ir a lugar nenhum, mesmo se quisesse...")
	SetQuest(QUEST_ID, ProgressCommons.SANDSTORM_NATHAN_WATER.STARTED)
	if HasItem(DB.GetCellHash("Water Bottle")):
		Choice("I have one with me.", OnDeliverWater)
	Choice("I'll try to find you that!", Farewell)

func OnWaitingWater():
	Mes("Conseguiu achar uma garrafa de água?")
	if HasItem(DB.GetCellHash("Water Bottle")):
		Choice("I have it.", OnDeliverWater)
	Choice("Not yet, I'll keep looking.", Farewell)

func OnDeliverWater():
	var waterBottleHash : int = DB.GetCellHash("Water Bottle")
	if HasItem(waterBottleHash):
		RemoveItem(waterBottleHash)
		SetQuest(QUEST_ID, ProgressCommons.SANDSTORM_NATHAN_WATER.REWARDS_WITHDREW)
		Mes("Valeu, amigo! Bom ter um alívio, finalmente!")
		Think("Nathan quickly pours all the water you have brought to him all over himself.")
		Think("You watch as the water you carefully carried all the way here runs down his body and soaks into the sand below.")
		AddExp(50)
		AddGP(100)
		Action(OnComplete)
	else:
		Action(Farewell)

func OnComplete():
	Mes("Era exatamente disso que eu precisava. Você não tem ideia.")
	Mes("Agora só falta alguém me trazer mais uma...")
	Express("I'm joking. Mostly.")
