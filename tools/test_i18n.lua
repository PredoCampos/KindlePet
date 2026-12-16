-- Execute luajit tools/test_i18n.lua na pasta principal do projeto.
package.path = "kindlepet.koplugin/?.lua;" .. package.path

local Engine = require("kindlepet/engine")
local I18n = require("kindlepet/i18n")
local en = require("kindlepet/locales/en")

local function placeholders(line)
    local result = {}
    for token in line:gmatch("%%[sd%%]") do
        result[#result + 1] = token
    end
    return table.concat(result)
end

local current = "auto"
local count = 0
for _ in pairs(en) do count = count + 1 end
for _, code in ipairs(I18n.SUPPORTED_LOCALES) do
    current = I18n.nextLanguageSetting(current)
    assert(current == code and I18n.isSupported(code), code)
    local strings = require("kindlepet/locales/" .. code)
    for key, template in pairs(en) do
        local text = strings[key]
        assert(type(text) == "string" and text:find("%S"), code .. ": falta a tradução de " .. key)
        assert(placeholders(text) == placeholders(template), code .. ": os campos de formatação não conferem em " .. key)
    end
    for key in pairs(strings) do
        assert(en[key], code .. ": chave desconhecida " .. key)
    end
    for _, other in ipairs(I18n.SUPPORTED_LOCALES) do
        assert(strings[I18n.LOCALE_NAMES[other]], code .. ": falta o nome do idioma " .. other)
    end
    local state = Engine.normalizeState({ settings = { language = code } })
    assert(state.settings.language == code and I18n.resolveLanguage(code) == code)
end
assert(I18n.nextLanguageSetting(current) == "auto")

local ko_language
G_reader_settings = {
    readSetting = function(_, key)
        assert(key == "language")
        return ko_language
    end,
}
local fresh = Engine.normalizeState(nil)
assert(fresh.settings.language == "auto")
for input, expected in pairs({
    pt_BR = "pt_br", ["pt-BR"] = "pt_br", ["pt_BR.UTF-8"] = "pt_br",
    pt = "pt", pt_PT = "pt", es_MX = "es", fr_FR = "fr", de_DE = "en",
}) do
    ko_language = input
    assert(I18n.resolveLanguage(fresh.settings.language) == expected, input)
end

ko_language = "pt_BR"
assert(I18n.resolveLanguage("pt") == "pt")
assert(I18n.resolveLanguage("es") == "es")
assert(dofile("kindlepet.koplugin/_meta.lua").description == I18n.t("pt_br", "plugin_desc"))
ko_language = "en"
fresh.settings.language = "pt-BR"
fresh.inventory.apple = 7
local saved = Engine.normalizeState(fresh)
assert(saved.settings.language == "pt_br" and saved.inventory.apple == 7)
assert(I18n.resolveLanguage(saved.settings.language) == "pt_br")
assert(I18n.t("pt_br", "food_icecream") == "Sorvete")
assert(I18n.t("pt", "food_icecream") == "Gelado")
assert(I18n.t("pt_br", "stat_percent", 42) == "42%")
assert(I18n.t("pt_br", "msg_petted", "Jujuba", 12):find("Jujuba adorou o carinho! +12", 1, true))
print(string.format("Testes concluídos. Verificamos %d opções de idioma, %d chaves, a formatação, a detecção e o idioma salvo.", #I18n.SUPPORTED_LOCALES, count))
