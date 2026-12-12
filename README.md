# Vales de Aurora

Fantasy RPG prototype by Fernando Vidal Porto. The full game includes character classes, NPC dialogue/routes, interactive props, weather and combat effects.

## Runnable weather study
`demo/` is a new minimal scene that runs the original weather controller and sky shader without the full RPG asset bundle. It is deliberately labeled as a technical study, not the full game.

Open `demo/project.godot` with Godot 4.7.2 and press F5. Rain and daylight cycle automatically; no online service or credentials are required.

```powershell
godot --headless --editor --path demo --import
godot --path demo
godot --headless --path demo --quit-after 120
```

For a compiled export, install matching Godot export templates, add a Windows Desktop/Web preset under Project → Export and export outside the source tree. The downloadable Windows package also supplies the official runtime and a launcher.

The root scripts are additional source excerpts. The interaction excerpt requires the animated house and its named nodes from the full RPG. The full RPG is not included, so reviewers can reproduce the weather study but cannot build the full RPG from this repository.
