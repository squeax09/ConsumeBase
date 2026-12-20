# ConsumeBase
This is a simple template mod meant to work with the [Malverk](https://github.com/Eremel/Malverk) texture pack mod for Balatro.

## How do I even install Malverk or this?
Firstly, to even set up mods to begin with, you'll need to install the [Lovely](https://github.com/ethangreen-dev/lovely-injector) injector, then go to [docs.smods.dev](https://docs.smods.dev) and follow the proper steps depending on your platform.

From there, you are able to add Malverk (linked above) and this mod to your Mods folder.

## How do I make my own texture packs?
This mod is intended to serve as a template. Especially if you wish to release your own texture pack based off of this mod, you'll need to be able to copy and edit the necessary files.

That being said, the process is as follows:
### Draw your texture and images
<img width="459" height="120" alt="image" src="https://github.com/user-attachments/assets/db925eac-5402-4096-a26c-b570f4ecd392" />

A template image has been provided for you, assets/1x/spritesheet.png; save your changes to skin.png in the same folder (replacing what's there) to update the pack

###### If you don't intend on messing much else with the files and/or you don't wish to release your own Texture pack, you can technically stop here if you wish, as functionality is already done for you.

If you wish to continue past this, you are also free to adjust the mod's icon (the 34 x 34 assets/1x/modicon.png), and in the case you need it, the spritesheet_soul.png asset to add The Soul's gem.

### Adjust the code
There's a few things to edit here:
- Firstly, I would suggest going to ConsumeBase.json to change a few things:
```json
{
	"id": "OriginalIDOrElseModsBecomeUnhappyDoNotSteal",
	"name": "My Awesome Texture Pack",
	"author": ["MeMyselfAndI"],
	"description": "Replaces the Aura Spectral Card with My Thing Here.",
	"prefix": "Important",
	"badge_colour": "[add a hexcode]",
	"dependencies": [
		"Steamodded (>=1.0.0~ALPHA-1404b)",
		"malverk (>=1.1.5)"
	],
	"main_file": "ConsumeBase.lua",
	"version": "1.0.0"
}

```
- From there, you can adjust the ConsumeBase.lua file and localization/default.lua file for Texture specifics and descriptions

There are notes about some of the .json file implications here, and I highly suggest reading over the notes in this and the localization/default.lua files for information about the importance of the prefix and the like, as well.

The first mentioned file is what actually contains definitions for the AltTexture objects and TexturePacks they go into, while the localization file covers the descriptive factors.

### That's about it tbh
I did try to make this as accessible as I could, but by all means, let me know if you have any questions! I'll do my best to answer whatever, and I usually answer best in [this mod's page in the official Balatro discord](https://discord.com/channels/1116389027176787968/1584060363903729765).


:>


-- squeax09
