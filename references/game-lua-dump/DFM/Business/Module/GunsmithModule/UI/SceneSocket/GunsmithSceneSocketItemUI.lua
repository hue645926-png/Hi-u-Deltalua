-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI
-- Debug sources: @GunsmithSceneSocketItemUI.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GunsmithSceneSocketItemUI = {}

-- Original source @GunsmithSceneSocketItemUI.lua, lines 20-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:Ctor]
GunsmithSceneSocketItemUI.Ctor = function(self)
  self._wtTextName = self:Wnd("wtTextName", UITextBlock)
  self._wtCommonItem = self:Wnd("wt_WBP_CommonItem", IVCommonItemTemplate)
  self._wtCommonItem:EnableComponent(EComp.BottomLeftIconText, false)
  self._wtImageSocketIcon = self:Wnd("wtImageSocketIcon", UIImage)
  self._wtWidgetLineStart = self:Wnd("wtWidgetLineStart", UIWidgetBase)
  self._wtWidgetLineEnd = self:Wnd("wtWidgetLineEnd", UIWidgetBase)
  self._wtWidgetFocus = self:Wnd("wt_WBP_SlotCompSelected", UIWidgetBase)
  self._wtButtonItemUI = self:Wnd("wtButtonItemUI", UIButton)
  self:AddUIButtonClickedEvent(self._wtButtonItemUI, self._OnButtonItemUIClicked)
  if IsHD() then
    self._wtButtonItemUI:Event("OnHovered", self.OnButtonItemUIHover, self)
    self._wtButtonItemUI:Event("OnUnHovered", self.OnButtonItemUIUnHover, self)
  end
  self._wtMissionWidget = self:Wnd("wtMissionWidget", UIWidgetBase)
  self._wtTimeLimitWidget = self:Wnd("WBP_SlotComp_TimeLimit_02", UIWidgetBase)
  self._wtTimeLimitImg = self._wtTimeLimitWidget:Wnd("DFImage_0", UIImage)
  self._socketUIData = nil
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 45-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:OnShowBegin]
GunsmithSceneSocketItemUI.OnShowBegin = function(self)
  if IsHD() then
    self._wtCommonItem:SetCppValue("bIsFocusable", false)
  end
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:Destroy]
GunsmithSceneSocketItemUI.Destroy = function(self)
  self._socketUIData = nil
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 56-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:_OnButtonItemUIClicked]
GunsmithSceneSocketItemUI.OnButtonItemUIClicked = function(self)
  if self._socketUIData == nil then
    return
  end
  local state = self._socketUIData:GetState()
  if state == EGunsmithSceneSocketItemUIDataState.Add then
    LuaGlobalEvents.evtServerShowTip:Invoke(Module.Gunsmith.Config.Loc.GunsmithPartClickAddSocketText)
    return
  end
  local socketData = self:GetSocketData()
  Module.Gunsmith.Config.Events.evtGunsmithOnSceneSocketItemUIClicked:Invoke(socketData)
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 71-84.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:OnButtonItemUIHover]
GunsmithSceneSocketItemUI.OnButtonItemUIHover = function(self)
  if self._socketUIData == nil then
    return
  end
  local bValidItem = self._socketUIData:GetIsAttachValidItem()
  if not bValidItem then
    return
  end
  local socketData = self:GetSocketData()
  GunsmithUIContextLogic.SetShortcutFocusSocket(socketData)
  Module.Gunsmith.Config.Events.evtGunsmithOnSceneSocketItemUIFocus:Invoke(true)
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 86-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:OnButtonItemUIUnHover]
GunsmithSceneSocketItemUI.OnButtonItemUIUnHover = function(self)
  if self._socketUIData == nil then
    return
  end
  local bValidItem = self._socketUIData:GetIsAttachValidItem()
  if not bValidItem then
    return
  end
  GunsmithUIContextLogic.SetShortcutFocusSocket(nil)
  Module.Gunsmith.Config.Events.evtGunsmithOnSceneSocketItemUIFocus:Invoke(false)
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 100-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:UpdateUI]
GunsmithSceneSocketItemUI.UpdateUI = function(self, uiData)
  self:_InternalUpdateUIData(uiData)
  if self._socketUIData == nil then
    self:SetActive(false)
    return
  end
  self:_InternalUpdateUI()
  self:SetActive(true)
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 116-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:PlayAnimation_In]
GunsmithSceneSocketItemUI.PlayAnimation_In = function(self)
  self:PlayAnimation(self.WBP_GunStand_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 120-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:GetLineStartPosition]
