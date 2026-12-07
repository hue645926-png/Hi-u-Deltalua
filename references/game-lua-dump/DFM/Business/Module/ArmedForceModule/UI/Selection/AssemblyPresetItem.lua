-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetItem
-- Debug sources: @AssemblyPresetItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblyPresetItem = {}

-- Original source @AssemblyPresetItem.lua, lines 18-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetItem][string:Ctor]
AssemblyPresetItem.Ctor = function(self)
  self._wtItemView = self:Wnd("WBP_CommonItemTemplate", IVTemplateBase)
  self._wtItemView:EnableComponent(EComp.ItemBg, false)
  self._wtItemView:EnableComponent(EComp.BottomRightIconText, false)
  self._wtItemView:EnableComponent(EComp.BottomLeftIconText, false)
  local fOnClicked = CreateCallBack(self.OnClicked, self)
  self._wtItemView:BindCustomOnClicked(fOnClicked)
  self._wtPresetName = self:Wnd("DFTextBlock_193", UITextBlock)
  self._wtEmptyIcon = self:Wnd("DFImage_117", UIImage)
  self._wtSlotCompSelected = self:Wnd("WBP_SlotCompSelected", UIWidgetBase)
  if DFHD_LUA == 1 then
    self:SetCppValue("bPreciseClick", false)
  else
    self:SetCppValue("bPreciseClick", true)
  end
end

-- Original source @AssemblyPresetItem.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetItem][string:OnShow]
AssemblyPresetItem.OnShow = function(self)
end

-- Original source @AssemblyPresetItem.lua, lines 45-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetItem][string:OnHide]
AssemblyPresetItem.OnHide = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @AssemblyPresetItem.lua, lines 56-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetItem][string:InitData]
AssemblyPresetItem.InitData = function(self, idx, data, fOnClicked)
  self._propInfo = data.propInfo
  self._index = idx
  self._presetName = data.presetName
  self._bOriginal = data.bOriginal
  self._bLock = data.bLock
  self._lockDesc = data.lockDesc
  self._fOnClicked = fOnClicked
  self:_RefreshView()
end

-- Original source @AssemblyPresetItem.lua, lines 67-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetItem][string:InitCollectionWeaponSkinData]
AssemblyPresetItem.InitCollectionWeaponSkinData = function(self, idx, item, baseWeaponId, bApplied, fOnClicked)
  self._wtPresetName:Collapsed()
  self._index = idx
  self._wtPresetName:Collapsed()
  self._wtEmptyIcon:Collapsed()
  local weaponItem
  if baseWeaponId ~= nil then
    weaponItem = ItemBase:New(baseWeaponId)
    local weaponDesc, partIndexs = WeaponHelperTool.GetWeaponDescriptionFromSkinID(item.id)
    if isvalid(weaponDesc) then
      if item.gid > 0 then
        WeaponAssemblyTool.SetWeaponDescriptionSkinInfoFromPropInfo(weaponDesc, item:GetRawPropInfo())
      end
      weaponItem:SetRawDescObj(weaponDesc)
    end
  end
  self._wtItemView:InitItem(weaponItem or item)
  local iconTextNameComp = self._wtItemView:FindOrAdd(EComp.TopLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.TopLeft, EIVCompOrder.Order1)
  iconTextNameComp:ShowTextOnly(item.name)
  iconTextNameComp:SetCornerStyle()
  self._wtItemView:EnableComponent(EComp.TopLeftIconText, true)
  local selectedComp = self._wtItemView:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
  self._wtItemView:EnableComponent(EComp.TopRightIconText, bApplied)
  self._wtEmptyIcon:Collapsed()
  self._fSkinOnClicked = fOnClicked
end

-- Original source @AssemblyPresetItem.lua, lines 94-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetItem][string:_RefreshView]
AssemblyPresetItem.RefreshView = function(self)
  self:_RefreshPresetName()
  self:_RefreshItemView()
  self:_FreshCellMaskShow()
end

-- Original source @AssemblyPresetItem.lua, lines 101-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetItem][string:_RefreshPresetName]
AssemblyPresetItem.RefreshPresetName = function(self)
  self._wtPresetName:SetText(self._presetName)
end

-- Original source @AssemblyPresetItem.lua, lines 106-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetItem][string:_RefreshItemView]
AssemblyPresetItem.RefreshItemView = function(self)
  if self._propInfo and self._index ~= 1 then
    self._wtItemView:SelfHitTestInvisible()
    local item = ItemBase:New(self._propInfo.id)
    item:SetRawPropInfo(self._propInfo)
    self._wtItemView:InitItem(item)
    local iconTextNameComp = self._wtItemView:FindOrAdd(EComp.TopLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.TopLeft, EIVCompOrder.Order1)
    iconTextNameComp:ShowTextOnly(item.name)
    iconTextNameComp:SetCornerStyle()
    self._wtItemView:EnableComponent(EComp.TopLeftIconText, true)
    self._wtEmptyIcon:Collapsed()
    if self._bOriginal then
      local selectedComp = self._wtItemView:FindOrAdd(EComp.TopRightIconText, UIName2ID.IVUsingComponent, EIVSlotPos.TopRight, EIVCompOrder.Order2)
      self._wtItemView:EnableComponent(EComp.TopRightIconText, true)
    else
      self._wtItemView:EnableComponent(EComp.TopRightIconText, false)
    end
  else
    self._wtItemView:EnableComponent(EComp.TopRightIconText, false)
    self._wtItemView:Collapsed()
    self._wtEmptyIcon:SelfHitTestInvisible()
  end
end

-- Original source @AssemblyPresetItem.lua, lines 133-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetItem][string:_FreshCellMaskShow]
AssemblyPresetItem.FreshCellMaskShow = function(self)
  if self._bLock then
    local maskStr = self._lockDesc
    local maskLockComp = self._wtItemView:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer, EIVCompOrder.Order1)
    maskLockComp:SetDescText(maskStr)
    maskLockComp:SetTextActive(true)
    self._wtItemView:EnableComponent(EComp.GreyMask, true)
  else
    self._wtItemView:EnableComponent(EComp.GreyMask, false)
  end
end

-- Original source @AssemblyPresetItem.lua, lines 145-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetItem][string:SetSelected]
AssemblyPresetItem.SetSelected = function(self, bSelected)
  if bSelected then
    self._wtSlotCompSelected:SelfHitTestInvisible()
  else
    self._wtSlotCompSelected:Collapsed()
  end
end

-- Original source @AssemblyPresetItem.lua, lines 167-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.Selection.AssemblyPresetItem][string:OnClicked]
AssemblyPresetItem.OnClicked = function(self)
  if self._fOnClicked then
    self._fOnClicked(self._index)
  end
  if self._fSkinOnClicked then
    self._fSkinOnClicked(self, self._index)
  end
end

return AssemblyPresetItem
