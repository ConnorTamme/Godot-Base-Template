# Spine wrapper pattern

The spine-godot addon is not bundled here (add it per project). When it is
present, **never use `SpineSprite` directly in gameplay code** — its
stringly-typed API (`get_animation_state().set_animation("walk", ...)`) has no
autocomplete and typos fail silently.

Instead, give each spine skeleton one wrapper script and only ever talk to
that. All animation and skin names live in it once, as constants, so every
call site autocompletes and a rename is one edit:

```gdscript
class_name UnitSprite
extends SpineSprite
## The ONLY place spine's string API is allowed.

const Anim := {
	IDLE = &"idle",
	WALK = &"walk",
	ATTACK = &"attack",
}

const Skins := {
	BLUE = &"blue",
	RED = &"red",
}


func initialize(skin_name: StringName) -> void:
	get_skeleton().set_skin_by_name(skin_name)
	get_skeleton().set_slots_to_setup_pose()


func play(anim: StringName, loop := true, track := 0) -> void:
	get_animation_state().set_animation(anim, loop, track)
```

Call sites look like `sprite.play(UnitSprite.Anim.WALK)`.

When multiple features share one skeleton (player + NPCs reskinning the same
character), the `.spine-json`/atlas and the wrapper live in the closest common
ancestor folder, and each feature's scene instances it with its own skin.
