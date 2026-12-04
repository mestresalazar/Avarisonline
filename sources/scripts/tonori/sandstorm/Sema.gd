extends NpcScript

#
func OnStart():
	if randi() % 2:
		Mes("Este lugar não parece certo.")
		Mes("Tem um clima esquisito aqui. Talvez seja só por estar abandonado há tanto tempo?")
		Mes("Ou talvez seja o motivo de terem abandonado isso aqui desde o começo...")
	else:
		Mes("Ouvi uns barulhos vindo mais de baixo. Eu realmente não quero ir para lá...")
