# Mp5 Tracker (WoW Classic Era)

A lightweight addon for World of Warcraft Classic Era that shows:

- Your MP5 (mana per 5 seconds)
- The next mana tick countdown
- The 5-second rule timer after spending mana
- A movable on-screen display

Useful for healers and casters who want better control over their mana regeneration.

# Features

- Accurate 5-second rule (starts when mana is actually spent)
- Detects real mana ticks (every 2s)
- Shows time until next tick
- Displays MP5 and MP1 in real time
- Movable UI frame

# Installation

Extract the addon into:

## Windows
```
World of Warcraft\_classic_era_\Interface\AddOns\Mp5_tracker
```

## macOS
```
/Applications/World of Warcraft/_classic_era_/Interface/AddOns/Mp5_tracker
```

Folder structure should look like:
```
Mp5_tracker/
  Mp5_tracker.toc
  Mp5_tracker.lua
```

Restart the game.

# Usage

Works automatically once installed.
Cast a spell to start the 5-second rule timer.
Drag the frame with the left mouse button to move it.

> Notes
> 
> Tick detection is based on real mana increases.
> 5-second rule begins when mana actually decreases (true Classic behavior).
> MP5 uses values from GetManaRegen().

# Example images
![Mp5 Tracker Example 1](example_1.png)

![Mp5 Tracker Example 2](example_2.png)
