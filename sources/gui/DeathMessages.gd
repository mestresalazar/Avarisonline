extends RefCounted
class_name DeathMessages

#
const Messages : PackedStringArray = [
	# TMW dead messages
	"Você está morto.",
	"Lamentamos informar que o seu personagem foi morto em batalha.",
	"Você já não está tão vivo assim.",
	"Fim de Jogo!",
	"Insira uma ficha para continuar.",
	"Não, crianças. O seu personagem não morreu de verdade. Ele... hum... foi para um lugar melhor.",
	"Você já cumpriu seu papel por aqui. Agora sua mãe quer ajuda com o jantar.",
	"Acho que isso não deu muito certo.",
	"Você não é mais.",
	"Você deixou de existir.",
	"Você expirou e foi encontrar o seu criador.",
	"Você virou estátua.",
	"Sem vida, você descansa em paz.",
	"Se você não fosse tão animado, estaria comendo grama pela raiz.",
	"Você bateu as botas.",
	"Você chutou o balde.",
	"Você virou um ex-jogador.",
	"Agora mesmo, você adoraria ser ressuscitado.",
	"Espera, eu acabei de morrer?",
	"O que acabou de acontecer?",
	"I guess you're not the One.",
	"See you in the underworld.",
	"Try again.",
	"Don't panic, you're just a bit dead.",
	"It's a bit late to start digging your grave, don't you think?",
	"Program terminated.",
	"Mission failed.",
	"Do you want your possessions identified?", # NetHack reference.
	"Sadly, no trace of you was ever found...", # Secret of Mana reference.
	"Annihilated.", # Final Fantasy VI reference.
	"Dying is easy. Living is harder.", # Final Fantasy XIV: Stormblood reference.
	"Looks like you got your head handed to you.", # Earthbound reference.
	"You screwed up again, dump your body down the tubes and get you another one.", # Leisure Suit Larry 1 reference.
	"You're not dead yet. You're just resting.", # Monty Python reference.
	"Everybody falls the first time.", # The Matrix reference.
	"Welcome... to the real world.", # The Matrix reference.
	"Fate, it seems, is not without a sense of irony.", # The Matrix reference.
	"There is no spoon.", # The Matrix reference.
	"One shot, one kill.", # Call of Duty reference.
	"Some men just want to watch the world burn.", # The Dark Knight reference.
	"You are fulfilling your destiny.", # Star Wars, Darth Sidious reference.
	"Rule #8: Do not die.",
	"There will be no order, only chaos.", # Pi reference.
	"Too bad, get over it.",
	"There's no hope for us here, only death.", # The Fountain reference.
	"Death is the road to awe.", # The Fountain reference.
	"Stop... Stop it!", # The Fountain reference.
	"Today is a good day to die.", # Klingons.
	"Any last words? Oops, too late!", 
	"Confusion will be my epitaph.", # King Crimson reference.
	"There is no glory in suffering.",
]

#
static func Pick() -> String:
	return Messages[randi() % Messages.size()]
