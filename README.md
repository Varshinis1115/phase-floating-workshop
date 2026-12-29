# Phase Floating Workshops

A small 2D project made with Godot 4.

## Run

Open `project.godot` in Godot, or run the project from the editor. The main
scene is `Scenes/MainMenu.tscn`.

Choose **Start** to enter the workshop. Move with A/D or the arrow keys, jump
with Space, and press Esc to return to the menu.

The workshop uses a fixed camera to show the whole 1280 x 720 room, with
placeholder side walls, a floor, and four platforms at different heights. The
player has smooth horizontal movement and collides with the room and platforms.
Click a siphon or gate, or use Q/E to cycle devices. Adjust siphon flow with the
slider or Up/Down; use Enter or the gate button to toggle a selected gate.

## Folders

- `Scenes/` contains the main menu and workshop scenes.
- `Scripts/` contains the scene behavior.
- `UI/` contains the shared interface theme.
