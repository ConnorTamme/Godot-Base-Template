class_name InputState
extends RefCounted
## Snapshot of this frame's pointer input. AppRoot captures it once per
## gameplay tick and passes it down through tick_game(). Features query this;
## they never read Input or connect input signals themselves.

var mouse_pos: Vector2
var click_pressed := false
var click_released := false
var consumed := false


func capture(viewport: Viewport) -> void:
	mouse_pos = viewport.get_mouse_position()
	click_pressed = Input.is_action_just_pressed("click")
	click_released = Input.is_action_just_released("click")
	consumed = false


## Mark the click as handled. Systems ticked later will see it as gone.
## Deliberately not automatic: an edge case may let two systems read the
## same click before one consumes it.
func consume() -> void:
	consumed = true


## True when an unconsumed click landed on this control this tick. Does not consume.
func clicked_on(control: Control) -> bool:
	if consumed or not click_pressed:
		return false
	return control.is_visible_in_tree() and control.get_global_rect().has_point(mouse_pos)


## Unconsumed click anywhere (for world systems ticked after the UI).
func clicked() -> bool:
	return click_pressed and not consumed


## Where the click lands in 2D world space (accounts for the camera).
func world_pos(any_canvas_item: CanvasItem) -> Vector2:
	return any_canvas_item.get_global_mouse_position()
