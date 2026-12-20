
-- Hi

-- Don't worry about this too much; to change this, just replace %AppData%/Balatro/Mods/ConsumeBase/assets/1x/modicon.png with a file of the same name and size.
-- [for future path references, I will assume you are working in ConsumeBase (or your own mod based off it if you copy this) and just do .../assets/1x/modicon.png as a shorthand unless I say otherwise]
SMODS.Atlas({
	key = "modicon",
	path = 'modicon.png',
	px = 34,
	py = 34
})

--[[

    These are AltTexture objects.
    This is actually what is changing the sprite being shown for objects ingame, and in this case the Tarot cards.
    You can have one or more to combine into a proper TexturePack object (as mentioned later), and be able to customize what in a set or collection could be affected, too.
    
    I also left the keys of every object for in this "keys" table such that you can pick and choose what is affected by the texture.
        > What are keys? 
            Simply put, IDs or identifiers that every vanilla and modded object has.
            Thankfully, you don't have to worry about it too much unless you wish to edit them.
    You can also just outright remove this table to affect all items within each set, or comment out/remove certain keys to selectively alter and experiment.

    I go over a few elements of this within the actual AltTexture itself if you read down, in any case.

]]
AltTexture{
    key = 'tarot', -- As mentioned above, *every* standard object has a key. You likely don't need to change this one, though.
    set = 'Tarot',
    path = 'skin.png', -- Replace this file name with the one you add to ConsumeBase/assets/1x (or .../2x if you made a larger scaled set) if your image file's name is not the same.
    keys = {
        "c_fool",
        "c_magician",
        "c_high_priestess",
        "c_empress",
        "c_emperor",
        "c_heirophant",
        "c_lovers",
        "c_chariot",
        "c_justice",
        "c_hermit",
        "c_wheel_of_fortune",
        "c_strength",
        "c_hanged_man",
        "c_death",
        "c_temperance",
        "c_devil",
        "c_tower",
        "c_star",
        "c_moon",
        "c_sun",
        "c_judgement",
        "c_world"
    },
    original_sheet = true, -- This mod goes under the assumption you will be drawing over the regular spritesheet and will have your edits positioned on such.
    --[[

        This shows the object in question as the display for the Texture.
        (I also believe it must be the key of an object you adjust the texture of.)
        Note the "c_" at the start to identify the object as a consumable.

        Additionally, if this AltTexture's key is the first in the list of the TexturePack's keys,
        this is what shows as an icon for the TexturePack.
    
    ]]
    display_pos = 'c_fool',
}

AltTexture{
    key = 'spectral',
    set = 'Spectral',
    path = 'skin.png',
    keys = {
        "c_familiar",
        "c_grim",
        "c_incantation",
        "c_talisman",
        "c_aura",
        "c_wraith",
        "c_sigil",
        "c_ouija",
        "c_ectoplasm",
        "c_immolate",
        "c_ankh",
        "c_deja_vu",
        "c_hex",
        "c_trance",
        "c_medium",
        "c_cryptid",

        "c_soul",
        --[[

            The Soul is a particularly special case, for a few reasons.
            Notably one of them is that the actual Gem part of the sprite is on a completely different spritesheet...

            Just one of the many weird things about this game tbh

            Anyway that being said I did include the original spritesheet for that too, so if you do edit the Gem you should be in good hands there.
            Just be sure to add

            soul = 'spritesheet_soul.png', (or whatever you change the file name to)
            below the path element above too,

        ]]

        "c_black_hole"
    },
    original_sheet = true,
    display_pos = 'c_trance',
}

AltTexture{
    key = 'planet',
    set = 'Planet',
    path = 'skin.png',
    keys = {
        "c_pluto",
        "c_mercury",
        "c_venus",
        "c_earth",
        "c_mars",
        "c_jupiter",
        "c_saturn",
        "c_uranus",
        "c_neptune",
        "c_eris",
        "c_ceres",
        "c_planet_x"
    },
    original_sheet = true,
    display_pos = 'c_pluto',
}


--[[

    This TexturePack element is what you see in the Textures button in the menu (assuming you have Malverk installed, anyway -- this IS a Malverk Texture Pack!)
    Some of the elements are rather bare-bones here -- the lack of a localization file is one thing.
    
    To be precise, this mod (currently) goes under the assumption you are mostly just replacing the Art skin assets and not in any way altering the
    localization and in-game names of objects.

    ... in my defense, I threw this together in a few hours. Let me know if you'd like to see some more proper tinkering with this.

]]
TexturePack{
    key = 'consume_base',
    textures = {
        --[[

            Note how I added all three AltTexture element keys from below here.
            The "keys" (effectively the IDs by object) are how I identified them in the first place, but when I call on them here,
            I have to add a special mod prefix [consumebase_] to help with identifying said elements.
            It's not much of a worry in regards to editing it if you don't intend on releasing your pack yourself, but if you do, you'll need to change:

            "prefix": "consumebase",
            in the ConsumeBase.json file

            and then change these keys as need be
            for example, if this modprefix was "blue", and considering the current AltTexture keys, the below would be
            'blue_tarot',
            'blue_planet',
            'blue_spectral',

            ... for the sake of your pack, I'd probably keep the prefix long, tho, as you likely won't use it much.

            One final note:
            You are entirely free to copy this TexturePack element around and split things up such that there are 3 separate packs for Tarots, Spectrals, and Planets;
            I just grouped all three together for ease of access. (Ditto for if you just wanna comment some out or smth)
            Tinker, by all means.
        
        ]]

        'consumebase_tarot',
        'consumebase_planet',
        'consumebase_spectral'
    },

    -- This defines the text of your texture pack when viewing/selecting it in the Texture menu (which is through Options in this case)
    loc_txt = {
        name = "My New Texture Pack",
        text = {

            --[[
            
                docs.smods.dev has information on text formatting, but I did give some examples below.
                ('Attention' color wise is the yellow text, btw.)

                Additionally, you can wrap text {C:123456}like this{} to give that text a hex code value for colors.

                Line breaks are by commas, and make sure to complete your strings properly...
                (ie do

                    "this"
                    not
                    "this

                    and such
                )
            
            ]]

            "{C:tarot}Tarot{}, {C:planet}Planet{}, and {C:spectral}Spectral{}...",
            "Much to {C:attention}consider{}. Be sure to adjust this."
        }
    }
}