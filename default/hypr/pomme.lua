-- Hyprland setup for pomme (based on Omarchy 4): helpers, defaults, and
-- current theme overrides. Removed from the original: tiny, nvidia,
-- wide-gamut, dictation, input methods, JIS keyboard, and software rendering.

require("default.hypr.helpers")
local require_optional = require("default.hypr.require_optional")

-- Use the defaults, but don't edit these directly.
require("default.hypr.autostart")
require("default.hypr.monitors")
require("default.hypr.monitor-workspaces")
if _G.pomme_default_bindings ~= false then
  require("default.hypr.bindings.media")
  require("default.hypr.bindings.clipboard")
  require("default.hypr.bindings.tiling")
  require("default.hypr.bindings.utilities")
  require_optional.module("default.hypr.bindings.applications")
end
if _G.pomme_default_gestures ~= false then
  require("default.hypr.gestures")
end
require("default.hypr.envs")
require("default.hypr.looknfeel")
require("default.hypr.qconsole")
require("default.hypr.input")
require("default.hypr.windows")
require("default.hypr.pop")

-- Current theme overrides (Phase 4).
require_optional.module("pomme.current.theme.hyprland")
