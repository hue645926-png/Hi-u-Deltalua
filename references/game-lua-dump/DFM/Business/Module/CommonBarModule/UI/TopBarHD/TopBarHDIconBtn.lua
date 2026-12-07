-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHDIconBtn
-- Debug sources: @TopBarHDIconBtn.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TopBarHDIconBtn = {}

-- Original source @TopBarHDIconBtn.lua, lines 15-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHDIconBtn][string:Ctor]
TopBarHDIconBtn.Ctor = function(self)
  self._wtBtn = self:Wnd("DFButton_Icon", UIButton)
  self._wtBtn:Event("OnClicked", self.OnHandleClicked, self)
  self._wtImgIcon = self:Wnd("DFImage_Icon", UIImage)
  self._wtTipsAnchor_HoverTips = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_HoverTips", self._OnShowHoverTips, self._OnHideHoverTips, self)
  self._wtKeyIconBox = self:Wnd("KeyIconBox_Icon", HDKeyIconBox)
  self._wtRedDot = self:Wnd("WBP_CommonOthersPoint", UIWidgetBase)
end

-- Original source @TopBarHDIconBtn.lua, lines 27-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHDIconBtn][string:OnInitExtraData]
TopBarHDIconBtn.OnInitExtraData = function(self, tabInfo)
  self.tipAnchorUIID = tabInfo.tipAnchorUIID
  self.keyActionName = tabInfo.keyIconActionName
  self.enName = tabInfo.enName
  self.bRecovery = tabInfo.enName == "Recovery"
  self.colorKey = tabInfo.colorKey
end

-- Original source @TopBarHDIconBtn.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHDIconBtn][string:OnOpen]
TopBarHDIconBtn.OnOpen = function(self)
  self:InitTabInfo()
end

-- Original source @TopBarHDIconBtn.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHDIconBtn][string:OnShow]
TopBarHDIconBtn.OnShow = function(self)
  self:_BindKeyBoxAction(true, self.keyActionName)
end

-- Original source @TopBarHDIconBtn.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHDIconBtn][string:OnHide]
TopBarHDIconBtn.OnHide = function(self)
  self:Reset()
end

-- Original source @TopBarHDIconBtn.lua, lines 47-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHDIconBtn][string:InitTabInfo]
TopBarHDIconBtn.InitTabInfo = function(self)
  if self.tipAnchorUIID and self.tipAnchorUIID ~= "" then
    self._fShowHoverCallbackIns = CreateCallBack(function(self, tipAnchorUIID, bRecovery)
      CommonBarHDBtnLogic._OnShowTips4Anchor(self, tipAnchorUIID, bRecovery)
    end, self, self.tipAnchorUIID, self.bRecovery)
    self._fHideHoverCallbackIns = CreateCallBack(function(self)
      CommonBarHDBtnLogic._OnHideTips4Anchor(self)
    end, self)
  else
    local fCustomShowHandler = CommonBarHDBtnLogic.CustomShowTipsAnchorHandler[self.enName]
    if fCustomShowHandler then
      self._fShowHoverCallbackIns = CreateCallBack(function(self)
        fCustomShowHandler(self)
      end, self)
    end
    local fCustomHideHandler = CommonBarHDBtnLogic.CustomHideTipsAnchorHandler[self.enName]
    if fCustomHideHandler then
      self._fHideHoverCallbackIns = CreateCallBack(function(self)
        fCustomHideHandler(self)
      end, self)
    end
  end
  if self.colorKey and self.colorKey ~= "" then
    local linearColor = Facade.ColorManager:GetLinerColor(self.colorKey)
    self:SetColorAndOpacity(linearColor)
  else
    local linearColor = Facade.ColorManager:GetLinerColor("White")
    self:SetColorAndOpacity(linearColor)
  end
end

-- Original source @TopBarHDIconBtn.lua, lines 79-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHDIconBtn][string:SetLockData]
TopBarHDIconBtn.SetLockData = function(self, lockData)
  self._lockData = lockData
end

-- Original source @TopBarHDIconBtn.lua, lines 83-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHDIconBtn][string:SetBtnTitle]
TopBarHDIconBtn.SetBtnTitle = function(self, titleText)
end

-- Original source @TopBarHDIconBtn.lua, lines 86-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHDIconBtn][string:SetBtnIcon]
TopBarHDIconBtn.SetBtnIcon = function(self, iconID)
  if iconID then
    self._wtImgIcon:AsyncSetImageID(iconID)
  end
end

-- Original source @TopBarHDIconBtn.lua, lines 92-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHDIconBtn][string:SetBtnIconByPath]
TopBarHDIconBtn.SetBtnIconByPath = function(self, iconImagePath)
  if iconImagePath then
    self._wtImgIcon:AsyncSetImagePath(iconImagePath)
  end
end

-- Original source @TopBarHDIconBtn.lua, lines 98-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHDIconBtn][string:SetLastBtnShow]
TopBarHDIconBtn.SetLastBtnShow = function(self, bLastBtn)
end

-- Original source @TopBarHDIconBtn.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHDIconBtn][string:SetBtnClickedCallback]
TopBarHDIconBtn.SetBtnClickedCallback = function(self, fCallbackIns)
  self._fCallbackIns = fCallbackIns
end

-- Original source @TopBarHDIconBtn.lua, lines 111-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHDIconBtn][string:GetTipsAnchor]
TopBarHDIconBtn.GetTipsAnchor = function(self)
  return self._wtTipsAnchor_HoverTips
end

-- Original source @TopBarHDIconBtn.lua, lines 115-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHDIconBtn][string:SetTipsHandle]
TopBarHDIconBtn.SetTipsHandle = function(self, tipsHandle)
  self._curTipsHandle = tipsHandle
end

-- Original source @TopBarHDIconBtn.lua, lines 119-121.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHDIconBtn][string:GetTipsHandle]
TopBarHDIconBtn.GetTipsHandle = function(self)
  return self._curTipsHandle
end

-- Original source @TopBarHDIconBtn.lua, lines 123-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHDIconBtn][string:Reset]
TopBarHDIconBtn.Reset = function(self)
  self._wtTipsAnchor_HoverTips:HideTipsManually()
  self:_BindKeyBoxAction(false)
end

-- Original source @TopBarHDIconBtn.lua, lines 141-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBarHD.TopBarHDIconBtn][string:_BindKeyBoxAction]
TopBarHDIconBtn.BindKeyBoxAction = function(self, bEnable, keyActionName)
  if bEnable and keyActionName ~= nil and keyActionName ~= "" then
    if not self._keyActionHandle then
      self._keyActionHandle = self:AddInputActionBinding("OpenRecovery", EInputEvent.IE_Pressed, self._OnOpenRecoveryPop, self, EDisplayInputActionPriority.UI_Stack)
    end
    self._wtKeyIconBox:InitKeyIcon(keyActionName)
  elseif self._keyActionHandle then
    self:RemoveInputActionBinding(self._keyActionHandle)
    self._keyActionHandle = nil
  end
end

return TopBarHDIconBtn
