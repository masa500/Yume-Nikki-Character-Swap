dofile 'main.lua'
dofile 'lang.lua'

function validations()

    if not MainSprite then 
        dialog_error(error_new(lang_message('error_no_sprite')))
        return false
    end

    for _, l in ipairs(MainSprite.layers) do
        if l.name == TargetLayerName then
            Layer = l
            break
        end
    end

    if not Layer then
        dialog_error(error_new(lang_message('error_mising_target_layer') .. TargetFrameNumber))
        return false
    end

    Frame = MainSprite.frames[TargetFrameNumber]
    if not Frame then
        dialog_error(error_new(lang_message('error_mising_layer')))
        return false
    end

    return true
end

function error_new(error, suberror)
	return {
		error = error,
		suberror = suberror
	}
end

function dialog_error(error)
	local dialog = Dialog{ title = 'Yume Nikki Character Swap' }
	
	dialog_error_append(dialog, error.error)

	dialog:button{ text = lang_message('close_button_dialog'), hexpand = false }
	dialog:show()

	if error.suberror ~= nil then
		dialog_error(error.suberror)
	end
end

function dialog_error_append(dialog, label)
	if type(label) == 'string' then
		dialog:label{ label = label }
		return
	end

	for i, label in ipairs(label) do
		dialog_error_append(dialog, label)
	end
end