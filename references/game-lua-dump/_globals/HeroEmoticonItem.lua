-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @HeroEmoticonItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HeroEmoticonItem = {}

-- Original source @HeroEmoticonItem.lua, lines 85-96.
-- First live path: PRIMARY.debug.registry[number:4616]
HeroEmoticonItem.HeroEmoticonItem = function(self)
  if HeroConfig.Events.evtOnEmotIconSelected then
    HeroConfig.Events.evtOnEmotIconSelected:Invoke(self)
  end
end

-- Original source @HeroEmoticonItem.lua, lines 98-105.
-- First live path: PRIMARY.debug.registry[number:23108]
HeroEmoticonItem.HeroEmoticonItem__L98_105 = function(self)
  if HeroConfig.Events.evtOnEmotIconHovered then
    HeroConfig.Events.evtOnEmotIconHovered:Invoke(self)
  end
end

-- Original source @HeroEmoticonItem.lua, lines 107-114.
-- First live path: PRIMARY.debug.registry[number:22295]
HeroEmoticonItem.HeroEmoticonItem__L107_114 = function(self)
  if HeroConfig.Events.evtOnEmotIconUnHovered then
    HeroConfig.Events.evtOnEmotIconUnHovered:Invoke(self)
  end
end

return HeroEmoticonItem
