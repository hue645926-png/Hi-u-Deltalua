-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButton
-- Debug sources: @TopBarButton.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local TopBarButton = {}

-- Original source @TopBarButton.lua, lines 9-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButton][string:Ctor]
TopBarButton.Ctor = function(self)
  self._wtBtn = self:Wnd("DFButton_Top", UIButton)
  self._wtBtn:Event("OnClicked", self.OnHandleClicked, self)
  self._wtBtn:Event("OnPressed", self.OnHandlePressed, self)
  self._wtBtn:Event("OnReleased", self.OnHandleReleased, self)
  self._wtScaleBox = self:Wnd("DFScaleBox_0", UIWidgetBase)
  if self._wtScaleBox then
    self._wtScaleBox:SetStretch(EStretch.None)
  end
  self._wtImgIcon = self:Wnd("DFImage_Icon", UIImage)
  self._wtImgLock = self:Wnd("DFImage_Lock", UIImage)
  self._wtTextTitle = self:Wnd("DFTextBlock_Title", UITextBlock)
  self._wtSizeBox = self:Wnd("DFSizeBox_0", UIWidgetBase)
  self._wtReddotPanel = self:Wnd("DFCanvasPanel_110", UIWidgetBase)
  self._lockData = nil
  self._tweenRenderScale = FVector2D(1, 1)
end

-- Original source @TopBarButton.lua, lines 31-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButton][string:GetReddotPanel]
TopBarButton.GetReddotPanel = function(self)
  if self._wtReddotPanel then
    return self._wtReddotPanel
  end
end

-- Original source @TopBarButton.lua, lines 37-38.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButton][string:OnInitExtraData]
TopBarButton.OnInitExtraData = function(self)
end

-- Original source @TopBarButton.lua, lines 40-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButton][string:SetLockData]
TopBarButton.SetLockData = function(self, lockData)
  self._lockData = lockData
end

-- Original source @TopBarButton.lua, lines 44-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButton][string:SetBtnTitle]
TopBarButton.SetBtnTitle = function(self, titleText)
  if self._wtTextTitle and titleText then
    self._wtTextTitle:SetText(titleText)
    self._wtTextTitle:SelfHitTestInvisible()
  else
    self._wtTextTitle:Collapsed()
  end
end

-- Original source @TopBarButton.lua, lines 53-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButton][string:SetBtnIcon]
TopBarButton.SetBtnIcon = function(self, iconID)
  if iconID then
    self._wtImgIcon:AsyncSetImageID(iconID)
  end
end

-- Original source @TopBarButton.lua, lines 59-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButton][string:SetLastBtnShow]
TopBarButton.SetLastBtnShow = function(self, bLastBtn)
end

-- Original source @TopBarButton.lua, lines 67-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButton][string:SetBtnClickedCallback]
TopBarButton.SetBtnClickedCallback = function(self, fCallbackIns)
  self._fCallbackIns = fCallbackIns
end

-- Original source @TopBarButton.lua, lines 71-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButton][string:OnHandleClicked]
TopBarButton.OnHandleClicked = function(self)
  if self._fCallbackIns then
    self._fCallbackIns()
  end
end

-- Original source @TopBarButton.lua, lines 77-79.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButton][string:OnHandlePressed]
TopBarButton.OnHandlePressed = function(self)
  self:SetIsPressedState(true)
end

-- Original source @TopBarButton.lua, lines 81-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButton][string:OnHandleReleased]
TopBarButton.OnHandleReleased = function(self)
  self:SetIsPressedState(false)
end

-- Original source @TopBarButton.lua, lines 85-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButton][string:SetIsPressedState]
TopBarButton.SetIsPressedState = function(self, bPressed)
  local bUnlock = true
  if self._lockData ~= nil then
    bUnlock = CommonBarUnlockLogic.CheckCanBeClicked(self)
  end
  if bUnlock then
    if self.BP_SetPressType then
      self:BP_SetPressType(bPressed)
    end
  elseif self.IsLock == false and self.BP_SetPressType then
    self:BP_SetPressType(false)
  end
end

-- Original source @TopBarButton.lua, lines 104-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButton][string:SetLengthType]
TopBarButton.SetLengthType = function(self, eTopBarButtonLengthType)
  local Config = Module.CommonBar.Config
  if self.BP_SetLengthType then
    self:BP_SetLengthType(eTopBarButtonLengthType)
  end
  if eTopBarButtonLengthType == Config.ETopBarButtonLengthType.Long then
    self._wtTextTitle:SelfHitTestInvisible()
  else
    self._wtTextTitle:Collapsed()
  end
end

-- Original source @TopBarButton.lua, lines 117-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonBarModule.UI.TopBottomBar.TopBarButton][string:SetTweenProcess]
TopBarButton.SetTweenProcess = function(self, tProcess, bNeedCollapsed)
  if bNeedCollapsed then
    self._tweenRenderScale.X = tProcess
    self._tweenRenderScale.Y = tProcess
    self:SetRenderOpacity(tProcess)
    self:SetRenderScale(self._tweenRenderScale)
    if not IsBuildRegionCN() and self.BP_ShortWidth and self.BP_LongWidth then
      local curWidth = self.BP_ShortWidth + (self.BP_LongWidth - self.BP_ShortWidth) * tProcess
      self._wtSizeBox:SetWidthOverride(curWidth)
    end
  elseif not IsBuildRegionCN() and self.BP_ShortWidth and self.BP_LongWidth then
    local curWidth = self.BP_ShortWidth + (self.BP_LongWidth - self.BP_ShortWidth) * tProcess
    self._wtSizeBox:SetWidthOverride(curWidth)
  end
  if not IsBuildRegionCN() and self._wtTextTitle and self._wtTextTitle.SetRenderOpacity then
    self._wtTextTitle:SetRenderOpacity(tProcess)
  end
end

return TopBarButton
