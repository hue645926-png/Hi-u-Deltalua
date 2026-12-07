-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceLoadLogic
-- Debug source: @ArmedForceLoadLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/Logic/ArmedForce/ArmedForceLoadLogic.lua
-- Native chunk: module_bytecode/000190_ArmedForceLoadLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local ArmedForceLoadLogic = {}

function ArmedForceLoadLogic.OnLoadingLogin2FrontendProcess()
  ArmedForceLoadLogic.OnLoadingToFrontEndProcess()
end

function ArmedForceLoadLogic.OnLoadingGame2FrontendProcess()
  ArmedForceLoadLogic.OnLoadingToFrontEndProcess()
end

function ArmedForceLoadLogic.OnLoadingToFrontEndProcess()
  local loadingUIIdList = {
    UIName2ID.AssemblySelectionMain,
    UIName2ID.AssemblySelectionMPMain,
    UIName2ID.AssemblySquadPick,
    UIName2ID.AssemblyCardDisplay
  }
  Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingUIIdList)
  if DFHD_LUA == 1 then
    local loadingHDUIIdList = {
      UIName2ID.AssemblyHDMainPanel,
      UIName2ID.AssemblyHDQuickOperationMainView,
      UIName2ID.AssemblyHDPresetMainPanel,
      UIName2ID.BattleFieldPresetPanelHD,
      UIName2ID.AssemblyHDRentalMainPanel
    }
    Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingHDUIIdList)
  else
    local loadingMobileUIIdList = {
      UIName2ID.AssemblyMainPanel,
      UIName2ID.AssemblyQuickOperationMainView,
      UIName2ID.AssemblyPresetMainPanel,
      UIName2ID.BattleFieldPresetPanel,
      UIName2ID.AssemblyRentalMainPanel
    }
    Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingMobileUIIdList)
  end
end

function ArmedForceLoadLogic.OnLoadingFrontend2GameProcess()
  Module.ArmedForce.Field:ResetData()
end

function ArmedForceLoadLogic.ShowWeaponPartNotDownloadTips(moduleName, showTips, showTitle)
  loginfo("ArmedForceLoadLogic.ShowWeaponPartNotDownloadTips", moduleName)
  local tipController = Facade.UIManager:GetLayerControllerByType(EUILayer.Tip)
  if tipController and tipController.TryGetUIInsByNavID then
    local existingUI = tipController:TryGetUIInsByNavID(UIName2ID.TeamSystemDownloadTip)
    if existingUI then
      loginfo("ArmedForceLoadLogic.ShowWeaponPartNotDownloadTips already open, skip")
      return
    end
  end
  local SocialConfig = Module.Social.Config
  Facade.UIManager:AsyncShowUI(UIName2ID.TeamSystemDownloadTip, nil, nil, SocialConfig.EMapDownloadType.NotDownload, nil, nil, nil, nil, true, nil, moduleName, showTips, showTitle)
end

return ArmedForceLoadLogic
