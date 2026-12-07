# gateways
[![Data packs](https://img.shields.io/badge/See_more-data_packs-C7A978.svg)](https://github.com/itsschwer?tab=repositories&q=&type=&language=mcfunction&sort=)

A small data pack implementing the ability to place custom End Gateway blocks in any dimension for teleportation.

## Intention

This data pack aims to provide a balanced, survival-friendly way of placing custom End Gateway blocks that can be used to teleport large distances within the same dimension.

### Balancing

Each Gateway is one-way only, and requires that the player first travels to the desired location to capture the destination then travel to where they wish to place the Gateway.

To begin creating Gateways, players must first explore the world first to find Amethyst Shards. As Amethyst Shards are consumed when creating Gateways, players are incentivised to set up a renewable source of Amethyst Shards or ration their limited supplies.

Additionally, Gateways are dimension-locked, meaning that, for example, players can't abuse the Nether distance scaling to travel incredibly far by using Overworld positions for Nether Gateways.

> ~~*Note: the recipe for Lodestones was changed in 1.21.5 to require an Iron Ingot instead of a Netherite Ingot. This data pack replaces the Lodestone recipe to use an Amethyst Shard instead, to provide a similar level of balance across all versions of Minecraft this data pack supports.*~~

## Usage

1. Download:
    - [Repository as a `.zip`](https://github.com/itsschwer/gateways/archive/refs/heads/master.zip) *(Code > Download ZIP)*
    - [Release](https://github.com/itsschwer/gateways/releases) *(will need to unzip before installing into a save)*
2. Install into a save like any other data pack.
3. Open the advancement menu to the *schwer* tab to view the intended hints.

### Versions

This data pack was developed for 26.3 (data pack format 121) but should be compatible with versions using an equivalent or greater data pack format, barring breaking changes to commands or data packs.

> *This data pack was originally developed in 1.17 (data pack format 7) and updated to be compatible up to at least 1.20.1 (data pack format 15).*
>
> *While backwards compatibility was an ideal, later updates introduced many breaking changes and now the trade-off does not seem worth it (and the implementation of overlays seems messy).*
> - *1.20.5 (data pack format 41) — replaced item tags with components, among other changes*
> - *1.21 (data pack format 48) — changed folder names so would have to duplicate files for backwards compatibility*

## Mechanics

### Gateway Charges

Dropping an Amethyst Shard named either *Gateway Essence* or *Gateway Extract* on any ground with an air block above it will convert it into a *Gateway Charge*.

A *Gateway Charge* will remember the coordinates it was dropped at and the dimension it was dropped in. This information can be viewed by hovering over the item when in an inventory. Additionally, the colour of a *Gateway Charge*'s name corresponds with the dimension it was created in.

A *Gateway Charge* will also remember whether it was formed from a *Gateway Essence* or a *Gateway Extract*. This controls how the Gateway will teleport an entity travelling through it.
- A *Gateway Essence* will create a Gateway that uses the [default End Gateway teleportation logic](https://minecraft.fandom.com/wiki/End_gateway#Behavior), which searches for the highest full block starting from the north-west corner of an 11 by 11 vertical column centred on the Gateway to place entities *(north to south, west to east)*.
- A *Gateway Extract* will create a Gateway that positions entities that travel through it exactly to the set destination.

A *Gateway Charge*, *Gateway Essence*, or *Gateway Extract* can be reverted back into an Amethyst Shard by crafting itself.

### Custom Gateways

Dropping a *Gateway Charge* on top of a Lodestone in the same dimension the *Gateway Charge* was created in will create a Gateway block, replacing the Lodestone.

This Gateway then functions like a regular End Gateway block, teleporting entities that enter it to the set destination.

A Gateway can be reverted back into a Lodestone by igniting a block of TNT directly above the Gateway *(the explosion will be nullified)*.

## Functions
*Split between 'Available' (i.e. fine to call using `/function`) and 'Internal' (not intended to be called by `/function`).*

*Ordered alphabetically.*

### Available

#### `clean`
- Resets scoreboard variables (`0`, `match`) for objective `sgw_score`
- Removes contents `Dimension`, `Placement`, `X`, `Y`, `Z`, `Thrower`, `Candidate` from storage `sgw_store`

Also run internally when a *Gateway Charge* is created or consumed.

#### `clear`
Removes the presence of this data pack by:
- Clearing the scheduled `tick` function
- Running `clean`
- Removing the `sgw_score` scoreboard objective

All existing Gateways will remain and continue to be functional.
<br/>
All existing *Gateway Charges* will remain but cease to be functional (until the data pack is reloaded).

### Internal
*Note:* Gateway Charges *are defined by the existence of `Item.components."minecraft:custom_data".Placement`.*

#### `bottle_gateway`
Handles the conversion of *Gateway Essences* and *Gateway Extracts* into *Gateway Charges*.

Run from `tick` when a single (i.e. non-stacked) Amethyst Shard named either *Gateway Essence* or *Gateway Extract* lands on ground with an air block above it.

#### `grant_advancement`
Handles the logic for granting an advancement to the player who dropped the *Gateway Charge* in creating a Gateway.

Run from `place_gateway`.

#### `load`
Sets up this data pack by adding the `sgw_score` scoreboard objective and starting the `tick` loop.

Called through Minecraft's *`load.json`*.

#### `place_gateway`
Handles the creation of Gateways, consuming a *Gateway Charge*, and granting an advancement to the player responsible (if applicable).

Run from `tick` when a single (i.e. non-stacked) *Gateway Charge* lands on a Lodestone in the same dimension it was created in.

#### `tick`
The main update loop. Handles the conversion of *Gateway Essences* and *Gateway Extracts* into *Gateway Charges*, as well as the creation of custom Gateways.

Initialises from `load`.

#### `tnt_gateway`
Handles the reversion of Gateways to Lodestones when TNT is lit directly above a Gateway, consuming the TNT (no explosion).

Run from `tick` on lit TNT.

## References
*(Roughly in personal use order)*
- [tradesteal](https://github.com/itsschwer/tradesteal)
    - *Used as a base. Also contains further, indirect references.*
- [Minecraft Wiki](https://minecraft.fandom.com/wiki/Minecraft_Wiki)
    - *Used as a reference for various NBT data and commands*
- [Papi's Potions](https://www.planetminecraft.com/data-pack/papi-s-potions/)
    - *Used as a reference for predicates and dynamic item lore*
- [MCStacker](https://mcstacker.net/)
    - *Used to get basic syntax for `/setblock` with sign text*
- [u/TinyBreadBigMouth — Compare NBT strings](https://old.reddit.com/r/MinecraftCommands/comments/a3kg1x/most_efficient_way_to_compare_strings_in_114/)
    - *Provided a method of conditionally executing commands depending on NBT comparison*
- [Misode's Technical Changelog](https://misode.github.io/changelog?tags=breaking)
