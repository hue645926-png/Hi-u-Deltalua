-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.VideoInspectModule.VideoInspectModule
-- Debug sources: @VideoInspectModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VideoInspectModule = {}

-- Original source @VideoInspectModule.lua, lines 13-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VideoInspectModule.VideoInspectModule][string:OnInitModule]
VideoInspectModule.OnInitModule = function(self)
end

-- Original source @VideoInspectModule.lua, lines 30-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VideoInspectModule.VideoInspectModule][string:OnDestroyModule]
VideoInspectModule.OnDestroyModule = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @VideoInspectModule.lua, lines 35-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VideoInspectModule.VideoInspectModule][string:OnGameFlowChangeLeave]
VideoInspectModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @VideoInspectModule.lua, lines 54-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VideoInspectModule.VideoInspectModule][string:OnLoadingLogin2Frontend]
VideoInspectModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @VideoInspectModule.lua, lines 69-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VideoInspectModule.VideoInspectModule][string:DismissRedDot]
VideoInspectModule.DismissRedDot = function(self)
  if not rawget(Server, "VideoInspectServer") then
    return
  end
  if Server.VideoInspectServer:GetRedDotType() ~= EVideoInspecRedVisible.kVideoInspecRedVisibleShow then
    return
  end
  Server.VideoInspectServer:SetVideoInspectRedDot(EVideoInspecRedVisible.kVideoInspecRedVisibleHide)
end

-- Original source @VideoInspectModule.lua, lines 78-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VideoInspectModule.VideoInspectModule][string:ShowVideoInspectPanel]
VideoInspectModule.ShowVideoInspectPanel = function(self)
  self:ReportVideoInspectFlow()
  if self:IsVideoInspectPanelShowRedDot() then
    self:DismissRedDot()
  end
  Module.GCloudSDK:OpenUrl("https://df.qq.com/cp/a20260414videoreview/index.html", 3, true, true, "", false, {muteGameBGM = true})
end

-- Original source @VideoInspectModule.lua, lines 88-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VideoInspectModule.VideoInspectModule][string:IsVideoInspectPanelShowRedDot]
VideoInspectModule.IsVideoInspectPanelShowRedDot = function(self)
  if not rawget(Server, "VideoInspectServer") then
    return false
  end
  return Server.VideoInspectServer:GetRedDotType() == EVideoInspecRedVisible.kVideoInspecRedVisibleShow
end

-- Original source @VideoInspectModule.lua, lines 95-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.VideoInspectModule.VideoInspectModule][string:ReportVideoInspectFlow]
VideoInspectModule.ReportVideoInspectFlow = function(self)
  if not rawget(Server, "VideoInspectServer") then
    return
  end
  Server.VideoInspectServer:ReportVideoInspectFlow()
end

return VideoInspectModule
