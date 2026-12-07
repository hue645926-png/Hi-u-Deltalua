-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.UIHD.GuideHDClickBtnUI
-- Debug sources: @GuideHDClickBtnUI.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideHDClickBtnUI = {}

-- Original source @GuideHDClickBtnUI.lua, lines 19-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickBtnUI][string:Ctor]
GuideHDClickBtnUI.Ctor = function(self)
  self._wtButton = self:Wnd("Button_81", UIWidgetBase)
  self._realSetSizeWidget = self:Wnd("Image_DE_0", UIImage)
  self._realSetSizeWidget2 = self:Wnd("Image_DE_1", UIImage)
  self._wtText = self:Wnd("wtText", UITextBlock)
  self._wtText2 = self:Wnd("wtText2", UITextBlock)
  self.loopAnimType = 0
end

-- Original source @GuideHDClickBtnUI.lua, lines 32-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickBtnUI][string:OnShowBegin]
GuideHDClickBtnUI.OnShowBegin = function(self)
  if IsHD() then
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._handleInputTypeChanged, self))
    self._wtTips = self:Wnd("DFCanvasPanel_158", UIWidgetBase)
    self:_UpdateShowTips()
  end
end

-- Original source @GuideHDClickBtnUI.lua, lines 39-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickBtnUI][string:_handleInputTypeChanged]
GuideHDClickBtnUI.handleInputTypeChanged = function(self, inputType)
  if IsHD() then
    self:_UpdateShowTips()
  end
end

-- Original source @GuideHDClickBtnUI.lua, lines 44-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickBtnUI][string:OnHide]
GuideHDClickBtnUI.OnHide = function(self)
end

-- Original source @GuideHDClickBtnUI.lua, lines 75-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickBtnUI][string:OnClose]
GuideHDClickBtnUI.OnClose = function(self)
  self._bClose = true
end

-- Original source @GuideHDClickBtnUI.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickBtnUI][string:SetPos]
GuideHDClickBtnUI.SetPos = function(self, pos)
  self.Slot:SetPosition(pos)
end

-- Original source @GuideHDClickBtnUI.lua, lines 85-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickBtnUI][string:SetSize]
GuideHDClickBtnUI.SetSize = function(self, size)
  self:SetCppValue("SizeX", size.X)
  self:SetCppValue("SizeY", size.Y)
end

-- Original source @GuideHDClickBtnUI.lua, lines 91-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickBtnUI][string:SetScale]
GuideHDClickBtnUI.SetScale = function(self, scale)
  self:SetCppValue("Multiple_X", scale)
  self:SetCppValue("Multiple_Y", scale)
end

-- Original source @GuideHDClickBtnUI.lua, lines 96-116.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickBtnUI][string:SetUIType]
GuideHDClickBtnUI.SetUIType = function(self, uiType)
  uiType = setdefault(uiType, 0)
  local uiTypeDict = {
    [0] = 0,
    [1] = 0,
    [2] = 1,
    [3] = 2,
    [4] = 1
  }
  self:SetCppValue("Type", uiTypeDict[uiType])
  self:Set_Type(uiTypeDict[uiType])
  local opacityDict = {
    [0] = 0,
    [1] = 0,
    [2] = 0,
    [3] = 0,
    [4] = 1
  }
  self:SetOpacity(opacityDict[uiType])
end

-- Original source @GuideHDClickBtnUI.lua, lines 118-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickBtnUI][string:GetRealSetSizeWidget]
GuideHDClickBtnUI.GetRealSetSizeWidget = function(self)
  return self._realSetSizeWidget:IsVisible() and self._realSetSizeWidget or self._realSetSizeWidget2
end

-- Original source @GuideHDClickBtnUI.lua, lines 122-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickBtnUI][string:SetTipsText]
GuideHDClickBtnUI.SetTipsText = function(self, text)
  if self._wtText2 then
    self._wtText2:HitTestInvisible()
    self._wtText2:SetText(text)
    self._wtText:Collapsed()
  else
    self._wtText:SetText(text)
  end
end

-- Original source @GuideHDClickBtnUI.lua, lines 132-144.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickBtnUI][string:PlayInAnim]
GuideHDClickBtnUI.PlayInAnim = function(self, loopAnimType)
  self:StopAllAnimations()
  loopAnimType = setdefault(loopAnimType, 0)
  if loopAnimType == 0 then
    self:PlayWidgetAnim(self.Anima_loop, 0)
  elseif loopAnimType == 1 then
    self:PlayWidgetAnim(self.Anima_loop_dianji, 0)
  elseif loopAnimType == 2 then
    self:PlayWidgetAnim(self.Anima_FlickThreeTime, 0)
  end
end

-- Original source @GuideHDClickBtnUI.lua, lines 146-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickBtnUI][string:OnAnimFinished]
GuideHDClickBtnUI.OnAnimFinished = function(self, anim)
end

return GuideHDClickBtnUI
