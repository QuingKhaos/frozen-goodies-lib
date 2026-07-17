local frozen_goodies = require("__frozen-goodies-lib__.lib")
local khaoslib_item = require("__khaoslib__.prototypes.item")
local khaoslib_recipe = require("__khaoslib__.prototypes.recipe")

local frozen_goodies_data = {
  {type = "tool", name = "agricultural-science-pack", shift = {0, -2}},
  {type = "capsule", name = "bioflux"},
  {type = "item", name = "biter-egg", scale = 0.8, default_import_location = "nauvis"},
  {type = "capsule", name = "fish", item = "raw-fish", shift = {0, -2}, default_import_location = "nauvis"},
  {type = "capsule", name = "jelly"},
  {type = "capsule", name = "jellynut"},
  {type = "item", name = "nutrients", scale = 0.8},
  {type = "item", name = "pentapod-egg", shift = {0, -2}},
  {type = "capsule", name = "yumako", shift = {0, -2}},
  {type = "capsule", name = "yumako-mash"},
}

for _, good in pairs(frozen_goodies_data) do
  khaoslib_item:load("fg-frozen-" .. good.name)
    :set_icons(frozen_goodies.build_frozen_icons(khaoslib_item.get_icons(good.type, good.item or good.name), good.scale, good.shift))
    :set {default_import_location = good.default_import_location or "gleba"}
    :commit()

  khaoslib_recipe:load("fg-frozen-" .. good.name)
    :set_icons(frozen_goodies.build_frozen_icons(khaoslib_item.get_icons(good.type, good.item or good.name), good.scale, good.shift))
    :commit()

  khaoslib_recipe:load("fg-frozen-" .. good.name .. "-melt")
    :set_icons(frozen_goodies.build_melt_icons(khaoslib_item.get_icons(good.type, good.item or good.name), good.scale, good.shift))
    :commit()
end
