# Emberlore

A small World of Warcraft: Forever addon that shows the buff a camp item gives, right in its tooltip.

Hover over a camp item (Sharpening Wheel, Fish Bowl, Camp Chair...) and the tooltip shows:

- Its profession and tier
- The buff you get by sitting at a campfire where it's placed (1 hour), for example `+34 Strength`
- The class buff it doesn't stack with, for example Strength of Earth Totem
- The extra function of tier 2 and 3 items (Repair Bot, Greenhouse, Fishing Hut...); they also keep their profession's tier 1 buff

Campfire kits show how many camp item slots their fire has (Basic 3, Journeyman 5, Expert 10). The same lines show on placed camp objects and on the Basic Campfire spell.

| Profession | Tier 1 item | Buff (level 60) |
| --- | --- | --- |
| Alchemy | Mana Well | 29 mana every 5 sec |
| Blacksmithing | Sharpening Wheel | +34 Strength |
| Enchanting | Enchanted Lute | +13 all stats, +308 armor, +22 all resistances |
| First Aid | First Aid Kit | +56 Stamina |
| Fishing | Fish Bowl | +8% all stats |
| Herbalism | Incense Candle | +25 Intellect |
| Leatherworking | Camp Tent | Rested XP up to 5% of a level |
| Mining | Lodestone | +90 melee attack power |
| Skinning | Camp Chair | +2% critical strike chance |
| Tailoring | Faction Banner | +32 Spirit |
| Engineering | Reagent Bot | No buff (reagent vendor) |

Flat values are level 60 values and are lower at lower levels; the percentage buffs are the same at every level.

## Install

Copy the `Emberlore` folder into:

```
World of Warcraft\_forever_\Interface\AddOns\
```

Then restart the game.

## Missing item?

Type `/emberlore` to turn on debug mode, hover over the item, and open an issue with the item and spell ID it prints in chat.

## License

MIT
