<img src="media/logo.png" width="128" alt="Emberlore icon">

# Emberlore

A tiny World of Warcraft: Forever addon. Hover over a camp item, in your bags or placed at a campfire, and its tooltip gets one line with the camp benefit it gives, worded like the Camp Benefits buff and scaled to your level:

```
Camp Chair: Critical strike chance with all spells and attacks increased by 2%.
```

Tier 2 and 3 objects (Anvil, Field Guide, Fishing Hut...) show the benefit of their tier 1 object, which they also give. Whenever you have the Camp Benefits buff, Emberlore reads its exact wording and uses it from then on.

## Screenshots

![Lodestone at a campfire](media/screenshots/lodestone.png)

![Incense Candle tooltip](media/screenshots/incense-candle.png) ![Enchanted Lute tooltip](media/screenshots/enchanted-lute.png)

## Camp items

Every item Emberlore recognises, the spell it casts when placed, and the line it adds to the tooltip. Flat values are lower below level 60; the percentages are the same at every level. Campfire kits, Engineering bots and workbench, Cookie's Feast and the Iron Oven give no camp benefit, so they get no line.

| Item | Item ID | Spell ID | Line shown in game (level 60) |
| --- | --- | --- | --- |
| Mana Well | [279956](https://www.wowhead.com/forever/item=279956) | [1307259](https://www.wowhead.com/forever/spell=1307259) | Mana Well: Regenerate 29 mana every 5 sec. |
| Fermenter | [279970](https://www.wowhead.com/forever/item=279970) | [1307242](https://www.wowhead.com/forever/spell=1307242) | Mana Well: Regenerate 29 mana every 5 sec. |
| Alchemy Laboratory | [279990](https://www.wowhead.com/forever/item=279990) | [1307172](https://www.wowhead.com/forever/spell=1307172) | Mana Well: Regenerate 29 mana every 5 sec. |
| Sharpening Wheel | [279944](https://www.wowhead.com/forever/item=279944) | [1307392](https://www.wowhead.com/forever/spell=1307392) | Sharpening Wheel: Strength increased by 34. |
| Anvil | [279988](https://www.wowhead.com/forever/item=279988) | [1307175](https://www.wowhead.com/forever/spell=1307175) | Sharpening Wheel: Strength increased by 34. |
| Master Forge | [279955](https://www.wowhead.com/forever/item=279955) | [1307261](https://www.wowhead.com/forever/spell=1307261) | Sharpening Wheel: Strength increased by 34. |
| Enchanted Lute | [279976](https://www.wowhead.com/forever/item=279976) | [1307234](https://www.wowhead.com/forever/spell=1307234) | Enchanted Lute: Armor increased by 308, all stats by 13 and all resistances by 22. |
| Arcane Salvager | [279985](https://www.wowhead.com/forever/item=279985) | [1307223](https://www.wowhead.com/forever/spell=1307223) | Enchanted Lute: Armor increased by 308, all stats by 13 and all resistances by 22. |
| Arcane Forge | [279987](https://www.wowhead.com/forever/item=279987) | [1307176](https://www.wowhead.com/forever/spell=1307176) | Enchanted Lute: Armor increased by 308, all stats by 13 and all resistances by 22. |
| Incense Candle | [279962](https://www.wowhead.com/forever/item=279962) | [1307251](https://www.wowhead.com/forever/spell=1307251) | Incense Candle: Intellect increased by 25. |
| Greenhouse | [279964](https://www.wowhead.com/forever/item=279964) | [1307248](https://www.wowhead.com/forever/spell=1307248) | Incense Candle: Intellect increased by 25. |
| Seed Hybridizer | [279947](https://www.wowhead.com/forever/item=279947) | [1307387](https://www.wowhead.com/forever/spell=1307387) | Incense Candle: Intellect increased by 25. |
| Camp Tent | [279978](https://www.wowhead.com/forever/item=279978) | [1307230](https://www.wowhead.com/forever/spell=1307230) | Camp Tent: Rested experience increased to 5% of a level. |
| Tanning Rack | [279941](https://www.wowhead.com/forever/item=279941) | [1307395](https://www.wowhead.com/forever/spell=1307395) | Camp Tent: Rested experience increased to 5% of a level. |
| Sewing Machine | [279945](https://www.wowhead.com/forever/item=279945) | [1307391](https://www.wowhead.com/forever/spell=1307391) | Camp Tent: Rested experience increased to 5% of a level. |
| Lodestone | [279960](https://www.wowhead.com/forever/item=279960) | [1307254](https://www.wowhead.com/forever/spell=1307254) | Lodestone: Melee attack power increased by 90. |
| Rock Garden | [279948](https://www.wowhead.com/forever/item=279948) | [1307386](https://www.wowhead.com/forever/spell=1307386) | Lodestone: Melee attack power increased by 90. |
| Molten Foundry | [279952](https://www.wowhead.com/forever/item=279952) | [1307264](https://www.wowhead.com/forever/spell=1307264) | Lodestone: Melee attack power increased by 90. |
| Camp Chair | [279979](https://www.wowhead.com/forever/item=279979) | [1307229](https://www.wowhead.com/forever/spell=1307229) | Camp Chair: Critical strike chance with all spells and attacks increased by 2%. |
| Field Guide | [279969](https://www.wowhead.com/forever/item=279969) | [1307243](https://www.wowhead.com/forever/spell=1307243) | Camp Chair: Critical strike chance with all spells and attacks increased by 2%. |
| Trapper's Workbench | [279938](https://www.wowhead.com/forever/item=279938) | [1307397](https://www.wowhead.com/forever/spell=1307397) | Camp Chair: Critical strike chance with all spells and attacks increased by 2%. |
| Faction Banner (Horde) | [279972](https://www.wowhead.com/forever/item=279972) | [1307240](https://www.wowhead.com/forever/spell=1307240) | Faction Banner: Spirit increased by 32. |
| Faction Banner (Alliance) | [279973](https://www.wowhead.com/forever/item=279973) | [1307239](https://www.wowhead.com/forever/spell=1307239) | Faction Banner: Spirit increased by 32. |
| Spinning Wheel | [279943](https://www.wowhead.com/forever/item=279943) | [1307393](https://www.wowhead.com/forever/spell=1307393) | Faction Banner: Spirit increased by 32. |
| Loom | [279959](https://www.wowhead.com/forever/item=279959) | [1307255](https://www.wowhead.com/forever/spell=1307255) | Faction Banner: Spirit increased by 32. |
| First Aid Kit | [279968](https://www.wowhead.com/forever/item=279968) | [1307244](https://www.wowhead.com/forever/spell=1307244) | First Aid Kit: Stamina increased by 56. |
| Toxin Study | [279940](https://www.wowhead.com/forever/item=279940) | [1307396](https://www.wowhead.com/forever/spell=1307396) | First Aid Kit: Stamina increased by 56. |
| Plague Doctor's Laboratory | [279951](https://www.wowhead.com/forever/item=279951) | [1307265](https://www.wowhead.com/forever/spell=1307265) | First Aid Kit: Stamina increased by 56. |
| Fish Bowl | [279967](https://www.wowhead.com/forever/item=279967) | [1307245](https://www.wowhead.com/forever/spell=1307245) | Fish Bowl: Stats increased by 8%. |
| Fishing Rack | [279965](https://www.wowhead.com/forever/item=279965) | [1307247](https://www.wowhead.com/forever/spell=1307247) | Fish Bowl: Stats increased by 8%. |
| Fishing Hut | [279966](https://www.wowhead.com/forever/item=279966) | [1307246](https://www.wowhead.com/forever/spell=1307246) | Fish Bowl: Stats increased by 8%. |

## Install

Copy the `Emberlore` folder into:

```
World of Warcraft\_forever_\Interface\AddOns\
```

Then restart the game.

## Missing object?

Type `/emberlore` to turn on debug mode, hover over the object, and open an issue with the name it prints in chat.

## License

MIT
