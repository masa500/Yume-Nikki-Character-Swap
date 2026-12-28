dofile 'src/properties.lua'
dofile 'src/lang.lua'

function about_dialog()
	local dialog = Dialog{ title = lang_message('about_title')}
	dialog:label{ label = 'Yume Nikki Character Swap v' .. plugin_version }
	dialog:label{ label = lang_message('about_message') }
	dialog:label{ label = 'https://github.com/Masa500/YNCM' }
	dialog:label{ label = lang_message('about_created_by') }
	dialog:button{ text = lang_message('close_button_dialog'), hexpand = false }
	dialog:show()
end