extends NpcScript

const QUEST_ID : int = ProgressCommons.Quest.SHIP_PETER_BOUNTY
const MIN_LEVEL : int = 5

const HOLD_SPAWN_POS : Vector2 = Vector2(48 * 32, 28 * 32)
const HOLD_SPAWN_MAP : StringName = "Ship Hold"

#
func OnStart():
	if own.stat.level < MIN_LEVEL:
		Mes("Você é novo demais para ficar andando por aqui; termine os estudos primeiro e depois a gente conversa.")
	elif npc.ownScript and npc.ownScript.IsInProgress(own):
		Mes("O que você está fazendo aqui em cima? O serviço é no porão. Mexa-se!")
	else:
		Mes("Sim? Seja rápido, estou ocupado.")
		match GetQuest(QUEST_ID):
			ProgressCommons.SHIP_PETER_BOUNTY.INACTIVE:
				OnFirstMeeting()
			ProgressCommons.SHIP_PETER_BOUNTY.ALL_DONE:
				OnDailyOffer()
			_:
				OnReturnVisit()

func OnFirstMeeting():
	Mes("Tem alguma coisa roendo nossos mantimentos no porão. Aposto que são os Rattos de novo... Preciso de alguém para dar um jeito neles.")
	Choice("I could use the practice, I'm in.", OnAccept)
	Choice("Not my problem.", OnDecline)

func OnAccept():
	Mes("Aqui está o serviço.")
	OnExplainBounties()

func OnDecline():
	Chat("Suit yourself.")

func OnReturnVisit():
	Mes("Voltou? Ótimo. O porão não vai se limpar sozinho.")
	OnExplainBounties()

func OnExplainBounties():
	match GetQuest(QUEST_ID):
		ProgressCommons.SHIP_PETER_BOUNTY.INACTIVE:
			Mes("Os Rattos acharam coisa boa para roer. Limpe o local e você recebe pelo serviço.")
			Choice("Consider it done.", AcceptBounty.bind(ProgressCommons.SHIP_PETER_BOUNTY.WAVE_ONE_DONE, "Ratto", 5))
		ProgressCommons.SHIP_PETER_BOUNTY.WAVE_ONE_DONE:
			Mes("Achei um ninho novo; agora tem mais deles lá embaixo e estão mais atrevidos. Desta vez o pagamento é melhor.")
			Choice("I'll finish what I started.", AcceptBounty.bind(ProgressCommons.SHIP_PETER_BOUNTY.WAVE_TWO_DONE, "Ratto", 10))
		ProgressCommons.SHIP_PETER_BOUNTY.WAVE_TWO_DONE:
			Mes("Esqueça os rattos. Agora tem morcegos lá embaixo. Morcegos, dá para acreditar?")
			Choice("Bats it is.", AcceptBounty.bind(ProgressCommons.SHIP_PETER_BOUNTY.ALL_DONE, "Bat", 10))

	Choice("Not right now.", OnDecline)

func AcceptBounty(nextState : int, monsterName : String, monsterCount : int):
	Mes("Feche a porta rápido depois de passar; o ar lá é bem enjoativo.")
	WarpInstance(HOLD_SPAWN_MAP.hash(), HOLD_SPAWN_POS)
	Action(npc.ownScript.StartRun.bind(own, nextState, monsterName.hash(), monsterCount))

func OnDailyOffer():
	if npc.ownScript.CanRunDailyQuest(own.get_rid().get_id()):
		Mes("Você de novo? Beleza. Os Rattos não sabem parar, voltaram.")
		Mes("Como sempre. Desça, limpe o porão e suba para pegar suas moedas.")
		Choice("On my way.", AcceptBounty.bind(ProgressCommons.SHIP_PETER_BOUNTY.ALL_DONE, "Ratto", 10))
		Choice("Not today.", OnDecline)
	else:
		Mes("Você de novo? O porão está tranquilo hoje; não vou precisar de ajuda, pode seguir em frente.")
