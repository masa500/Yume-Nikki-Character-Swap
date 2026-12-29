local json = require ("dkjson")


function script_path()
    local str = debug.getinfo(2, "S").source:sub(2)
    str = str:match("(.*/)") or "./"
    local t = {}
    local last = 0
    local sep = "/"
    local result =""
    for entry_path in string.gmatch(str, "([^"..sep.."]+)") do
        table.insert(t, entry_path)
        last = last +1
    end
    table.remove(t,last)
    for _, v in ipairs(t) do
        result = result .. "/".. v
    end
   return result or "./"
end

local function load_lang(path)
    local lang = assert(io.open(path, "r"))
    local content_lang = lang:read("*a")
    lang:close()
    return json.decode(content_lang)
end

local languages = {
    en = load_lang(script_path().."/lang/en.json"),
    es = load_lang(script_path().."/lang/es.json")
}

function lang_message(lang_message)

    local selected = languages['en'] or languages.en

    if not selected or selected[lang_message] == nil then
        dialog_error("No lang message available: " .. tostring(lang_message))
        return nil
    end

    return selected[lang_message]
end
