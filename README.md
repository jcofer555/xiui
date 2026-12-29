# XIUI (Ashita v4 addon for HorizonXI)

Replaces parts of the Final Fantasy XI interface with movable, resizable, themed windows, all set up from one config menu.
This is a customized copy of [tirem/XIUI](https://github.com/tirem/XIUI) set up for HorizonXI. Current version: 1.8.4.

## Install

1. Copy the `XIUI` folder into `HorizonXI\Game\addons\` so you have `HorizonXI\Game\addons\XIUI\XIUI.lua`.
   The `submodules` folder is needed too. It is part of this repository, so a normal download or clone includes it.
2. In game, type `/addon load xiui`.
3. To load it every time, add `/addon load xiui` to `HorizonXI\Game\scripts\default.txt`.

To update, replace the files and type `/addon reload xiui`. Your settings are kept in
`HorizonXI\Game\config\addons\xiui\`, with profiles in its `profiles` folder and backups in `backups`.

## The config menu (`/xiui`)

Pick a page on the left. Each page has a settings tab and a color tab. Most windows show a preview while the menu is open,
and you can drag them to where you want them. **Lock HUD Position** on the Global page stops them from moving.

| Page | What it controls |
| --- | --- |
| Global | Settings shared by every window, such as locking positions and hiding during events |
| Player Bar | Your HP, MP and TP |
| Target Bar | Target name, HP and distance, the subtarget, and mob info (levels, detection, resistances) |
| Enemy List | Mobs you or your party are fighting, with their targets and debuffs |
| Party List | Your party and both alliance parties, with buffs, jobs, distance and cast bars |
| Exp Bar | Experience, limit points and mastery |
| Gil Tracker | Your gil and gil per hour |
| Inventory | Free slot trackers for inventory, satchel, locker, safe, storage and wardrobe |
| Satchel | A bag window with search, item tooltips and storage slip viewers |
| Cast Bar | Your own casting progress |
| Cast Cost | MP cost and recast of the spell or ability picked in the game menu |
| Pet Bar | Avatar, charmed pet, jug pet, automaton or wyvern, with ability timers and the pet's target |
| Phantom Roll | Corsair roll tracker (off by default) |
| Notifications | Pop-ups for items, gil, invites and similar events |
| Treasure Pool | Items in the pool, with timers and lots |
| Hotbar | Keyboard hotbars and a controller crossbar, with macros, palettes and skillchain highlights |
| Ready Check | Asks your party if they are ready and shows the answers |

### Profiles

Settings are saved in named profiles. Use the profile controls in the menu to make, copy, rename and delete them, or switch with `/xiui profile <name>`.
Upper or lower case doesn't matter and names can contain spaces.

## Commands

`/xiui help` lists the commands in game.

| Command | What it does |
| --- | --- |
| `/xiui` | Open or close the config menu |
| `/xiui help` | List all commands (also `commands`, `cmds`, `?`) |
| `/xiui partylist` | Show or hide the party list |
| `/xiui macro` | Open or close the macro palette |
| `/xiui keybinds [bar]` | Open the keybind editor |
| `/xiui tp` | Show or hide the treasure pool window |
| `/xiui lot` | Lot on everything in the pool |
| `/xiui pass` | Pass on everything in the pool |
| `/xiui gil reset` | Restart gil tracking |
| `/xiui satchel [config]` | Show or hide the satchel windows, or open their settings |
| `/satchel` | Same as `/xiui satchel`, when **Override /satchel** is turned on (off by default) |
| `/xiui hotbar <bar> <slot>` | Use a hotbar slot (this is what keybinds run) |
| `/xiui save` | Save settings now |

**Palettes.** Add `crossbar` to the end of the commands marked * to use them on the crossbar.

| Command | What it does |
| --- | --- |
| `/xiui palette` | Open the palette manager |
| `/xiui palette <name> [bar\|all\|crossbar]` | Switch to a named palette |
| `/xiui palette next` * | Next palette |
| `/xiui palette prev` * | Previous palette |
| `/xiui palette first` * | First palette |
| `/xiui palette list` * | List palettes |
| `/xiui palette help` | Show palette help |

**Profiles**

| Command | What it does |
| --- | --- |
| `/xiui profile <name>` | Switch to a profile |
| `/xiui profile next` | Next profile |
| `/xiui profile previous` | Previous profile |
| `/xiui profile reset` | Open the reset settings popup |
| `/xiui profile sync` | Pick up profile files added or removed on disk |

**Ready check**

| Command | What it does |
| --- | --- |
| `/readycheck` | Send a ready check to party chat |
| `/readycheck sound <file>` | Set the sound file |
| `/readycheck volume <0-150>` | Set the sound volume |
| `/readycheck debug` | Print chat lines while a check runs |

### If a window is off screen

Type `/xiui recover enable` first, since the other recover commands are off until you do. It lasts for the session.

| Command | What it does |
| --- | --- |
| `/xiui recover <module>` | Move one window to the top left, such as `playerbar`, `partylist` or `hotbar` |
| `/xiui recover all` | Move every window to the top left |
| `/xiui recover config` | Move the config menu to the top left |
| `/xiui recover help` | Move the command list to the top left |

### Test commands

`/xiui testnotif [type]`, `/xiui testpool10`, `/xiui testpool25`, `/xiui testpoolonly` and `/xiui testtoastsonly` show made-up
notifications and pool items, which helps when placing those windows.

## On HorizonXI

`HzLimitedMode` near the top of `XIUI.lua` is on in this copy. With it on:

- Enemy cast bars, click to target in the enemy list, and the Lot All button in the pool window are turned off.
- Satchel sorting only changes what you see, and the right-click menu on an item only has **Sort Bag**.
- Debuff times, pet data, skillchains and mob info use HorizonXI values.

## Window snapping

The config menu reports its place to jcofer555's other addons (eventtracker, mapnotes, xmacro, infomanager), so their windows can snap to its edges.

## Credits

- XIUI by tirem and Team XIUI, MIT License (the full text is at the top of `XIUI.lua`).
- Ready Check is adapted from the standalone ReadyCheck addon by Lydya.
- Mob data from [mobdb](submodules/mobdb) by ThornyFFXI, MIT License, with [HorizonXI Dynamis data](submodules/mobdb_horizon).
- Extra action icons from [xiui-icons](submodules/xiui-icons), GPL v3.
