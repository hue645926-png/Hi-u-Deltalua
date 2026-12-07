-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoPopView
-- Debug sources: @CommonVideoPopView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonVideoPopView = {}

-- Original source @CommonVideoPopView.lua, lines 16-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoPopView][string:Ctor]
CommonVideoPopView.Ctor = function(self)
  self._mainView = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  self._titleText = ""
  self._videoComponent = self:Wnd("wt_videoComponent", CommonVideoComponent)
  if self._videoComponent then
    self._videoComponent.evtOnMediaPlayBegin:AddListener(self.OnMediaPlayBegin, self)
    self._videoComponent.evtOnMediaPlayEnd:AddListener(self.OnMediaPlayEnd, self)
  end
  self._descTextBlock = self:Wnd("DFTextBlock_92", UITextBlock)
  self._descText = ""
  self._descTextBlock:SetText("")
  self._hasClosed = false
  self._cachedRowName = ""
  self._bIsLoop = false
  self._cachedMediaPlayBeginCb = nil
  self._cachedMediaPlayEndCb = nil
end

-- Original source @CommonVideoPopView.lua, lines 48-76.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoPopView][string:OnInitExtraData]
CommonVideoPopView.OnInitExtraData = function(self, rowName, needProgressBar, fOnMediaPlayEnd, fOnMediaPlayBegin, caller)
  local videoConfigData = Module.CommonWidget.Field:GetVideoConfigData(rowName)
  self._titleText = videoConfigData.MediaTitle
  self._descText = videoConfigData.MediaDesc
  self._cachedRowName = rowName
  self._bIsLoop = videoConfigData.bLoop
  if fOnMediaPlayEnd then
    if caller then
      self._cachedMediaPlayEndCb = CreateCallBack(fOnMediaPlayEnd, caller)
    else
      self._cachedMediaPlayEndCb = fOnMediaPlayEnd
    end
  end
  if fOnMediaPlayBegin then
    if caller then
      self._cachedMediaPlayBeginCb = CreateCallBack(fOnMediaPlayBegin, caller)
    else
      self._cachedMediaPlayEndCb = fOnMediaPlayBegin
    end
  end
  if self._videoComponent then
    self._videoComponent:InitComponent(needProgressBar)
    self._videoComponent:Play(self._cachedRowName)
  end
end

-- Original source @CommonVideoPopView.lua, lines 78-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoPopView][string:OnNavBack]
CommonVideoPopView.OnNavBack = function(self)
  return false
end

-- Original source @CommonVideoPopView.lua, lines 83-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoPopView][string:OnOpen]
CommonVideoPopView.OnOpen = function(self)
  self._hasClosed = false
  local fCallbackIns = CreateCallBack(self.OnCloseSelfBtnClick, self)
  self._mainView:BindCloseCallBack(fCallbackIns)
  self._mainView:SetTitle(self._titleText)
  self._descTextBlock:SetText(self._descText)
end

-- Original source @CommonVideoPopView.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoPopView][string:OnCloseSelfBtnClick]
CommonVideoPopView.OnCloseSelfBtnClick = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @CommonVideoPopView.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoPopView][string:OnActivate]
CommonVideoPopView.OnActivate = function(self)
  loginfo("CommonVideoPopView:OnActivate() row:", self._cachedRowName)
end

-- Original source @CommonVideoPopView.lua, lines 100-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoPopView][string:OnDeactivate]
CommonVideoPopView.OnDeactivate = function(self)
  loginfo("CommonVideoPopView:OnDeactivate() row:", self._cachedRowName)
  self:OnClose()
end

-- Original source @CommonVideoPopView.lua, lines 105-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoPopView][string:OnClose]
CommonVideoPopView.OnClose = function(self)
  loginfo("CommonVideoPopView:OnClose() row:", self._cachedRowName)
  self._hasClosed = true
  if self._videoComponent then
    self._videoComponent:Stop()
  end
  self._titleText = ""
  self._descText = ""
  self._cachedRowName = ""
  self._cachedMediaPlayBeginCb = nil
  self._cachedMediaPlayEndCb = nil
end

-- Original source @CommonVideoPopView.lua, lines 119-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoPopView][string:OnMediaPlayBegin]
CommonVideoPopView.OnMediaPlayBegin = function(self)
  loginfo("CommonVideoPopView:OnMediaPlayBegin() row:", self._cachedRowName)
  if self._cachedMediaPlayBeginCb then
    self._cachedMediaPlayBeginCb()
  end
end

-- Original source @CommonVideoPopView.lua, lines 126-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoPopView][string:OnMediaPlayEnd]
CommonVideoPopView.OnMediaPlayEnd = function(self)
  loginfo("CommonVideoPopView:OnMediaPlayEnd() row:", self._cachedRowName)
  if self._cachedMediaPlayEndCb then
    self._cachedMediaPlayEndCb()
  end
  if not self._bIsLoop and not self._hasClosed then
    Facade.UIManager:CloseUI(self)
  end
end

-- Original source @CommonVideoPopView.lua, lines 139-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoPopView][string:OnShowBegin]
CommonVideoPopView.OnShowBegin = function(self)
  if IsHD() then
    self:_InitializeGamepadFeature()
  end
end

-- Original source @CommonVideoPopView.lua, lines 145-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoPopView][string:OnHideBegin]
CommonVideoPopView.OnHideBegin = function(self)
  if IsHD() then
    self:_DisableGamepadFeature()
  end
end

-- Original source @CommonVideoPopView.lua, lines 151-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoPopView][string:_InitializeGamepadFeature]
CommonVideoPopView.InitializeGamepadFeature = function(self)
  if IsHD() and not self._navGroup then
    self._navGroup = WidgetUtil.RegisterNavigationGroup(self, self, "Hittest")
    if self._navGroup then
      self._navGroup:MarkIsStackControlGroup()
    end
  end
end

-- Original source @CommonVideoPopView.lua, lines 163-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonVideoView.CommonVideoPopView][string:_DisableGamepadFeature]
CommonVideoPopView.DisableGamepadFeature = function(self)
  if IsHD() and self._navGroup then
    WidgetUtil.RemoveNavigationGroup(self)
    self._navGroup = nil
  end
end

return CommonVideoPopView
