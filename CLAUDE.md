# Architecture Rules

Godot 4.6, GDScript, static typing everywhere. Organize by feature, not by
type: `Player/` holds the player's scripts, scenes, art, and sounds together.
No global `scripts/` or `scenes/` folders. Shared assets go in the closest
common ancestor folder.

## Explicit lifecycle — the core rule

Engine callbacks (`_ready`, `_process`, `_physics_process`, `_input`) run in
an order nobody can see. Therefore only the scene root ([Core/app_root.gd](Core/app_root.gd))
implements them. Everything else:

- **Creation:** whoever creates or owns a node calls `initialize(...)` on it,
  passing its dependencies. A node is unusable before that. Bad init = clean
  stack trace to the caller.
- **Per-tick:** the root's `_physics_process` calls `tick_game(delta, input)`
  down the tree; owners tick their children in explicit order. The root's
  `_process` calls `tick_visual(delta)` the same way for render-rate visual
  smoothing only (camera follow etc.), never gameplay state.
- `tick_game` bodies contain **no logic** — only ordered calls to
  single-purpose functions, readable as plain English. State resolution
  (deaths, win/lose) happens at its explicit slot late in the root's tick, so
  "hit twice, died twice" races are structurally impossible.
- **Exception:** tweens, particles, and UI/visual animation may use engine
  machinery freely — cosmetics only.

## Input

No `_gui_input`, no `pressed` signals driving logic, no propagation. The root
captures clicks into an [InputState](Core/input_state.gd) each tick; systems
query it in tick order (UI before world) and `consume()` what they handle.
Buttons keep default `mouse_filter` so hover/press *visuals* still work, but
logic only ever comes from `input.clicked_on(button)` inside a tick.

## State machines

Create machines from the script templates in [script_templates/Node/](script_templates/Node/)
(New Script → template). Each machine is its own self-contained script with
typed context fields — never subclass a shared StateMachine per entity.
States extend [State](Core/StateMachine/state.gd) via the State template.
Never hard-code a transition: export a `State` hook per outcome
(`@export var on_in_range: State`), wire it in the inspector, and call
`request_transition(on_in_range)`. Unwired hook = stay.

## Scenes & UI

- Every distinct thing gets its own scene, inheriting a base scene for common
  parts. Never one "perfectly general" scene configured by data — the first
  exception ruins it.
- Author UI simple and hard-coded, with everything **visible in the editor**;
  the owner's `initialize()` hides what shouldn't show at runtime.

## Spine

Never use `SpineSprite` directly — one wrapper per skeleton owns all
animation/skin name strings as constants. Pattern: [Docs/spine.md](Docs/spine.md).

## Testing (GUT)

Every function except `tick_*` must be testable: one job, no hidden
dependencies. Write behavior tests (`test_*.gd` extending `GutTest`) in the
feature folder next to the code, like [Example/Health/](Example/Health/).
Run headless: `godot --headless -s addons/gut/gut_cmdln.gd`.
