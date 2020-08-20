extends AudioStreamPlayer

const hit = preload("res://Hit.wav")
const press = preload("res://Press.wav")
const heal = preload("res://Heal.wav")

func play_hit():
	set_stream(hit)
	play()

func play_press():
	set_stream(press)
	play()

func play_heal():
	set_stream(heal)
	play(1)