GunsmithSceneSocketItemUI.GetLineStartPosition = function(self)
  return self._wtWidgetLineStart:GetPosition()
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 124-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:CheckAbsolutePointInsideSocketItemUI]
GunsmithSceneSocketItemUI.CheckAbsolutePointInsideSocketItemUI = function(self, absolutePoint)
  return UIUtil.CheckAbsolutePointInsideWidget(self._wtButtonItemUI, absolutePoint)
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 128-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:GetSocketData]
GunsmithSceneSocketItemUI.GetSocketData = function(self)
  if self._socketUIData == nil then
    return nil
  end
  return self._socketUIData:GetSocketData()
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:_InternalUpdateUIData]
GunsmithSceneSocketItemUI.InternalUpdateUIData = function(self, data)
  self._socketUIData = data
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 139-148.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:_InternalUpdateUI]
GunsmithSceneSocketItemUI.InternalUpdateUI = function(self)
  self:_InternalUpdateStateUI()
  self:_InternalUpdateIconUI()
  self:_InternalUpdateNameUI()
  self:_InternalUpdateFocus()
  self:_InternalPlayAnimation()
  self:_InternalUpdateMissionUI()
  self:_InternalUpdateExpiredUI()
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 150-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:_InternalUpdateStateUI]
GunsmithSceneSocketItemUI.InternalUpdateStateUI = function(self)
  local state = self._socketUIData:GetState()
  self:SetType(state)
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 155-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:_InternalUpdateIconUI]
GunsmithSceneSocketItemUI.InternalUpdateIconUI = function(self)
  local itemBase, iconPath = self._socketUIData:GetIcon()
  local bUseItemInfo = itemBase ~= nil
  self._wtCommonItem:SetActive(bUseItemInfo)
  self._wtImageSocketIcon:SetActive(not bUseItemInfo)
  if bUseItemInfo then
    self._wtCommonItem:ChangeDefaultMode(EIVItemViewMode.CommonViewItemViewE)
    self._wtCommonItem:InitItem(itemBase)
    return
  end
  self._wtImageSocketIcon:AsyncSetImagePath(iconPath)
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 170-175.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:_InternalUpdateNameUI]
GunsmithSceneSocketItemUI.InternalUpdateNameUI = function(self)
  local bShwoName = self._socketUIData:GetShowName()
  self._wtTextName:SetActive(bShwoName)
  local name = self._socketUIData:GetName()
  self._wtTextName:SetText(name)
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 177-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:_InternalUpdateFocus]
GunsmithSceneSocketItemUI.InternalUpdateFocus = function(self)
  local bFocus = self._socketUIData:GetFocus()
  self._wtWidgetFocus:SetActive(bFocus)
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 182-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:_InternalPlayAnimation]
GunsmithSceneSocketItemUI.InternalPlayAnimation = function(self)
  local state = self._socketUIData:GetState()
  if state ~= EGunsmithSceneSocketItemUIDataState.Add then
    self:StopAnimation(self.WBP_GunStand_GunsmithSceneSocketItemUI_breath)
    return
  end
  self:PlayAnimation(self.WBP_GunStand_GunsmithSceneSocketItemUI_breath, 0, 0, EUMGSequencePlayMode.Forward, 1, true)
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 191-206.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:_InternalUpdateMissionUI]
GunsmithSceneSocketItemUI.InternalUpdateMissionUI = function(self)
  local bShowMissionUI = GunsmithUIContextLogic.IsShowSceneSocketItemMissionUI()
  if not bShowMissionUI then
    self._wtMissionWidget:SetActive(false)
    return
  end
  local missionState = self._socketUIData:GetMissionState()
  if missionState == EGunsmithSceneSocketItemMissionState.Unknow then
    self._wtMissionWidget:SetActive(false)
    return
  end
  local bRight = missionState == EGunsmithSceneSocketItemMissionState.Right
  self._wtMissionWidget:Set_Style(bRight)
  self._wtMissionWidget:SetActive(true)
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 208-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:UpdateLineEndVisible]
GunsmithSceneSocketItemUI.UpdateLineEndVisible = function(self, bActive)
  self._wtWidgetLineEnd:SetActive(bActive)
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:UpdateLineEndPosition]
GunsmithSceneSocketItemUI.UpdateLineEndPosition = function(self, position)
  self._wtWidgetLineEnd:SetPosition(position)
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 216-220.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:_InternalUpdateStateType]
GunsmithSceneSocketItemUI.InternalUpdateStateType = function(self)
  local bValidItem = self._socketUIData:GetIsAttachValidItem()
  local typeIndex = bValidItem and 0 or 1
  self:SetType(typeIndex)
end

-- Original source @GunsmithSceneSocketItemUI.lua, lines 222-240.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GunsmithModule.UI.SceneSocket.GunsmithSceneSocketItemUI][string:_InternalUpdateExpiredUI]
GunsmithSceneSocketItemUI.InternalUpdateExpiredUI = function(self)
  local bIsExpirationItem = self._socketUIData:GetIsExpirationItem()
  if not bIsExpirationItem then
    self._wtTimeLimitWidget:Collapsed()
    return
  end
  local bIsExpired = self._socketUIData:GetIsExpired()
  local imgColor
  if bIsExpired then
    imgColor = Facade.ColorManager:GetSlateColorByRowName("C004")
  else
    imgColor = Facade.ColorManager:GetSlateColorByRowName("C000")
  end
  local bIsValid = isvalid(self._wtTimeLimitImg)
  if bIsValid then
    self._wtTimeLimitImg:SetColorAndOpacity(imgColor)
  end
  self._wtTimeLimitWidget:SelfHitTestInvisible()
end

return GunsmithSceneSocketItemUI
