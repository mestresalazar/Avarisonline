extends NpcScript

func OnStart():
	match GetQuest(WaterPondGlobal.QUEST_ID):
		ProgressCommons.SNAKE_PIT_BITING_THIRST.STARTED:
			Mes("Esta água está imunda! Você não acha que este é o lago que Mauro tinha em mente.")
