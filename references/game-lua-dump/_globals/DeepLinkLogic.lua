-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @DeepLinkLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DeepLinkLogic = {}

-- Original source @DeepLinkLogic.lua, lines 73-91.
-- First live path: PRIMARY.debug.registry[number:2882]
DeepLinkLogic.DeepLinkLogic = function()
  local deepLinkMap = DeepLinkLogic.GetDeepLinkMap()
  if deepLinkMap and DeepLinkField and DeepLinkField._callBackTable then
    for deeplink, state in pairs(deepLinkMap) do
      if not state then
        local ret = false
        for i, func in pairs(DeepLinkField._callBackTable) do
          if func(deeplink) == true then
            ret = true
          end
        end
        if ret then
          deepLinkMap:Add(deeplink, ret)
        end
      end
    end
  end
end

return DeepLinkLogic
