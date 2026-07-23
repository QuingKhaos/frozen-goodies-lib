[![The Foundry](https://img.shields.io/badge/foundrygg-4a1402?style=for-the-badge&logo=vercel&logoColor=white)](https://foundrygg.com/) [![Discord community](https://img.shields.io/badge/Discord-%235865F2.svg?style=for-the-badge&logo=discord&logoColor=white)](https://discord.gg/SYmkaDjFCt) [![Factorio mod portal](https://img.shields.io/factorio-mod-portal/dt/frozen-goodies-lib?style=for-the-badge&logo=data%3Aimage%2Fx-icon%3Bbase64%2CAAABAAEAEBAAAAEACABoBQAAFgAAACgAAAAQAAAAIAAAAAEACAAAAAAAAAEAAAAAAAAAAAAAAAEAAAAAAAAAAAAALzAtABIVFwBBOSwAISYpAB0iJACTfFQAICQnAEk%2FLAAcICIAsZZlADs4MABsXUIAd2hMAINzVgChi2QAPTozAIt6WwAWGhsAs5prABwgIwC1nG4AKSglAEpGOwBhVDwAGx4hAGJUPABoXkkAMiwiAGleSQCwmW8AtJpsALigdABnXEcAi3ZPAFhNOACDb0sAIicqAEtCLwAxMzEAEhQWAE1EMgAgJSgAISUoAJV%2FWACrkmQAHyMmAIFwUgAbHyEAsJVkAG5gRgAXGxwAHSEkAKCKYwCzmWoAsJhtACIhHAAbHyIAeWtRADo3MACxmnAAtZttACMoKgAaHSAAPzcoABYZGwASFRYAX1ZEAINwTABKRTsAIygrAJqDWABoXUkAHyQmAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAADExMTExEyAgEzExMTExADExMRMVCi8EBC8KFTYxMTExMT0OGx5DJSVDHkgRHzExMTEyB0YnRiUlPidGBw0xMTExGi5GJS4JOS4lRkkpMTExHzcrRi4SHEBBLkYrNxUKMTpFRiUURDExRAklRhchLTE%2FKyU%2BCzExMTE7JSUqGSwxAj8qRgEVCgoVEEYqPwIGMSQMSUYlHTw8HSVGSQwiMTExDwclJSVGRiUlPgc1MTExMQMwNBQuJSUuFAU5IzExMTEiOEImFklJFiYCKCQxMTExMUckMRgzMxgxJCIxMTExMTExMTEiCAgiMTExMTExADExMTExMTExMTExMTExAIABAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAAIABAAA%3D&color=orange&labelColor=rgb(111,148,173))](https://mods.factorio.com/mod/frozen-goodies-lib) [![Crowdin translate](https://img.shields.io/badge/Crowdin-Translate-cornflowerblue?style=for-the-badge&logo=crowdin)](https://crowdin.com/project/factorio-mods-localization) [![GitHub release status: Factorio 2.0](https://img.shields.io/github/actions/workflow/status/QuingKhaos/frozen-goodies-lib/release.yml?branch=1.x&label=Factorio%202.0&style=for-the-badge&logo=github)](https://github.com/QuingKhaos/frozen-goodies-lib/actions/workflows/release.yml) [![GitHub release status: Factorio 2.1](https://img.shields.io/github/actions/workflow/status/QuingKhaos/frozen-goodies-lib/release.yml?branch=2.x&label=Factorio%202.1&style=for-the-badge&logo=github)](https://github.com/QuingKhaos/frozen-goodies-lib/actions/workflows/release.yml) [![GitHub issues: bugs](https://img.shields.io/github/issues/QuingKhaos/frozen-goodies-lib/bug?label=Bug%20Reports&style=for-the-badge&logo=github)](https://github.com/QuingKhaos/frozen-goodies-lib/issues?q=is%3Aissue%20state%3Aopen%20label%3Abug) [![GitHub pull requests](https://img.shields.io/github/issues-pr/QuingKhaos/frozen-goodies-lib?label=Pull%20Requests&style=for-the-badge&logo=github)](https://github.com/QuingKhaos/frozen-goodies-lib/pulls)

# Frozen Goodies Library

Small library to create [Frozen Goodies](https://mods.factorio.com/mod/frozen-goodies) dynamically.

Additionally it recreates all vanilla frozen goodies icons with the built-in layering mechanism for consistency.

## Usage

Example usage:

```lua
local frozen_goodies = require("__frozen-goodies-lib__.lib")

frozen_goodies.create_frozen_goodie {
  name = "coconut",
  icons = {{icon = data.raw.item["coconut"].icon, icon_size = data.raw.item["coconut"].icon_size}},
  unlock = "coconut-processing-technology",
  default_import_location = "pelagos",
}
```

`create_frozen_goodie` takes a table with the following fields:

```lua
--- @class FrozenGoodies.FrozenGoodDefinition
--- @field public name data.ItemID Name of the good that should be frozen.
--- @field public icons data.IconData[] The icons of the good that should be frozen.
--- @field public scale double? The scale of the the icons in the frozen goodie icon. Defaults to `0.7`.
--- @field public shift data.Vector? The shift of the the icons in the frozen goodie icon. Defaults to `{0, -3}`.
--- @field public unlock data.TechnologyID? The technology to unlock the freeze/melt recipes with.
--- @field public default_import_location data.SpaceLocationID? The default import location of the frozen good. Defaults to Gleba.
```
