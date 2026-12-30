# Weather Bakery

A cozy game about baking the weather for a small village.

You play as a little cloud baker. Each day a villager tells you what they need, and you work out which weather would help, mix two ingredients and bake it. The weather you make appears in the kitchen windows.

## What makes it different

- You bake weather instead of food. Three ingredients combine into six kinds of weather.
- The puzzle is understanding the villager. Level 1 asks directly, Level 2 gives hints, and Level 3 uses riddles.
- There is no game over. A wrong bake or running out of time makes a villager sad and earns no heart, but the next day still comes.

## How to play

| Key | Action |
|---|---|
| Arrow keys | Walk |
| E | Pick up, mix and bake |
| Q | Drop what you are holding |
| R | Open or close the recipe book |

1. Read the villager's request.
2. Put two ingredients in the bowl.
3. Pick up the dough and put it in the oven.
4. Earn a heart if the weather is right.

There are 3 levels and 10 days. Each day has a 60 second timer, which stops while the dough is baking. A short tutorial plays the first time and can be skipped.

## Running the game

**Windows build:** extract the zip and open `weather_bakery.exe`.

**From source:** open `project.godot` in Godot 4.8 and press Play.

## Project structure

- `scenes/`: the title screen, kitchen, player, ingredients, bowl, oven, windows and music
- `scripts/`: one script for each main scene
- `assets/`: art, fonts, music and sound effects

The oven sends a `weather_baked` signal when it finishes. The windows and the game script both listen for it, so the view changes and the villager reacts.

## Credits

- **Music:** "Apple Cider" by Zane Little Music (CC0), from OpenGameArt
- **Font:** Pixel Operator, from the asset pack used in the Brackeys Godot tutorial
- **Engine:** Godot 4.8

## Use of AI

I used Claude (an AI assistant) while making this game:

- **Art and sound effects:** made with Claude.
- **Idea and design:** the inspo was to make a cozy game similar to the game "Good Pizza, Great Pizza". Had conversations with Claude to make it unique. I finalised the idea and told Claude to structure a plan on where to start from.
- **Code:** Claude explained Godot concepts, gave me partly completed outlines to fill in, and helped me find bugs. I typed, completed and tested the scripts myself.
