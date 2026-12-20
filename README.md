# ConsumeBase
This is a simple template mod meant to work with the [Malverk](https://github.com/Eremel/Malverk) texture pack mod for Balatro.

## How do I even install Malverk or this?
Firstly, to even set up mods to begin with, you'll need to install the [Lovely](https://github.com/ethangreen-dev/lovely-injector) injector, then go to [docs.smods.dev](https://docs.smods.dev) and follow the proper steps depending on your platform.

From there, you are able to add Malverk and this mod to your Mods folder.

## How do I make my own texture packs?
This mod is intended to serve as a template. Especially if you wish to release your own texture pack based off of this mod, you'll need to be able to copy and edit the necessary files.

That being said, the process is as follows:
### Draw your texture and images
A template image has been provided for you, assets/1x/spritesheet.png; save your changes to skin.png in the same folder (replacing what's there) to update the pack

###### If you don't intend on messing much else with the files and/or you don't wish to release your own Texture pack, you can technically stop here if you wish, as functionality is already done for you.

If you wish to continue past this, you are also free to adjust the mod's icon (the 34 x 34 assets/1x/modicon.png), and in the case you need it, the spritesheet_soul.png asset to add The Soul's gem.

### Adjust the code
There's a few things to edit here:
- Firstly, I would suggest going to ConsumeBase.json, changing 




I'm mainly just here to pop in and give a few pointers as well as a preface, assuming you're here to tuck your own art into this and make a skin.

Firstly.
Lua knowledge helps GREATLY here. If you're already familiar with Malverk or Balatro modding generally, this should a breeze if you want to edit.
If you aren't, have no fear! You don't need to mess with much, if any, of the lua file:

In ConsumeBase/1x/assets, you can copy spritesheet.png and go over that to edit your consumable skin over it.
Save it as skin.png and tuck it here, replacing my existing one, and you're set!
It is quite literally that easy without any extra tinkering such as the pack description or wanting to spread it around.

That being said, I do highly recommend looking inside ConsumeBase.lua for more precise adjustments, such as not having all types be affected at once/splitting up your pack by Consumable Type, changing the Icons, and more.

Additionally, and it's talked about inside the lua, too, but if you want to spread this around, I believe you will NEED to change "modprefix" under the ConsumeBase.json file, as well as replacing the use of "consumebase_" in the .lua with "<your modprefix>_".
The lua talks more about this at line 28.


Let me know if you have any questions! I'm usually pretty free and I'll try to get back about things as soon as I can!
