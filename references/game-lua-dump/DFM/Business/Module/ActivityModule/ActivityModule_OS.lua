-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ActivityModule.ActivityModule_OS
-- Debug source: @ActivityModule_OS.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ActivityModule/ActivityModule_OS.lua
-- Native chunk: module_bytecode/000155_ActivityModule_OS.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMActivity)
local ActivityModule_OS = {}

local function _InstallActivityPickRewardItemPatchDeferred()
  local ok, itemClsOrErr = pcall(require, "DFM.Business.Module.ActivityModule.UI.Milestone.ActivityPickRewardItem")
  if not ok then
    logerror("[ActivityModule_OS] ActivityPickRewardItem require failed:", tostring(itemClsOrErr))
    return
  end
  local ItemCls = itemClsOrErr
  if not ItemCls or ItemCls._OS_ActivityLogicPatched then
    return
  end
  local ActivityLogic = require("DFM.Business.Module.ActivityModule.Logic.ActivityLogic")
  local trunkUpdate = ItemCls.Update
  
  function ItemCls:Update(item, imageURL, desiredSelectionState)
    trunkUpdate(self, item, nil, desiredSelectionState)
    if imageURL and self._wtItemImage then
      self._wtItemImage:SetCDNImage(ActivityLogic.GetActivityCDNUrl(imageURL), false, Module.CDNIcon.Config.ECdnTagEnum.Activity)
      self._imageURL = imageURL
    end
  end
  
  ItemCls._OS_ActivityLogicPatched = true
  loginfo("[ActivityModule_OS] patched ActivityPickRewardItem.Update CDN path")
end

function ActivityModule_OS.Install(moduleCls)
  local trunkOnInitModule = moduleCls.OnInitModule
  
  function moduleCls:OnInitModule()
    trunkOnInitModule(self)
    _InstallActivityPickRewardItemPatchDeferred()
  end
end

return ActivityModule_OS
