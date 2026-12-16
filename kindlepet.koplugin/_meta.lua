local I18n = require("kindlepet/i18n")
local lang = I18n.resolveLanguage("auto")

return {
    fullname = I18n.t(lang, "plugin_name"),
    description = I18n.t(lang, "plugin_desc"),
    version = "1.3.0",
}
