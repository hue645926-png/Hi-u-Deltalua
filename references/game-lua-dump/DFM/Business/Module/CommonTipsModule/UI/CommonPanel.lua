-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonTipsModule.UI.CommonPanel
-- Debug sources: @CommonPanel.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonPanel = {}

-- Original source @CommonPanel.lua, lines 11-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPanel][string:Ctor]
CommonPanel.Ctor = function(self)
  loginfo("CommonPanel:Ctor")
  self._msgText = self:Wnd("TracebackText", UITextBlock)
  self._wtConfirmBtn = self:Wnd("ConfirmBtn", UIButton)
end

-- Original source @CommonPanel.lua, lines 18-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPanel][string:OnInitExtraData]
CommonPanel.OnInitExtraData = function(self, msg, enterFunc)
  self._msgText:SetText(msg)
  if enterFunc == 2 then
    self._wtConfirmBtn:Event("OnClicked", self._OnQuitGameBtnClick, self)
    return
  end
  self._wtConfirmBtn:Event("OnClicked", self._OnCloseBtnClick, self)
end

-- Original source @CommonPanel.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPanel][string:OnOpen]
CommonPanel.OnOpen = function(self)
  loginfo("CommonPanel:OnOpen")
end

-- Original source @CommonPanel.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPanel][string:OnClose]
CommonPanel.OnClose = function(self)
  loginfo("CommonPanel:OnClose")
end

-- Original source @CommonPanel.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPanel][string:_OnQuitGameBtnClick]
CommonPanel.OnQuitGameBtnClick = function(self)
  self:QuitGameTips()
end

-- Original source @CommonPanel.lua, lines 39-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPanel][string:_OnCloseBtnClick]
CommonPanel.OnCloseBtnClick = function(self)
  loginfo("close_Commonpanel")
  Facade.UIManager:CloseUI(self)
end

-- Original source @CommonPanel.lua, lines 44-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonTipsModule.UI.CommonPanel][string:QuitGameTips]
CommonPanel.QuitGameTips = function(self)
  loginfo("QuitGameTips")
  local UICacheList = {
    UIUtil.CreateCacheInfo(UIName2ID.LoginInterface)
  }
  UIManager:BatchShowStackUI(UICacheList)
  Facade.UIManager:CloseUI(self)
  Facade.ProtoManager:TryDisConnectServer(true)
end

return CommonPanel
