--[[

    This is a localization file. In mods, you can use this for easy language switching and support,
    but it's also an important and useful method for text reference generally, as well.

    It's also where I tucked the description for the TexturePack object I made in .../ConsumeBase.lua.
    I'd suggest reading there first before you pop here for some info on things.

]]

return {
    descriptions = {
        alt_texture = {
            -- Note the full prefixed key reference here. alt_tex_ [the AltTexture object type marker] + consumebase_ [the mod prefix] + tarot [the AltTexture object's key]
            -- If you change the Prefix and Key, make sure to change this too or your description will not Exist
            
            -- In the case of AltTextures, these only show up if you have more than one AltTexture in a TexturePack object, but still outline each toggle box
            alt_tex_consumebase_tarot = {
                name = "Tarot Card Textures",
            },
            alt_tex_consumebase_planet = {
                name = "Planet Card Textures",
            },
            alt_tex_consumebase_spectral = {
                name = "Spectral Card Textures",
            },
        },
        texture_packs = {
            -- texpack_ [TexturePack object] consumebase_ [prefix] consume_base [key]
            texpack_consumebase_consume_base = {
                name = "My New Texture Pack",
                text = {
                    --[[
                    
                        https://docs.smods.dev/Guides/Text-Styling/ is a great resource for formatting and hopefully the examples I gave
                        make sense ({C:attention} is yellow text)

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
                    "Much to {C:attention}consider{}. Be sure to adjust this,",
                    "especially if you only want one consumable type."
                }
            }
        }
    }
}