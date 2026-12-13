# Cosmic Star

Cosmic Star is a short, two-level pixel-art space shooter made in Godot. You pilot a ship at the bottom of the screen, dodge incoming shots, and shoot down enemy ships as they move toward you.

## How to play

Choose **Play** from the main menu to start Level 1. Enemies appear over time, and some fire back. Move along the bottom of the screen to line up your shots and avoid theirs. Shoot down every enemy before any reach the bottom to win the level. After Level 1, select **Next Level** to play Level 2.

### Controls

| Key | Action |
| --- | --- |
| Left Arrow | Move left |
| Right Arrow | Move right |
| Space | Shoot |

## Screenshot

<img width="491" height="456" alt="Cosmic Star gameplay" src="https://github.com/user-attachments/assets/99c4969e-8f9d-49ed-9d5a-112dfe06b474" />

## Getting started

To run the game from source, install **Godot 4.7.2**, the version I used to test it.

1. Download this repository as a ZIP and unzip it, or clone the repository.
2. Open the Godot Project Manager and import `project.godot` from the project folder.
3. Open the project and press **F5**.

## Development

I built this project to practice 2D game development in Godot. I worked on ship movement, projectile collisions, enemy spawning, and transitions between the levels and menus. I used AI for pixel-art references, debugging help, and some code snippets.

## Known issue

If an enemy reaches the bottom and you destroy all the remaining ships, the current build can leave the level running without showing a result screen. Restart the game to try again.
