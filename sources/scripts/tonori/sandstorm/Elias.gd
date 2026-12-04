extends NpcScript

#
func OnStart():
	Mes("Se você seguir pela passagem a oeste ali, vai sair do Vale de Tulimshar e entrar nas Mesas de Zuni.")
	Mes("Você sabe para onde está indo?")
	Choice("I am looking for the Sandstorm Mines.", OnMines)
	Choice("I am looking for Tulimshar.", OnTulimshar)

func OnMines():
	LookAtNpc("To Mines")
	Mes("Se seguir por esta estrada, vai se afastar cada vez mais das Minas da Tempestade de Areia.")
	ResetCamera()
	Mes("Você deve voltar para oeste e mirar no lado sul deste vale.")

func OnTulimshar():
	LookAtNpc("To Tulimshar")
	Mes("Você pode seguir por aquele caminho para o norte até a muralha da cidade.")
	ResetCamera()
	Mes("Não tem como errar; a muralha da cidade já dá quase para ver de lá!")
