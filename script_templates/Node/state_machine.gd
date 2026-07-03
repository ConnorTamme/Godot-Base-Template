# meta-name: State Machine
# meta-description: Self-contained modular state machine, driven by tick_game from its owner
# meta-default: false
extends Node

# This is YOUR machine, not a subclass of a shared one. Add the typed context
# your states need (actor, stats, targets...) as fields here, set them in
# initialize(), and states reach them through `machine`.

@export var initial_state: State

var current_state: State


func initialize() -> void:
	for child in get_children():
		var state := child as State
		if state:
			state.machine = self
			state.transition_requested.connect(_on_transition_requested)
			state.initialize()
	current_state = initial_state
	current_state.enter()


func tick_game(delta: float, input: InputState) -> void:
	current_state.tick_game(delta, input)


func _on_transition_requested(from: State, to: State) -> void:
	# Only the active state may transition; requests from inactive states are stale.
	if from != current_state or to == current_state:
		return
	current_state.exit()
	current_state = to
	current_state.enter()
