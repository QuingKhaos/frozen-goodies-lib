local khaoslib_item = require("__khaoslib__.prototypes.item")
local khaoslib_recipe = require("__khaoslib__.prototypes.recipe")
local khaoslib_technology = require("__khaoslib__.prototypes.technology")

--- @class FrozenGoodies
local frozen_goodies = {}

--- @type double
local icons_default_scale = 0.7

--- @type data.Vector
local icons_default_shift = {0, -3}

--- @class FrozenGoodies.FrozenGoodDefinition
--- @field public name data.ItemID Name of the good that should be frozen.
--- @field public icons data.IconData[] The icons of the good that should be frozen.
--- @field public scale double? The scale of the the icons in the frozen goodie icon. Defaults to `0.7`.
--- @field public shift data.Vector? The shift of the the icons in the frozen goodie icon. Defaults to `{0, -3}`.
--- @field public unlock data.TechnologyID? The technology to unlock the freeze/melt recipes with.
--- @field public default_import_location data.SpaceLocationID? The default import location of the frozen good. Defaults to Gleba.

--- Builds the icons for a frozen goodie.
--- @param icons data.IconData[] The icons of the good that should be frozen.
--- @param scale double? The scale of the the icons in the frozen goodie icon. Defaults to `0.7`.
--- @param shift data.Vector? The shift of the the icons in the frozen goodie icon. Defaults to `{0, -3}`.
--- @return data.IconData[] The icons for the frozen goodie.
function frozen_goodies.build_frozen_icons(icons, scale, shift)
  --- @type data.IconData[]
  local fg_icons = {{icon = "__space-age__/graphics/icons/ice.png", icon_size = 64}}

  fg_icons = util.combine_icons(fg_icons, icons, {scale = scale or icons_default_scale, shift = shift or icons_default_shift}, 64)
  table.insert(fg_icons, {icon = "__frozen-goodies-lib__/graphics/icons/ice-open.png", icon_size = 64})

  return fg_icons
end

--- Builds the icons for a frozen goodie melt recipe.
--- @param icons data.IconData[] The icons of the good that should be melted.
--- @param scale double? The scale of the the icons in the frozen goodie icon. Defaults to `0.7`.
--- @param shift data.Vector? The shift of the the icons in the frozen goodie icon. Defaults to `{0, -3}`.
--- @return data.IconData[] The icons for the frozen goodie melt recipe.
function frozen_goodies.build_melt_icons(icons, scale, shift)
  --- @type data.IconData[]
  local fg_icons = frozen_goodies.build_frozen_icons(icons, scale, shift)

  table.insert(fg_icons, {icon = "__frozen-goodies-lib__/graphics/icons/melt.png", icon_size = 64, scale = 0.3, shift = {-10, -10}})

  return fg_icons
end

--- Creates a complete frozen goodie, including the item, recipes and unlocks.
--- @param def FrozenGoodies.FrozenGoodDefinition
function frozen_goodies.create_frozen_goodie(def)
  khaoslib_item:load {
    type = "item",
    name = "fg-frozen-" .. def.name,
    subgroup = "fg-frozen",
    order = "f[fg-frozen-" .. def.name .. "]",
    stack_size = 100,
    weight = 2000,
    default_import_location = def.default_import_location or "gleba",
  } :set_icons(frozen_goodies.build_frozen_icons(def.icons, def.scale, def.shift))
    :commit()

  khaoslib_recipe:load {
    type = "recipe",
    name = "fg-frozen-" .. def.name,
    auto_recycle = false,
    enabled = false,
    energy_required = 0.5,
  } :set_ingredients {
    {type = "item", name = def.name, amount = 1},
    {type = "item", name = "ice", amount = 1}
  } :set_results {
    {type = "item", name = "fg-frozen-" .. def.name, amount = 1}
  } :set_categories {"advanced-crafting"}
    :commit()

  khaoslib_recipe:load {
    type = "recipe",
    name = "fg-frozen-" .. def.name .. "-melt",
    category = "advanced-crafting",
    subgroup = "fg-unfrozen",
    auto_recycle = false,
    enabled = false,
    energy_required = 0.5,
  } :set_ingredients {
    {type = "item", name = "fg-frozen-" .. def.name, amount = 1}
  } :set_results {
    {type = "item", name = def.name, amount = 1},
    {type = "item", name = "fg-ice-shards", amount_min = 1, amount_max = 3, probability = 0.2}
  } :set_icons(frozen_goodies.build_melt_icons(def.icons, def.scale, def.shift))
    :set_categories {"advanced-crafting"}
    :commit()

  if def.unlock then
    khaoslib_technology:load(def.unlock)
      :add_unlock_recipe("fg-frozen-" .. def.name)
      :add_unlock_recipe("fg-frozen-" .. def.name .. "-melt")
      :commit()
  end
end

return frozen_goodies
