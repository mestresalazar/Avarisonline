extends NpcScript

# Requirements
var tributeItemID : int					= DB.GetCellHash("Apple")
const tributeItemCount : int			= 5
const playerLevelRequirement : int		= 1

#
func OnStart():
	if IsTriggering():
		Chat("Focus on your mission!")
	else:
		Mes("Bem-vindo ao Coração de Candor, onde a Mana vem morrer!")
		QuestionStart()

func QuestionStart():
	Choice("Let's get this started, Gabz.", StartFight)
	Choice("I changed my mind, I need to go.", Farewell)
	Choice("What is this place?", ExplainCave)
	Choice("Do you know where these waves of monsters come from?", ExplainWaves)

func ExplainCave():
	Mes("Este é o Coração de Candor. É um sistema de cavernas que sempre teve altas concentrações de Kaore.")
	Mes("Conforme a Mana flui por Aemil, parte da energia se degrada e se acumula em certas áreas.")
	Mes("Esta é uma dessas áreas. Um lugar onde a Mana para de fluir e vira Kaore.")
	QuestionsCave()

func QuestionsCave():
	Choice("No more questions.", QuestionStart)
	Choice("Who are you? You seem off.", ExplainNpc)
	Choice("Why is the cave like this?", ExplainCaveOrigin)

func ExplainWaves():
	Mes("A pedra onde estamos é um catalisador que usa a energia desta caverna para invocar todo tipo de criatura.")
	Mes("Elas virão em ondas progressivas tentando desgastar você.")
	Mes("Se você sobreviver a ondas suficientes, a invocação para e você terá conquistado o Coração de Candor.")


func QuestionsWaves():
	Choice("No more questions.", QuestionStart)
	Choice("What happens if I fail?", ExplainFailure)
	Choice("Is there no way to cleanse the corruption?", ExplainCorruption)
	Choice("Why does Kaore make things this way?", ExplainKaore)

func ExplainNpc():
	Mes("Nunca parei para pensar nisso... Sei lá! Acho que sempre estive aqui?")
	Think("Gabz looks at you slightly confused.")
	Mes("Eu sou Gabz.")
	QuestionsCave()

func ExplainCaveOrigin():
	Mes("Ninguém sabe ao certo. Alguns dizem que os túneis vão até o núcleo de Aemil, tudo tomado por Kaore.")
	Mes("Outros acham que há algo na rocha que atrai Kaore de todo lado.")
	Mes("Eu não fico me fazendo perguntas demais.")
	QuestionsCave()

func ExplainFailure():
	Mes("Ainda bem para você que eu controlo a vida e a morte por aqui!")
	Mes("Quando você morrer nesta caverna, vou usar seu Amuleto de Zielita para restaurar sua essência vital em um Menir da Alma.")
	Mes("Se eu não te salvasse, logo ficaria sem peças para brincar.")
	QuestionsWaves()

func ExplainCorruption():
	Mes("Uma alta concentração de Mana talvez pudesse mudar o equilíbrio das energias.")
	Mes("Mas estou aqui para conter o Kaore, então por que não aproveitar isso?")
	QuestionsWaves()
	
func ExplainKaore():
	Mes("O Kaore pode deixar criaturas hostis e, com o tempo, transformá-las em mortos-vivos.")
	Mes("Isso dá força para elas agirem contra seres vivos e sua ligação com a Mana.")
	Mes("Você também pode sentir isso se ficar aqui por tempo demais.")
	QuestionsWaves()

func StartFight():
	var alivePlayerCount : int = AlivePlayerCount()
	if IsTriggering():
		if alivePlayerCount == 0:
			CallGlobal("OnCancel")
		else:
			Mes("A luta já começou. Não dá para iniciar outra agora.")
	elif alivePlayerCount > 0:
		if not HasItem(tributeItemID, tributeItemCount):
			Mes("Você vai precisar me trazer 5 maçãs como tributo antes de começarmos.")
		elif own.stat.level < playerLevelRequirement:
			Mes("Você ainda não é forte o bastante para essa luta. Volte quando alcançar o nível %d." % playerLevelRequirement)
		else:
			RemoveItem(tributeItemID, tributeItemCount)
			Chat("Ah, you're ready for this! The fight begins in 10 seconds, brace yourself!")
			Action(Trigger)
