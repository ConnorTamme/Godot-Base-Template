class_name AppRoot
extends Node
## The ONLY node allowed to implement engine callbacks
## (_ready / _process / _physics_process / _input). Everything below it is
## driven explicitly via initialize() / tick_game() / tick_visual(), so the
## order of all gameplay logic is readable top to bottom in this file.

var input := InputState.new()


func _ready() -> void:
	# Initialize children in dependency order, passing what they need:
	#   hud.initialize(wallet)
	#   world.initialize(wallet, hud)
	pass


func _physics_process(delta: float) -> void:
	input.capture(get_viewport())
	# Gameplay tick, in explicit order. UI ticks first so it has first claim
	# on clicks. End-of-tick resolution (deaths, win/lose) goes last:
	#   hud.tick_game(delta, input)
	#   world.tick_game(delta, input)
	#   world.resolve_deaths()
	pass


func _process(delta: float) -> void:
	# Visual-only smoothing that must run at render rate (camera follow, etc.).
	# Never gameplay state:
	#   camera_rig.tick_visual(delta)
	pass
