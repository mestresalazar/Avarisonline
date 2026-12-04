extends NpcScript

#
const COST_GP : int = 10000
const SNAKE_SKIN_AMOUNT : int = 10

#
func OnStart():
	Mes("Por gerações, minha tribo fabrica roupas especiais com diferentes materiais.")
	Mes("Talvez, se você trouxer os materiais certos, eu possa fazer algo para você.")
	Choice("What can you make?", OnShowRecipe)
	Choice("Where is your tribe?", OnAskTribe)
	Choice("What happened to this land?", OnAskLand)
	Choice("Maybe later.", OnFarewell)

func OnShowRecipe():
	Mes("Não tenho todas as minhas ferramentas aqui, deixe-me pensar... Uma perneira jeans interessa a você?")
	Mes("Para isso, eu precisaria de um Shorts Jeans comum e umas 10 Peles de Cobra, porque costumam rasgar ao manusear.")
	Mes("Fechado?")
	Choice("Yes, that's fine.", OnAttemptCraft)
	Choice("On second thought, maybe later.", OnNoDeal)

func OnAttemptCraft():
	var shortsID : int = DB.GetCellHash("Shorts")
	var snakeSkinID : int = DB.GetCellHash("Snake Skin")
	var chapsID : int = DB.GetCellHash("Jean Chaps")

	if not HasItem(shortsID):
		Mes("Puxa, parece que você não tem nenhum shorts jeans.")
		return
	if not HasItem(snakeSkinID, SNAKE_SKIN_AMOUNT):
		Mes("Puxa, parece que você não tem peles de cobra suficientes.")
		return

	RemoveItem(shortsID)
	RemoveItem(snakeSkinID, SNAKE_SKIN_AMOUNT)
	AddItem(chapsID)
	Mes("Aqui está!")
	Mes("Volte quando quiser.")

func OnAskTribe():
	Mes("Vivemos no penhasco do deserto, a oeste daqui. A estrada não é aberta para forasteiros.")
	Mes("Venho até aqui para negociar. É até onde a maioria dos forasteiros chega.")

func OnAskLand():
	Mes("O reino abandonou estas terras há muito tempo. Disseram que não valia a pena manter.")
	Mes("Meu povo já estava aqui antes deles e continua aqui até hoje. Negociamos com Tulimshar quando precisamos, mas fora isso preferimos manter distância.")

func OnNoDeal():
	Mes("Tudo bem, mas você não vai achar negócio melhor em lugar nenhum!")

func OnFarewell():
	Chat("Come back when you're ready.")
