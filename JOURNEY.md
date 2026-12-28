# The journey of making MineForge

MineForge went from nothing to a playable game in three days. Almost every good change came from playing it and noticing that something felt wrong.

[Back to the game report](README.md)

## Day 1: make it work

The first version had the whole loop: walk into the cave, mine, forge, fight, sell and upgrade. It worked, but it was plain. Weapons and tools were built from simple blocks, and forging was one short minigame.

Playing it showed what mattered most to me. I did not want a game with a hundred systems. I wanted two things to feel good: **forging** and **fighting**. Everything else had to support them.

## Day 2: make it mine

Forging became five steps, so that a weapon feels like something you made and not something you clicked. There were now ten weapon types, each with its own swing.

But the weapons still looked like blocks, and I did not like that. We made two samples first, a katana and an anvil, to see if a better style was possible. It was, so all the weapons and armor were made again.

Then I wrote a long list and we worked through it: livelier mining, a second question before you sell something, daily quests, a cave area just for fighting, and a rare ore that makes you walk faster.

### Playing it for real

I published the game privately and played it inside Roblox for the first time. Then I wanted someone else to test it, and that was harder than I expected. I went through page after page of settings, and the game still did not let the tester in. In the end, what worked was adding the tester as a collaborator.

### "New players have no idea what to do"

I knew where everything was. A new player did not. They arrived on the island and just stood there.

So the island got an old blacksmith who gives you your first tasks, and a glowing arrow that leads you to him. The villagers came next, and with them a hidden story. I did not want to explain it all at once. You find it in pieces, and one question in it has no answer yet. That is on purpose.

## Day 3: make it feel right

### The ground

Roblox's built-in ground did not fit the rest of the game, and I found it ugly. We compared two options with pictures from the same spot and chose the low-poly one.

| Before | Early test of the new style |
| --- | --- |
| ![The old ground, soft and blurry](images/ground-before.jpg) | ![The new ground, with clear low-poly shapes](images/ground-after.jpg) |

The new ground brought a new problem. Characters started climbing the cave walls, because Roblox took the sharp edges for ladders. [The fix is in the tech showcase](TECH.md#5-walls-that-are-not-ladders).

### The screen

I also did not like the interface. Buttons were too big, there were too many of them, and the chat covered the view. We put the menus into one backpack and added a settings window, so that players can decide for themselves.

### Forging was still confusing

The guide could bring players to the forge, but some of them still did not know how to forge. Text was not enough. Now the game shows each step first, and nothing counts until you press Start.

### The fun part

The defeat screen was meant to be simple: go dark, show a line, come back. Then I thought it should sometimes make fun of you. That is how "Skill issue" got into the game. There is an even rarer one, but I will not say what it is.

## Rules I kept

- **No spending money.** If something cost money, we skipped it and found another way.
- **Learn from other games, but do not copy them.** Names, icons, models and story are our own.
- **Agree first, then build.** For big changes, the idea was repeated back to me before any work started.

## How I worked with AI

I did not write the code myself. Claude, an AI assistant, wrote and tested it. My part was to decide what the game should be, play it, and say what was wrong.

That does not mean it was automatic. The AI could check whether something worked. It could not tell me whether it was ugly, confusing or boring. Those answers came from playing.

## What I take from it

1. **Watch a new player.** What is obvious to the maker is not obvious to anyone else.
2. **Show, don't tell.** One example teaches more than three lines of text.
3. **Try a small sample first.** Two pictures side by side settle a question faster than a long discussion.
4. **Every fix can bring a new problem.** Play again after each change.
