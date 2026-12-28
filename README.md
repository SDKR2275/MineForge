# MineForge

game link: https://www.roblox.com/games/118328040582074/mineforge

**English** | [简体中文](README.zh-CN.md)

**Mine it. Forge it. Fight with it.**


MineForge is a Roblox game about making your own weapons by hand. On a quiet little island, you walk into a dark cave to mine ore. You bring it back, forge it into a weapon, and carry that weapon deeper into the cave.

![The whole island: the village in front, and the mountain with the cave behind it](images/island.jpg)

**More to read**

- [The journey](JOURNEY.md): how the game was made, what went wrong, and what changed
- [Roblox tech showcase](TECH.md): how some parts work, with code you can read

## What I want players to feel

- **Proud:** I made this weapon with my own hands.
- **Warm:** the village has a forge, a campfire and lit windows. It should feel like home.
- **Curious:** the cave is dark, but ore glows in the distance. Just a little deeper.
- **Stronger:** you start with a wooden sword and end up with a greatsword you forged yourself.
- **Amused:** now and then, the game makes a joke.

It is not a horror game, and there is no blood. The art is low-poly, with the orange of fire against the dark blue and grey of the cave.

## How to play

```mermaid
flowchart LR
    A["<b>Mine</b><br>Find ore in the cave"] --> B["<b>Forge</b><br>Make weapons and armor by hand"]
    B --> C["<b>Fight</b><br>Beat the creatures in the cave"]
    C --> D["<b>Go deeper</b><br>Rarer ore, stronger enemies"]
    D --> A
```

Sell ore and gear for coins, then buy a better pickaxe to break harder rock.

![The start of the game, with an arrow that leads to the old blacksmith](images/village.jpg)

## Features

### Forging by hand

In many games, you press one button and get a weapon. Here, you do the work in five steps: smelt, pour, hammer, quench and polish. The better you do it, the stronger the result. In a hurry? You can skip steps, but the quality will be lower.

![Hammering hot metal on the anvil. The first time, the game shows each step before you try it](images/forge.jpg)

There are ten weapon types and three armor pieces. Each weapon has its own speed, reach and swing.

![Five of the ten weapon types](images/weapons.jpg)

### A cave that gets harder

The cave has several areas, each with its own look, ore and creatures. The deeper you go, the rarer the ore and the stronger the enemies. One area is made only for fighting.

![The first area of the cave, with a slime and a goblin](images/cave.jpg)

### Villagers and a hidden story

Six people live on the island, and each has a personality and something they need. The old blacksmith shows new players around. Tamsin, at the cave entrance, has new quests every day.

Something happened on this island long ago, but nobody tells you all of it. Talk to people, find the old diary pages in the cave, and put the story together yourself.

![The six villagers](images/people.jpg)

### Made to fit the player

Players can change button size, window size, keys, sound and visual effects. Computers and phones have different screen layouts.

![The phone layout](images/phone.jpg)

### Small surprises

When you are defeated, the screen slowly goes dark and shows a line of text. Most of the time it is a normal one. Sometimes it is not so kind.

![A dark screen with the words "Skill issue"](images/death.jpg)

## How it was made

| Date | What was finished |
| --- | --- |
| 26 December 2026 | Version 1: island, cave, mining, forging, fighting and shop |
| 27 December 2026 | Version 2: five-step forging, new weapon and armor models, dash, daily quests, fighting area, guide for new players, villagers and story |
| 28 December 2026 | New interface, settings, new ground, sound, forging lesson and defeat screen |

I was responsible for the ideas, the design direction, the decisions and the playtesting. The code was written and tested by Claude, an AI assistant, following my requests. The weapon and armor models were made with Roblox's AI tools. The sounds come from Roblox's free audio library.

## Problems and solutions

| Problem | Solution |
| --- | --- |
| New players did not know what to do | An old blacksmith and a glowing arrow lead them step by step |
| New players could not work out how to forge | The first time, the game shows each step before the player tries it |
| Weapons built from blocks did not look good | All weapon and armor models were made again |
| Roblox's built-in ground did not fit the style | It was replaced with low-poly ground |
| Buttons were too big and the screen was messy | Menus moved into a backpack, and a settings window was added |
| On a phone, the lesson card covered the controls | Small screens got their own layout |
| It was hard to see when the dash was ready again | A clear cooldown sign was added |

## Where it stands now

The game can be played from the start. For now, it is open to invited testers only.

- **Tested:** playing alone on a computer, including mining, forging, fighting, quests, the shop and settings. The phone layout was checked on a simulated phone screen.
- **Not tested yet:** a real gamepad, and two or more people playing together.

## What comes next

1. Test with two players together.
2. Make the game icon and the pictures for the game page.
3. Adjust the difficulty and the sounds, based on what players say.
4. Add new content if the game needs it.

---
inspired by the forge.

https://www.roblox.com/games/76558904092080/The-Forge

tech support: https://github.com/junhei0216

---
## License & Credit

This project uses the [MIT License](LICENSE).

If you use code from here, I would love a mention in your game, website or description:

```markdown
Some code from [MineForge by SDKR2275](https://github.com/SDKR2275/MineForge)
```

This is not required, but I would really appreciate it!
