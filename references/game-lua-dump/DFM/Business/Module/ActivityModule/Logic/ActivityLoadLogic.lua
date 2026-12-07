-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ActivityModule.Logic.ActivityLoadLogic
-- Debug source: @ActivityLoadLogic.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ActivityModule/Logic/ActivityLoadLogic.lua
-- Native chunk: module_bytecode/000156_ActivityLoadLogic.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMShop)
local ActivityLoadLogic = {}

function ActivityLoadLogic.OnLoadingLogin2FrontendProcess()
  ActivityLoadLogic.OnLoadingToFrontEndProcess()
end

function ActivityLoadLogic.OnLoadingGame2FrontendProcess()
  ActivityLoadLogic.OnLoadingToFrontEndProcess()
end

function ActivityLoadLogic.OnLoadingToFrontEndProcess()
  if DFHD_LUA ~= 1 then
    local loadingMobileUIIdList = {
      UIName2ID.ActivityMainPanel
    }
    Facade.UIManager:PreloadLoadingUIAssetListObsolete(loadingMobileUIIdList)
  end
end

function ActivityLoadLogic.OnLoadingFrontend2GameProcess()
end

return ActivityLoadLogic
