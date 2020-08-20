extends AudioStreamPlayer

var intro = load("res://Intro.wav")
var astro = load("res://Astronomia.wav")
var battle = load("res://Battle.wav")
var crab = load("res://Crabrave.wav")
var wii = load("res://Wii.wav")

func play_intro():
	set_stream(intro)
	play()

func play_astro():
	set_stream(astro)
	play()

func play_crab():
	set_stream(crab)
	play()

func play_battle():
	set_stream(battle)
	play()

func play_wii():
	set_stream(wii)
	play()

func stop():
	playing = false
