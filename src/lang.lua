local json = require("json")

local function load_lang(path)
    local lang = assert(io.open(path, "r"))
    local content_lang = lang:read("*a")
    lang:close()
    return json.decode(content_lang)
end

local languages = {
    en = load_lang("../lang/en.json"),
    es = load_lang("../lang/es.json")
}

function lang_message(lang_message)

    local selected = languages[system.getLocale()] or languages.en

    if not selected or selected[lang_message] == nil then
        dialog_error("No lang message available: " .. tostring(lang_message))
        return nil
    end

    return selected[lang_message]
end