# Roblox tech showcase

MineForge is written in Luau with strict type checking, in more than 100 scripts. This page shows how six parts work. The files in [`code/`](code) are short examples based on the game. They are not the full game, and the numbers in them are examples.

[Back to the game report](README.md)

| Topic | Roblox features | File |
| --- | --- | --- |
| [1. The server decides](#1-the-server-decides) | RemoteEvent | [DashService.luau](code/DashService.luau) |
| [2. Hits without physics](#2-hits-without-physics) | Vector3 | [HitShape.luau](code/HitShape.luau), [test](code/HitShape.test.luau) |
| [3. Fair minigames at any frame rate](#3-fair-minigames-at-any-frame-rate) | Plain Luau | [TimingRing.luau](code/TimingRing.luau) |
| [4. Sound with an echo](#4-sound-with-an-echo) | AudioPlayer, AudioEmitter, AudioListener, Wire | [SoundGraph.luau](code/SoundGraph.luau) |
| [5. Walls that are not ladders](#5-walls-that-are-not-ladders) | CollectionService, HumanoidStateType | [LadderOnlyClimbing.luau](code/LadderOnlyClimbing.luau) |
| [6. Keys that players can change](#6-keys-that-players-can-change) | InputContext, InputAction, InputBinding | [RebindableKeys.luau](code/RebindableKeys.luau) |

## 1. The server decides

A player's device can be changed by a cheater, so it is never trusted with anything that matters. The device asks, and the server decides.

```mermaid
sequenceDiagram
    participant P as Player's device
    participant S as Server
    participant O as Other players
    P->>P: Move right away, so it feels instant
    P->>S: "I dashed in this direction"
    S->>S: Is this a real direction? Is it ready again?
    S->>O: Show the wind and dust
```

One small detail matters here. Connections are uneven, so a fair player's request can arrive slightly early. The server accepts it, but moves the next dash back by the same amount. Asking faster never gives more dashes:

```lua
readyAt[player] = math.max(now, ready) + COOLDOWN
```

## 2. Hits without physics

Every weapon has a pattern: a cone for swings, or a line for thrusts. The game works out hits with plain geometry instead of invisible parts that touch things.

- **It is exact.** A big enemy is hit at its skin, not only at its middle.
- **It is easy to test.** The code needs no game world, so [a test](code/HitShape.test.luau) can check it in an instant.

## 3. Fair minigames at any frame rate

If a minigame moves forward once per frame, a fast computer and a slow phone play different games. So time is cut into small, equal slices:

```lua
game.pressed = game.pressed or pressed -- a very short frame may contain no slice
game.left += math.min(deltaTime, 0.25)
while game.left >= SLICE do
	game.left -= SLICE
	step(game)
	game.pressed = false
end
```

The rules know nothing about the screen. That made the forging lesson possible: the game can play a step by itself to show it, using the same rules as the player.

## 4. Sound with an echo

The game uses Roblox's newer audio objects, which are connected with wires like real sound equipment:

```mermaid
flowchart LR
    A[AudioPlayer] --> B[AudioEmitter]
    B -. through the air .-> C[AudioListener]
    C --> D[AudioReverb]
    D --> E[AudioFader]
    E --> F[AudioDeviceOutput]
```

Each slider in the settings moves one fader. When you walk into the cave, the reverb switches on, and the sounds around you get an echo.

## 5. Walls that are not ladders

Low-poly rock has many small edges. Roblox takes them for the rungs of a ladder, so characters started climbing the cave walls.

The fix is short: climbing is switched off, except next to a part with the tag `Ladder`. Adding a new ladder needs no code, only the tag.

## 6. Keys that players can change

The game never asks "was Q pressed?". It asks "was Dash pressed?". Roblox's Input Action System connects the action to a key, so changing a key means changing one object. The same action also works with a gamepad button.

## Other parts, in short

- **The land** is a set of low-poly meshes made by code from a description of hills, paths and caves.
- **The village and the props** are built by code when a server starts. A checker then walks the main route with rays and warns about missing floors, low ceilings and water in the wrong place.
- **Saves** are checked when they load, so an old or damaged save does not break the game. Automatic tests also cover saves from older versions.
- **Phones and computers** share the same windows, but the layout changes with the size of the screen.

![The phone layout, with fewer and rounder buttons](images/phone.jpg)
