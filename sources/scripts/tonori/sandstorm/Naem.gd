extends NpcScript

const QUEST_ID = ProgressCommons.Quest.SANDSTORM_NAEM_HELMET

#
func OnStart():
	Mes("Meu avô costumava trabalhar nesta mina. Quando eu era mais novo, ele me contava histórias sobre ela.")
	Mes("Vai bem fundo. Quero ver até onde eles querem que a gente vá; e fico me perguntando se ainda vive alguma coisa lá embaixo.")
	Mes("O que você acha?")
	Choice("I don't know, but I'll find out.", OnWillFindOut)

func OnWillFindOut():
	if GetQuest(QUEST_ID) == ProgressCommons.SANDSTORM_NAEM_HELMET.GIVEN:
		OnFarewell()
		return

	Mes("Não vou me arriscar muito mais longe se puder evitar. Toma, tenho um capacete sobrando.")
	SetQuest(QUEST_ID, ProgressCommons.SANDSTORM_NAEM_HELMET.GIVEN)
	AddItem(DB.GetCellHash("Miner Helmet"))
	Mes("Tem um artesão em Tulimshar que faz esses com fibras de palmeira e uma resina de cacto. Material resistente. Bem refrescante.")
	Choice("The what?", OnNevermind)

func OnNevermind():
	Mes("Deixa pra lá. Boa sorte lá embaixo!")

func OnFarewell():
	Chat("Good luck down there!")
