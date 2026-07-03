class_name Health
extends RefCounted
## Example feature showing the testable-function style: every function does
## one thing, mutates only its own state, and is trivially testable.
##
## Note death is NOT applied here. The owner calls is_dead() at its chosen
## place in the tick order (typically end-of-tick resolution in AppRoot),
## so "died twice from two hits in one frame" cannot happen.

var max_hp: int
var hp: int


func initialize(starting_max_hp: int) -> void:
	max_hp = starting_max_hp
	hp = starting_max_hp


func take_damage(amount: int) -> void:
	hp = maxi(hp - amount, 0)


func heal(amount: int) -> void:
	hp = mini(hp + amount, max_hp)


func is_dead() -> bool:
	return hp <= 0
