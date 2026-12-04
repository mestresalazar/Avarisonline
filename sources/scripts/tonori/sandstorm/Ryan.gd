extends NpcScript

const QUEST_ID = ProgressCommons.Quest.MINE_EXPLORATION
const DESERT_SEED_ID = ProgressCommons.Quest.DESERT_SEED

#
func OnStart():
	var state : ProgressCommons.MINE_EXPLORATION = GetQuest(QUEST_ID) as ProgressCommons.MINE_EXPLORATION
	if state <= ProgressCommons.MINE_EXPLORATION.STARTED:
		OnFirstEncounter()
	elif state <= ProgressCommons.MINE_EXPLORATION.DEFEATED:
		OnRemindObjective()
	elif state == ProgressCommons.MINE_EXPLORATION.MANA_TREE_MET:
		OnWarnAboutMines()
	else:
		OnFarewell()

#
func OnFirstEncounter():
	Mes("Quem é você?")
	Choice("I was sent by Watchman Ekinu to help with scouting these mines.", OnPresentation)

func OnPresentation():
	Mes("Ele mandou VOCÊ? Eu falei para aquele cabeça de areia mandar RECRUTAS NOVOS.")
	Mes("Não um andarilho qualquer do deserto.")
	Mes("Provavelmente vai sair correndo na primeira vez que vir um escorpião, né?")
	if GetBestiary("Scorpion".hash()) > 0:
		Choice("Actually, I have walked all the way here and fought off a few scorpions already.", OnHarshWelcome)
	else:
		Choice("I didn't come all this way to leave that quickly.", OnHarshWelcome)

func OnHarshWelcome():
	Mes("Tá... tanto faz. Para de falar.")
	Mes("Sua voz é irritante. A última coisa que eu preciso é ouvir isso ecoando nesta caverna.")
	Mes("Como você pode ver, já tenho uns coitados aqui desesperados o bastante para cavar na terra e ver se sobrou algum metal valioso neste lugar miserável.")
	Choice("What am I supposed to do then?", OnExplainWhatToDo)

func OnExplainWhatToDo():
	Mes("Já vou falar!")
	Mes("Mandei um desses idiotas fazer o reconhecimento na frente, mas parece que ele se perdeu.")
	Mes("O nome dele é Nickos. Já faz um tempo que não volta.")
	Mes("Procure por ele.")
	Mes("Traga ele de volta se estiver vivo. Se estiver morto, provavelmente você também vai morrer e a gente vai saber que tem perigo lá embaixo.")
	Mes("O que você acha?")
	Choice("Awful, but I'll do it.", OnStartQuest)
	Choice("Okay... why did I agree to this...", OnStartQuest)

func OnStartQuest():
	Mes("Ótimo. Eu não ia te dar escolha mesmo.")
	Mes("Vai logo! Não fica esperando beijo de despedida.")
	SetQuest(QUEST_ID, ProgressCommons.MINE_EXPLORATION.FIND_NICKOS)

func OnRemindObjective():
	Mes("O nome dele é Nickos. Já faz um tempo que não volta.")
	Mes("Procure por ele.")
	Mes("Traga ele de volta se estiver vivo. Se estiver morto, provavelmente você também vai morrer e a gente vai saber que tem perigo lá embaixo.")

func OnWarnAboutMines():
	Mes("Você ainda tá vivo.")
	Mes("Já estava achando que você tinha se perdido também. O que aconteceu lá embaixo?")
	Choice("The lower level is completely flooded. There is no chance of getting through.", OnLieFlooded)
	Choice("There are fire-breathing scorpions! Hundreds! They might get angry if we disturb them.", OnLieScorpions)
	Choice("There are goblin nests everywhere! We could lose a lot of people clearing them out.", OnLieGoblins)
	Choice("There was a magical tree. It talked to me!", OnLieManaTree) 

func OnLieFlooded():
	Mes("Alagado?")
	Mes("Queria saber de onde veio essa água.")
	Mes("Tem um poço logo aqui fora; talvez houvesse água subterrânea por perto.")
	Mes("Não devemos mexer com cavernas alagadas. Os túneis podem desabar e prender todo mundo lá dentro. Vou reportar que a mina já era.")
	Action(OnAskAboutNickos)

func OnLieScorpions():
	Mes("Cuspidor de fogo? Nunca vi nada parecido.")
	Mes("Já vi escorpiões lá embaixo grandes o bastante para engolir um homem inteiro. Acho que não é tão impossível soltarem fogo.")
	Mes("Talvez seja melhor evitar este lugar. Parece que não vamos achar muita coisa útil mesmo.")
	Action(OnAskAboutNickos)

func OnLieGoblins():
	Mes("G... goblins? Você... tem certeza?")
	Mes("Eu... eu não tô com medo! Só para você saber. EU NÃO TENHO MEDO DE GOBLINS!")
	Mes("Quer saber? A gente devia ir embora deste lugar. Sim, vamos logo.")
	Mes("É perigoso demais aqui embaixo. Não vale o risco só para procurar minérios esquecidos.")
	Action(OnAskAboutNickos)

func OnLieManaTree():
	Mes("Uma árvore. Uma árvore mágica. Uma árvore mágica que FALA.")
	Mes("Qual é a próxima, vai dizer que os escorpiões estavam cuspindo fogo? Algum goblin cantou uma música pra você?")
	Mes("Você perdeu a cabeça. O que quer que tenha acontecido lá embaixo te deixou maluco!")
	Mes("Talvez seja uma dessas cavernas assombradas. Estou começando a achar que nem deveríamos descer.")
	Action(OnAskAboutNickos)

func OnAskAboutNickos():
	Mes("Falando nisso... E o Nickos? Você achou ele?")
	Choice("He's alive. Shaken up, but resting.", OnNickosAlive)
	Choice("I found his remains.", OnNickosDead)

func OnNickosAlive():
	Mes("Sem surpresa nenhuma; já vi ele se assustar só de ver uma larva andando na direção dele.")
	Mes("É bom ele não me fazer perder tempo aqui em cima e voltar logo, senão eu deixo ele pra trás.")
	SetQuest(QUEST_ID, ProgressCommons.MINE_EXPLORATION.REWARDS_WITHDREW)
	AddGP(1000)
	OnFarewell()

func OnNickosDead():
	Mes("...")
	Mes("Certo.")
	Mes("Ele sabia dos riscos. Todo mundo que faz esse trabalho sabe disso.")
	Mes("...")
	Mes("Não vamos buscar o corpo dele. Nem sugira isso.")
	Mes("Se eu perder mais alguém, nunca mais vão deixar eu liderar ninguém fora das muralhas da cidade.")
	Mes("O pagamento era dele para buscar. Considere seu pelo relatório.")
	Mes("Pelo menos agora tenho certeza de que não vamos descer lá. A primeira pessoa que eu mando morreu. Não é um bom sinal.")
	SetQuest(QUEST_ID, ProgressCommons.MINE_EXPLORATION.REWARDS_WITHDREW)
	AddGP(2000)
	OnFarewell()

func OnFarewell():
	var responses : PackedStringArray = [
		"Good. Now stop standing here.",
		"About time. I thought you'd gotten lost too.",
		"Don't expect a medal.",
		"Go find something useful to do.",
		"You're still wasting my time.",
	]
	Chat(responses[randi() % responses.size()])
