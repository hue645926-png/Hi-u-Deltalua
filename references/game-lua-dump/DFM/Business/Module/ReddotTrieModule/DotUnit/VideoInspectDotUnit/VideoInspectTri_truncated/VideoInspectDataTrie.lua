-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ReddotTrieModule.DotUnit.VideoInspectDotUnit.VideoInspectTri<truncated>
-- Debug sources: @VideoInspectDataTrie.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VideoInspectTri_truncated = {}

-- Original source @VideoInspectDataTrie.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.VideoInspectDotUnit.VideoInspectTri<truncated>][string:InitTrie]
VideoInspectTri_truncated.InitTrie = function(self)
  self:GenerateSubTrie(VideoInspectManifest)
end

-- Original source @VideoInspectDataTrie.lua, lines 15-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ReddotTrieModule.DotUnit.VideoInspectDotUnit.VideoInspectTri<truncated>][string:CheckVideoInspectReddot]
VideoInspectTri_truncated.CheckVideoInspectReddot = function(id)
  if not rawget(Server, "VideoInspectServer") then
    logwarning("[VideoInspectRedDot] CheckVideoInspectReddot failed, VideoInspectServer not init")
    return false
  end
  local redDotType = Server.VideoInspectServer:GetRedDotType()
  if redDotType ~= EVideoInspecRedVisible.kVideoInspecRedVisibleShow then
    logwarning("[VideoInspectRedDot] CheckVideoInspectReddot failed, redDotType is not show", redDotType)
    return false
  end
  local lockResult = Module.ModuleSwitcher:CheckModuleSwitcher(SwitchSystemID.SwitchSystemVideoInspect)
  logwarning("[VideoInspectRedDot] CheckVideoInspectReddot success, redDotType is show", redDotType, lockResult, lockResult ~= EFirstLockResult.Disappear)
  return lockResult ~= EFirstLockResult.Disappear
end

return VideoInspectTri_truncated
