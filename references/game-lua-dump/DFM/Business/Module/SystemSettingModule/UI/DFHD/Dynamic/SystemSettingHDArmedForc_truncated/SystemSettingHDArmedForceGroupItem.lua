-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>
-- Debug sources: @SystemSettingHDArmedForceGroupItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingHDArmedForc_truncated = {}

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 30-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:Ctor]
SystemSettingHDArmedForc_truncated.Ctor = function(self)
  self._wtGroupName = self:Wnd("wtGroupName", UITextBlock)
  self._wtScrollGridList = UIUtil.WndScrollBox(self, "DFScrollGridBox_Hero", self._OnGetItemCount, self._OnProcessItemWidget)
  self._armedForceId = ""
  self._heroIdList = {}
  self._heroWidgets = {}
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 115-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:InitData]
SystemSettingHDArmedForc_truncated.InitData = function(self, Id, fOnSelected, fOnHover, fGetIsConfiged)
  self._armedForceId = Id
  self._fOnSelected = fOnSelected
  self._fOnHover = fOnHover
  self._fGetIsConfiged = fGetIsConfiged
  local armedForceInfo = ArmedForceDataTable[tostring(Id)]
  if armedForceInfo then
    self._wtGroupName:SetText(armedForceInfo.Name)
  else
    self._wtGroupName:SetText(Module.SystemSetting.Config.Loc.HDSetting.HeroSpecificInput.GlobalNickName)
  end
  self:RefreshView()
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 137-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:OnShowBegin]
SystemSettingHDArmedForc_truncated.OnShowBegin = function(self)
  if self._armedForceId ~= nil then
    self:RefreshView()
  end
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 146-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:_TriggerUnlockAnim]
SystemSettingHDArmedForc_truncated.TriggerUnlockAnim = function(self)
  local lock = self._wtUnlockImage
  if lock then
    self:ToggleLockMask(true)
    lock:PlayAnimation(lock.WBP_SlotCompMaskSmallLock_Unlock, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    Server.HeroServer:DoReadHero(self._heroId)
  end
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 160-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:OnHide]
SystemSettingHDArmedForc_truncated.OnHide = function(self)
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 167-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:RefreshView]
SystemSettingHDArmedForc_truncated.RefreshView = function(self)
  self._wtScrollGridList:RefreshAllItems()
  for _, widget in pairs(self._heroWidgets) do
    widget:RefreshView()
  end
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 227-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:UpdateSelected]
SystemSettingHDArmedForc_truncated.UpdateSelected = function(self)
  local selectedWidget
  for _, widget in pairs(self._heroWidgets) do
    local bSelected = widget:UpdateSelected()
    if bSelected then
      selectedWidget = widget
    end
  end
  return selectedWidget
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 239-276.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:_OnGetItemCount]
SystemSettingHDArmedForc_truncated.OnGetItemCount = function(self)
  if self._armedForceId == 0 then
    return 1
  end
  if 0 < #self._heroIdList then
    return #self._heroIdList
  end
  local serverHeroData = Server.HeroServer:GetHeroData()
  local editorUsedHeroData = {
    {hero_id = 88000000025},
    {hero_id = 88000000026},
    {hero_id = 88000000027},
    {hero_id = 88000000028},
    {hero_id = 88000000029},
    {hero_id = 88000000030},
    {hero_id = 88000000035},
    {hero_id = 88000000036},
    {hero_id = 88000000037},
    {hero_id = 88000000038},
    {hero_id = 88000000039}
  }
  local HeroData = editorUsedHeroData
  local serverHeroNum = 0
  for key, value in pairs(serverHeroData) do
    serverHeroNum = serverHeroNum + 1
  end
  if 0 < serverHeroNum then
    HeroData = serverHeroData
  else
    logwarning("SystemSettingHDArmedForceGroupItem:_OnGetItemCount, serverHeroData num 0!")
  end
  for _, v in pairs(HeroData) do
    local vHeroData = HeroDataTable[tostring(v.hero_id)]
    if self._armedForceId == vHeroData.ArmedForceID then
      table.insert(self._heroIdList, tostring(v.hero_id))
    end
  end
  return #self._heroIdList
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 278-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:_OnProcessItemWidget]
SystemSettingHDArmedForc_truncated.OnProcessItemWidget = function(self, position, itemWidget)
  local heroId = "0"
  if self._heroIdList and #self._heroIdList > 0 then
    heroId = self._heroIdList[position + 1]
  end
  itemWidget:InitData({
    index = position,
    heroId = heroId,
    fCallback = self._fOnSelected,
    fHoverCallback = self._fOnHover,
    fGetIsConfiged = self._fGetIsConfiged
  })
  table.insert(self._heroWidgets, itemWidget)
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 305-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:OnNavClicked]
SystemSettingHDArmedForc_truncated.OnNavClicked = function(self)
  if IsHD() and self._bIsOpenNavClick then
    self:_OnClicked()
  end
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 314-325.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:OnNativeOnMouseButtonDown]
SystemSettingHDArmedForc_truncated.OnNativeOnMouseButtonDown = function(self, inGeometry, inGestureEvent)
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 327-333.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:OnClickedR]
SystemSettingHDArmedForc_truncated.OnClickedR = function(self)
  if DFHD_LUA == 1 and self._fRightButtonCallback then
    self._fRightButtonCallback(self)
  end
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 335-343.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:_OnMouseEnter]
SystemSettingHDArmedForc_truncated.OnMouseEnter = function(self, _, _)
  if DFHD_LUA == 1 then
    if self._fEnterCallback then
      self._fEnterCallback(self)
    end
    self:PlayWidgetAnimAt(self.UnhoverAni, self.UnhoverAni:GetEndTime())
    self:PlayWidgetAnim(self.HoverAni)
  end
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 345-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:SetAbandonDefaultSelect]
SystemSettingHDArmedForc_truncated.SetAbandonDefaultSelect = function(self, abandonDefaultSelect)
  loginfo("SystemSettingHDArmedForceGroupItem:SetAbandonDefaultSelect", abandonDefaultSelect)
  self._abandonDefaultSelect = abandonDefaultSelect
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 351-361.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:SetIsSelected]
SystemSettingHDArmedForc_truncated.SetIsSelected = function(self, bSelected)
  if bSelected then
    self._wtSelectImg:SetVisibility(ESlateVisibility.HitTestInvisible)
    self._wtCompSelected:SelfHitTestInvisible()
    self._wtCompSelected:PlayWidgetAnim(self._wtCompSelected.selected)
  else
    self._wtSelectImg:SetVisibility(ESlateVisibility.Collapsed)
    self._wtCompSelected:StopWidgetAnim(self._wtCompSelected.selected)
    self._wtCompSelected:Collapsed()
  end
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 363-371.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:_OnMouseLeave]
SystemSettingHDArmedForc_truncated.OnMouseLeave = function(self, _, _)
  if DFHD_LUA == 1 then
    if self._fLeaveCallback then
      self._fLeaveCallback(self)
    end
    self:PlayWidgetAnimAt(self.HoverAni, self.HoverAni:GetEndTime())
    self:PlayWidgetAnim(self.UnhoverAni)
  end
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 448-450.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:GetIndex]
SystemSettingHDArmedForc_truncated.GetIndex = function(self)
  return self._itemIndex
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 452-454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:GetHeroId]
SystemSettingHDArmedForc_truncated.GetHeroId = function(self)
  return self._heroId
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 456-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:InvokeClick]
SystemSettingHDArmedForc_truncated.InvokeClick = function(self)
  if self._fCallback then
    self._fCallback(self)
  end
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 462-467.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:OnUnSelect]
SystemSettingHDArmedForc_truncated.OnUnSelect = function(self)
  self:SetIsSelected(false)
  self._wtArmedIcon:SetColorAndOpacity(heroSkillColor.unselect)
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 469-473.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:OnSelect]
SystemSettingHDArmedForc_truncated.OnSelect = function(self)
  self:SetIsSelected(true)
  self._wtArmedIcon:SetColorAndOpacity(heroSkillColor.select)
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 475-477.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:OnOperated]
SystemSettingHDArmedForc_truncated.OnOperated = function(self)
  self._wtOperateImage:SetVisibility(ESlateVisibility.Visible)
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 479-481.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:OnUnOperated]
SystemSettingHDArmedForc_truncated.OnUnOperated = function(self)
  self._wtOperateImage:SetVisibility(ESlateVisibility.Collapsed)
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 483-485.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:SetSelectedExpertIcon]
SystemSettingHDArmedForc_truncated.SetSelectedExpertIcon = function(self, armId)
  self._wtArmedIcon:AsyncSetImagePath(Module.Hero.Config.ExpertIconMapping[armId])
end

-- Original source @SystemSettingHDArmedForceGroupItem.lua, lines 487-491.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Dynamic.SystemSettingHDArmedForc<truncated>][string:SetTempLockIcon]
SystemSettingHDArmedForc_truncated.SetTempLockIcon = function(self, Id)
  self._wtMainContentPanel:Collapsed()
  self._wtTempLockIcon:HitTestInvisible()
  self._wtTempLockIcon:AsyncSetImagePath(Module.Hero.Config.LockHeroIcon[Id])
end

return SystemSettingHDArmedForc_truncated
