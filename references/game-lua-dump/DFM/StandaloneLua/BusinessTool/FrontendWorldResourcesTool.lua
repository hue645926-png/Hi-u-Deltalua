-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.FrontendWorldResourcesTool
-- Debug sources: @FrontendWorldResourcesTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FrontendWorldResourcesTool = {}

-- Original source @FrontendWorldResourcesTool.lua, lines 10-13.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.FrontendWorldResourcesTool][string:CleanupOnWorldLogicExit]
FrontendWorldResourcesTool.CleanupOnWorldLogicExit = function()
  logerror("[frontendworld] Release, mark")
  G_PENDING_RELEASE_FRONGTEND_WORLD_RESOURCE = true
end

-- Original source @FrontendWorldResourcesTool.lua, lines 15-35.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.FrontendWorldResourcesTool][string:ProcessReleaseFrontendWorldResources]
FrontendWorldResourcesTool.ProcessReleaseFrontendWorldResources = function()
  if not G_PENDING_RELEASE_FRONGTEND_WORLD_RESOURCE then
    return
  end
  logerror("[frontendworld] Release, wait")
  local pc = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  if isinvalid(pc) then
    return
  end
  local in3DScene = pc:GetIsIn3DScene()
  logerror("[frontendworld] Release, in3DScene", in3DScene)
  if in3DScene then
    return
  end
  G_PENDING_RELEASE_FRONGTEND_WORLD_RESOURCE = false
  FrontendWorldResourcesTool.UCharacterAnimDataObjectSingleton_ClearAnimData()
  FrontendWorldResourcesTool.UDFMPreloadManager_CleanupObjectPoolManager()
end

-- Original source @FrontendWorldResourcesTool.lua, lines 38-44.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.FrontendWorldResourcesTool][string:UCharacterAnimDataObjectSingleton_ClearAnimData]
FrontendWorldResourcesTool.UCharacterAnimDataObjectSingleton_ClearAnimData = function()
  local ins = UCharacterAnimDataObjectSingleton.GetInstance(GetWorld())
  if isvalid(ins) then
    logerror("UCharacterAnimDataObjectSingleton_ClearAnimData")
    ins:ClearAnimData(true)
  end
end

-- Original source @FrontendWorldResourcesTool.lua, lines 47-53.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.FrontendWorldResourcesTool][string:UDFMPreloadManager_CleanupObjectPoolManager]
FrontendWorldResourcesTool.UDFMPreloadManager_CleanupObjectPoolManager = function()
  local ins = UDFMPreloadManager.GetInstance(GetWorld())
  if isvalid(ins) then
    logerror("UDFMPreloadManager_CleanupObjectPoolManager")
    ins:CleanupObjectPoolManager()
  end
end

return FrontendWorldResourcesTool
