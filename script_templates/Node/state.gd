# meta-name: State
# meta-description: Modular state with exported transition hooks (extends State)
# meta-default: false
extends State

# Transition hooks: one exported State per outcome, wired in the inspector.
# Never hard-code a transition to a specific state class/node.
#@export var on_done: State

# Typed view of the owning machine for autocomplete (adjust the type to your
# machine's script):
#var brain: EnemyBrain:
#	get: return machine


func initialize() -> void:
	pass


func enter() -> void:
	pass


func exit() -> void:
	pass


func tick_game(delta: float, input: InputState) -> void:
	pass
	# if <condition>:
	#     request_transition(on_done)
