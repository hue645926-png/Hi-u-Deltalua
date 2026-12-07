-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @GuideDefines.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideDefines = {}

-- Original source @GuideDefines.lua, lines 82-122.
-- First live path: PRIMARY._G[string:GuideDefines][string:ReloadGuideDefines]
GuideDefines.GuideDefines_ReloadGuideDefines = function()
  package.loaded["DFM.Business.DataStruct.GuideStruct.GuideDefines"] = nil
  local oldEPauseGuideUIKey = _G.EPauseGuideUIKey
  local oldEPauseGuideIgnoreKey = _G.EPauseGuideIgnoreKey
  local oldEGuideMsgSig = _G.EGuideMsgSig
  require("DFM.Business.DataStruct.GuideStruct.GuideDefines")
  if oldEGuideMsgSig then
    for k in pairs(oldEGuideMsgSig) do
      oldEGuideMsgSig[k] = nil
    end
    for k, v in pairs(_G.EGuideMsgSig) do
      oldEGuideMsgSig[k] = v
    end
    _G.EGuideMsgSig = oldEGuideMsgSig
  end
  if oldEPauseGuideUIKey then
    for k in pairs(oldEPauseGuideUIKey) do
      oldEPauseGuideUIKey[k] = nil
    end
    for k, v in pairs(_G.EPauseGuideUIKey) do
      oldEPauseGuideUIKey[k] = v
    end
    _G.EPauseGuideUIKey = oldEPauseGuideUIKey
  end
  if oldEPauseGuideIgnoreKey then
    for k in pairs(oldEPauseGuideIgnoreKey) do
      oldEPauseGuideIgnoreKey[k] = nil
    end
    for k, v in pairs(_G.EPauseGuideIgnoreKey) do
      oldEPauseGuideIgnoreKey[k] = v
    end
    _G.EPauseGuideIgnoreKey = oldEPauseGuideIgnoreKey
  end
  return true
end

return GuideDefines
