-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LiveRadioModule.LiveRadioModule
-- Debug sources: @LiveRadioModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LiveRadioModule = {}

-- Original source @LiveRadioModule.lua, lines 13-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioModule][string:Ctor]
LiveRadioModule.Ctor = function(self)
end

-- Original source @LiveRadioModule.lua, lines 21-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioModule][string:OnInitModule]
LiveRadioModule.OnInitModule = function(self)
  loginfo("LiveRadioModule:OnInitModule()")
  trycall(Facade.ServerManager.InitServer, Facade.ServerManager, "LiveRadio")
  self.Field:DealWithLiveRadioServer()
end

-- Original source @LiveRadioModule.lua, lines 41-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioModule][string:OnDestroyModule]
LiveRadioModule.OnDestroyModule = function(self)
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
end

-- Original source @LiveRadioModule.lua, lines 47-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioModule][string:OnGameFlowChangeLeave]
LiveRadioModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
  end
end

-- Original source @LiveRadioModule.lua, lines 66-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioModule][string:OnLoadingLogin2Frontend]
LiveRadioModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @LiveRadioModule.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioModule][string:ShowMainPanel]
LiveRadioModule.ShowMainPanel = function(self, ...)
  return LiveRadioLogic.ShowMainPanelProcess(...)
end

-- Original source @LiveRadioModule.lua, lines 84-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioModule][string:CloseMainPanel]
LiveRadioModule.CloseMainPanel = function(self)
  return LiveRadioLogic.CloseMainPanelProcess()
end

-- Original source @LiveRadioModule.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioModule][string:DoSomeThing]
LiveRadioModule.DoSomeThing = function(self, ...)
  return LiveRadioLogic.DoSomeThingProcess(...)
end

-- Original source @LiveRadioModule.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioModule][string:AddLiveRadioActionBind]
LiveRadioModule.AddLiveRadioActionBind = function(self)
  LiveRadioLogic.AddLiveRadioActionBind()
end

-- Original source @LiveRadioModule.lua, lines 109-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioModule][string:RemoveLiveRadioActionBind]
LiveRadioModule.RemoveLiveRadioActionBind = function(self)
  LiveRadioLogic.RemoveLiveRadioActionBind()
end

-- Original source @LiveRadioModule.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioModule][string:CreateLiveRadioTipsIns]
LiveRadioModule.CreateLiveRadioTipsIns = function(self, curUIIns, schemType)
  return LiveRadioTipsLogic.CreateLiveRadioTipsIns(curUIIns, schemType)
end

-- Original source @LiveRadioModule.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioModule][string:GetIsShowEntrance]
LiveRadioModule.GetIsShowEntrance = function(self)
  return self.Field:GetIsShowEntrance()
end

-- Original source @LiveRadioModule.lua, lines 122-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioModule][string:GetIsH5ShowEntrance]
LiveRadioModule.GetIsH5ShowEntrance = function(self)
  return self.Field:GetIsH5ShowEntrance()
end

-- Original source @LiveRadioModule.lua, lines 126-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioModule][string:OnOpenUrl]
LiveRadioModule.OnOpenUrl = function(self, sourceType, url)
  url = Module.LiveRadio.Field._h5LiveRadioUrl and Module.LiveRadio.Field._h5LiveRadioUrl ~= "" and Module.LiveRadio.Field._h5LiveRadioUrl or url
  if not url or url == "" then
    logwarning("LiveRadioModule:OnOpenUrl url is nil or empty, _h5LiveRadioUrl:", Module.LiveRadio.Field._h5LiveRadioUrl)
    return
  end
  H5LiveRadioLogic_OS.OpenLiveRadioFullScreen(sourceType, url)
end

-- Original source @LiveRadioModule.lua, lines 136-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LiveRadioModule.LiveRadioModule][string:CloseLiveRadioFullScreen]
LiveRadioModule.CloseLiveRadioFullScreen = function(self)
  H5LiveRadioLogic_OS.CloseLiveRadioFullScreen()
end

return LiveRadioModule
