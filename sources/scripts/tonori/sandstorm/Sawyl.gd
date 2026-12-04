extends NpcScript

#
func OnStart():
	Mes("Se seguir por esta estrada para o leste, você vai sair do Vale de Tulimshar e ir em direção à Costa de Manayir.")
	Mes("Você está perdido?")
	DisplayChoices()

func DisplayChoices(hideChoice : int = -1):
	if hideChoice != 1:
		Choice("I am looking for the Sandstorm Mines.", OnMines)
	if hideChoice != 2:
		Choice("What can you tell me about this valley?", OnValley)
	if hideChoice != 3:
		Choice("What can you tell me about the Manayir Coast?", OnManayir)
	if hideChoice != 4:
		Choice("Thank you for your time.", Farewell)

func OnMines():
	LookAtNpc("To Mines")
	Mes("Você vai encontrá-las bem ao sul daqui.")
	ResetCamera()
	Mes("Estão abandonadas faz tempo, mas vi um grupo de pessoas indo para aquele lado há pouco.")
	Mes("Pareciam ser gente de Tulimshar. Fico me perguntando o que estão aprontando...")
	DisplayChoices()

func OnValley():
	Mes("O Vale de Tulimshar é uma área baixa e protegida onde a cidade de Tulimshar se esconde do deserto aberto de Tonori.")
	Mes("As muralhas fecham a cidade entre o vale e o mar aberto.")
	Mes("Tirando a tempestade de areia que sopra pelo vale, esta área é relativamente segura em comparação às partes mais distantes de Tonori, onde todo tipo de perigo se esconde nas areias quentes.")
	DisplayChoices()

func OnManayir():
	Mes("É uma área tranquila de Tonori perto do mar. Provavelmente tem o clima mais ameno de qualquer parte deste deserto.")
	Mes("O destaque principal é a península que se estende da praia.")
	Mes("Na nossa língua chamamos de Nawah. É onde a Ordem Manayir tem seu lar.")

	Choice("Manyir Order?", OnManayirOrder)
	DisplayChoices(3)

func OnManayirOrder():
	Mes("São uma organização poderosa de magos sábios e especialistas em Mana. Existem há muitíssimo tempo, quase tanto quanto o meu povo.")
	Mes("Nossos contos antigos falam de como costumavam governar Tulimshar na antiguidade. Hoje em dia, ficam mais na deles.")
	Mes("Negociamos com eles de vez em quando e sempre compartilhamos com eles o nosso conhecimento e admiração pelo Espírito — a Mana.")
	DisplayChoices()
