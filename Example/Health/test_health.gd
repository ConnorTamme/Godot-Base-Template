extends GutTest
## Tests live in the feature folder next to what they test.
## Run: the GUT panel at the bottom of the editor, or
##   godot --headless -s addons/gut/gut_cmdln.gd

var health: Health


func before_each() -> void:
	health = Health.new()
	health.initialize(10)


func test_take_damage_reduces_hp() -> void:
	health.take_damage(3)
	assert_eq(health.hp, 7)


func test_hp_never_goes_negative() -> void:
	health.take_damage(99)
	assert_eq(health.hp, 0)


func test_heal_caps_at_max() -> void:
	health.take_damage(2)
	health.heal(50)
	assert_eq(health.hp, health.max_hp)


func test_dead_only_after_lethal_damage() -> void:
	health.take_damage(9)
	assert_false(health.is_dead())
	health.take_damage(1)
	assert_true(health.is_dead())
