<img src="media/logo.png" width="128" alt="Emberlore icon">

# Emberlore

A tiny World of Warcraft: Forever addon. Hover over a camp item, in your bags or placed at a campfire, and its tooltip gets one line with the camp benefit it gives, worded like the Camp Benefits buff and scaled to your level:

```
Camp Chair: Critical strike chance with all spells and attacks increased by 2%.
```

Tier 2 and 3 objects (Anvil, Field Guide, Fishing Hut...) show the benefit of their tier 1 object, which they also give. Whenever you have the Camp Benefits buff, Emberlore reads its exact wording and uses it from then on.

| Benefit | From | Level 60 |
| --- | --- | --- |
| Mana Well | Alchemy | Regenerate 29 mana every 5 sec |
| Sharpening Wheel | Blacksmithing | Strength increased by 34 |
| Enchanted Lute | Enchanting | Armor increased by 308, all stats by 13 and all resistances by 22 |
| First Aid Kit | First Aid | Stamina increased by 56 |
| Fish Bowl | Fishing | Stats increased by 8% |
| Incense Candle | Herbalism | Intellect increased by 25 |
| Camp Tent | Leatherworking | Rested experience increased to 5% of a level |
| Lodestone | Mining | Melee attack power increased by 90 |
| Camp Chair | Skinning | Critical strike chance with all spells and attacks increased by 2% |
| Faction Banner | Tailoring | Spirit increased by 32 |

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
