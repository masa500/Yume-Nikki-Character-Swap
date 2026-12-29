dofile 'lang.lua'
dofile 'charset.lua'
dofile 'properties.lua'

if app.apiVersion < aseprite_version then
	local error = error_new{ lang_message('aseprite_version_error'):gsub("{0}",aseprite_version), lang_message('aseprite_version_suberror') }
	dialog_error(error)
	return
end

function init(plugin)
	plugin:newCommand{
		id = 'YumeNikkiCharacterSwapExport',
		title = lang_message('export_title'),
		group = 'file_export_2',
		onclick = function()
			charsetInit()
		end
	}

	plugin:newCommand{
		id = 'YumeNikkiCharacterSwapAbout',
		title = lang_message('about_title'),
		group = 'help_about',
		onclick = function()
			about_dialog()
		end
	}
end

function exit(plugin)

end
