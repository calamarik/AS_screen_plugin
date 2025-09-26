-- Pixel Screen Sizes Plugin for Aseprite
-- Provides common retro console and pixel art screen size templates

-- Define screen size presets
local presets = {
    {
        name = "Pico-8",
        width = 128,
        height = 128,
        description = "Pico-8 Fantasy Console (128×128)"
    },
    {
        name = "Game Boy",
        width = 160,
        height = 144,
        description = "Original Game Boy (160×144)"
    },
    {
        name = "Game Boy Advance",
        width = 240,
        height = 160,
        description = "GBA (240×160)"
    },
    {
        name = "NES",
        width = 256,
        height = 224,
        description = "Nintendo Entertainment System (256×224)"
    },
    {
        name = "SNES",
        width = 256,
        height = 224,
        description = "Super Nintendo (256×224)"
    },
    {
        name = "Megadrive",
        width = 320,
        height = 224,
        description = "Sega Genesis/Mega Drive (320×224)"
    },
    {
        name = "NDS",
        width = 256,
        height = 192,
        description = "Nintendo DS (per screen) (256×192)"
    },
    {
        name = "HD / 4x",
        width = 480,
        height = 270,
        description = "Full HD divided by 4 (480×270)"
    },
    {
        name = "HD / 6x",
        width = 320,
        height = 180,
        description = "Full HD divided by 6 (320×180)"
    },
    {
        name = "HD / 8x",
        width = 240,
        height = 135,
        description = "Full HD divided by 8 (240×135)"
    },
    {
        name = "Commodore 64",
        width = 320,
        height = 200,
        description = "C64 (320×200)"
    }
}

-- Function to create a new sprite with selected preset
local function createNewSprite(preset)
    app.command.NewFile{
        ui = false,  -- Don't show the new file dialog
        width = preset.width,
        height = preset.height
    }
    
    app.alert{
        title = "Success",
        text = "Created new sprite: " .. preset.description
    }
end

-- Function to resize current canvas with selected preset
local function resizeCanvas(preset)
    local sprite = app.activeSprite
    if not sprite then
        app.alert{
            title = "Error",
            text = "No active sprite to resize!"
        }
        return
    end
    
    app.transaction(
        function()
            sprite:resize(preset.width, preset.height)
        end
    )
    
    app.alert{
        title = "Success",
        text = "Resized canvas to: " .. preset.description
    }
    app.refresh()
end

-- Main dialog function
local function showDialog()
    local dlg = Dialog{
        title = "Pixel Screen Sizes"
    }
    
    -- Create options list for the combobox
    local options = {}
    for i, preset in ipairs(presets) do
        table.insert(options, preset.description)
    end
    
    -- Add dropdown for presets
    dlg:combobox{
        id = "presetDropdown",
        label = "Screen Size:",
        option = options[1],
        options = options
    }
    
    dlg:separator()
    
    -- Add action type selection
    dlg:radio{
        id = "action_new",
        label = "Action:",
        text = "Create New Sprite",
        selected = true
    }
    
    dlg:radio{
        id = "action_resize",
        text = "Resize Current Canvas",
        selected = false
    }
    
    dlg:separator()
    
    -- Add buttons
    dlg:button{
        id = "ok",
        text = "Apply",
        focus = true,
        onclick = function()
            -- Get the selected option from the combobox
            local selectedOption = dlg.data.presetDropdown
            local selectedIndex = 1
            
            -- Find which preset matches the selected description
            for i, preset in ipairs(presets) do
                if preset.description == selectedOption then
                    selectedIndex = i
                    break
                end
            end
            
            local selectedPreset = presets[selectedIndex]
            dlg:close()
            
            if dlg.data.action_new then
                createNewSprite(selectedPreset)
            else
                resizeCanvas(selectedPreset)
            end
        end
    }
    
    dlg:button{
        id = "cancel",
        text = "Cancel",
        onclick = function()
            dlg:close()
        end
    }
    
    dlg:show()
end

showDialog()