class_name State
extends Node
## Base for all states. Concrete states are created from the "State" script
## template (script_templates/Node/state.gd), never by subclassing per entity.
##
## Transitions are never hard-coded: a state exports a State hook per outcome
## (e.g. @export var on_in_range: State) that gets wired in the inspector,
## and calls request_transition(hook) when the condition fires.

signal transition_requested(from: State, to: State)

## The machine that owns this state. Set by the machine during initialize().
## For typed access, cast it in your concrete state (see the script template).
var machine: Node


func initialize() -> void:
	pass


func enter() -> void:
	pass


func exit() -> void:
	pass


func tick_game(_delta: float, _input: InputState) -> void:
	pass


## An unwired (null) hook means: stay in this state.
func request_transition(to: State) -> void:
	if to:
		transition_requested.emit(self, to)
