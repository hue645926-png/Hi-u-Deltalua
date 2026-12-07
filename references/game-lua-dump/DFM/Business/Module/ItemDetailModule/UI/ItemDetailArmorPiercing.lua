-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercing
-- Debug sources: @ItemDetailArmorPiercing.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailArmorPiercing = {}

-- Original source @ItemDetailArmorPiercing.lua, lines 21-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercing][string:Ctor]
ItemDetailArmorPiercing.Ctor = function(self)
  self._wtLevelText = self:Wnd("wPiercingLevel", UIWidgetBase):Wnd("wValueText", UITextBlock)
  self._wtLevelTitleWidget = self:Wnd("wPiercingLevel", UIWidgetBase)
  self._wtLevelTitleText = self._wtLevelTitleWidget:Wnd("TextBlock_128", UITextBlock)
  self._wtUnEquip = self:Wnd("wUnEquip", DFCommonButtonOnly)
  self._wtTipsCheckbox = self:Wnd("_wtDefenceLevelCheckBox", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtTipsCheckbox:Event("OnCheckedHovered", self.OnBtnTipsHoverd, self)
    self._wtTipsCheckbox:Event("OnCheckedUnhovered", self.OnBtnTipsUnhoverd, self)
    self._wtTipsCheckbox:Event("OnUncheckedHovered", self.OnBtnTipsHoverd, self)
    self._wtTipsCheckbox:Event("OnUncheckedUnhovered", self.OnBtnTipsUnhoverd, self)
  else
    self._wtTipsCheckbox:Event("OnCheckStateChanged", self.OnBtnTipsClicked, self)
  end
  self._wtBulletItem = self:Wnd("WBP_CommonItemTemplate", IVCommonItemTemplate)
  self._wtBulletItem:BindCustomOnClicked(CreateCallBack(self.OnBulletItemClicked, self))
  self._wtUnEquip:Event("OnClicked", self.OnBtnUnequipClicked, self)
  self._wtBulletItem:EnableTips()
  self._wtBulletItem:SetTipsCallBack(CreateCallBack(self._TipsCallBack, self))
  if IsHD() then
    self._wtTipsAnchor = UIUtil.WndTipsAnchor(self._wtBulletItem, "DFTipsAnchor_ConsolesTips", self._OnShowTips, self._OnHideTips)
  end
  self.bulletId = nil
  self.bulletItem = nil
  self.gunGid = nil
  self.gunId = nil
  self._fUnEquipWeaponBulletCallback = nil
end

-- Original source @ItemDetailArmorPiercing.lua, lines 58-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercing][string:_TipsCallBack]
ItemDetailArmorPiercing.TipsCallBack = function(self, uiIns)
  if uiIns then
    uiIns:SetTipsData({
      {
        actionName = "ItemDetailUnequipBullet",
        tipsText = ItemDetailConfig.Loc.unEquip
      }
    })
  end
end

-- Original source @ItemDetailArmorPiercing.lua, lines 71-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercing][string:OnOpen]
ItemDetailArmorPiercing.OnOpen = function(self)
end

-- Original source @ItemDetailArmorPiercing.lua, lines 75-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercing][string:SetBullet]
ItemDetailArmorPiercing.SetBullet = function(self, bulletId, gunGid, gunId)
  self.bulletId = bulletId
  self.gunGid = gunGid
  self.gunId = gunId
  self._fUnEquipWeaponBulletCallback = nil
  if bulletId and bulletId ~= 0 then
    if not self.bulletItem or self.bulletItem.id ~= bulletId then
      self.bulletItem = ItemBase:New(bulletId)
    end
    self:_SyncBulletItemBindState()
    local bulletFeature = self.bulletItem:GetFeature()
    self._wtLevelText:SetText(string.format(Module.ItemDetail.Config.Loc.levelText, bulletFeature.penetrateLevel))
    self._wtBulletItem:InitItem(self.bulletItem)
    local shortName = self.bulletItem and self.bulletItem.shortName or ""
    local shortNameSec = self.bulletItem and self.bulletItem.shortNameSec or ""
    if not string.isempty(shortName) then
      local component = self._wtBulletItem:FindOrAdd(EComp.TopLeftTwoLineText, UIName2ID.IVTwoLinesTitleComponent, EIVSlotPos.Top)
      component:SetTwoLineText(shortName, shortNameSec)
      self._wtBulletItem:EnableComponent(EComp.TopLeftIconText, true)
    end
    self:SetWeaponBulletUnEquipVisible(true)
    self:AddLuaEvent(CommonWidgetConfig.Events.evtItemDetailWeaponBulletMouseEnterTip, self._OnBulletMouseEnter, self)
    self:AddLuaEvent(CommonWidgetConfig.Events.evtItemDetailWeaponBulletMouseLeaveTip, self._OnBulletMouseLeave, self)
  else
    self.bulletItem = nil
  end
  if self.bulletItem then
    self._wtLevelTitleWidget:SetCppValue("BpTitle", ItemDetailConfig.Loc.nextBullet)
    self._wtLevelTitleText:Collapsed()
  else
    local bulletCaliber = ""
    local attributeConfig = WeaponHelperTool.GetWeaponAttributeConfig(self.gunId)
    if attributeConfig then
      bulletCaliber = WeaponHelperTool.GetAmmoCaliberByAmmoType(attributeConfig.AmmoType) or ""
      bulletCaliber = StringUtil.SequentialFormat(ItemDetailConfig.Loc.canBeEquipped, bulletCaliber)
    end
    self._wtLevelTitleText:SetText(bulletCaliber)
    self._wtLevelTitleWidget:SetCppValue("BpTitle", bulletCaliber)
    self._wtLevelTitleText:SelfHitTestInvisible()
  end
  self:SetCppValue("Type", self.bulletItem and 0 or 1)
  self:SetType()
end

-- Original source @ItemDetailArmorPiercing.lua, lines 125-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercing][string:OnBtnTipsClicked]
ItemDetailArmorPiercing.OnBtnTipsClicked = function(self, bChecked)
  if self.bulletItem then
    if bChecked then
      local bulletFeature = self.bulletItem:GetFeature()
      self._handle = Module.ItemDetail:OpenArmorPiercingTips(self.bulletId, bulletFeature.penetrateLevel, self._wtTipsCheckbox, self, 40)
    else
      Module.ItemDetail:CloseItemTipsByHandle(self._handle)
    end
  end
end

-- Original source @ItemDetailArmorPiercing.lua, lines 136-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercing][string:OnBtnTipsHoverd]
ItemDetailArmorPiercing.OnBtnTipsHoverd = function(self, bChecked)
  self:OnBtnTipsUnhoverd()
  if self.bulletItem then
    local bulletFeature = self.bulletItem:GetFeature()
    self._handle = Module.ItemDetail:OpenArmorPiercingTips(self.bulletId, bulletFeature.penetrateLevel, self._wtTipsCheckbox, self, 40, onTipLoaded)
  end
end

-- Original source @ItemDetailArmorPiercing.lua, lines 148-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercing][string:OnBtnTipsUnhoverd]
ItemDetailArmorPiercing.OnBtnTipsUnhoverd = function(self, bChecked)
  if self._handle then
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
    self._handle = nil
  end
end

-- Original source @ItemDetailArmorPiercing.lua, lines 160-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercing][string:OnHide]
ItemDetailArmorPiercing.OnHide = function(self)
  self:RemoveAllLuaEvent()
end

-- Original source @ItemDetailArmorPiercing.lua, lines 164-171.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercing][string:_OnBulletMouseEnter]
ItemDetailArmorPiercing.OnBulletMouseEnter = function(self, itemview)
  if not IsHD() then
    return
  end
  if itemview == self._wtBulletItem then
    self:_InitShortcut()
  end
end

-- Original source @ItemDetailArmorPiercing.lua, lines 173-180.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercing][string:_OnBulletMouseLeave]
ItemDetailArmorPiercing.OnBulletMouseLeave = function(self, itemview)
  if not IsHD() then
    return
  end
  if itemview == self._wtBulletItem then
    self:_RemoveShortcut()
  end
end

-- Original source @ItemDetailArmorPiercing.lua, lines 182-187.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercing][string:_InitShortcut]
ItemDetailArmorPiercing.InitShortcut = function(self)
  if not IsHD() then
    return
  end
  self._BeginUnequipShortcut = self:AddInputActionBinding("ItemDetailUnequipBullet", EInputEvent.IE_Pressed, self.OnBtnUnequipClicked, self, EDisplayInputActionPriority.UI_Pop)
end

-- Original source @ItemDetailArmorPiercing.lua, lines 189-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercing][string:_RemoveShortcut]
ItemDetailArmorPiercing.RemoveShortcut = function(self)
  if not IsHD() then
    return
  end
  if self._BeginUnequipShortcut then
    self:RemoveInputActionBinding(self._BeginUnequipShortcut)
    self._BeginUnequipShortcut = nil
  end
end

-- Original source @ItemDetailArmorPiercing.lua, lines 200-226.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercing][string:OnBtnUnequipClicked]
ItemDetailArmorPiercing.OnBtnUnequipClicked = function(self)
  if not self.gunGid then
    return
  end
  local currentTime = TimeUtil.GetCurrentTimeMillis()
  if Module.ItemDetail.Field.reqUnEquipAmmoTime > 0 and currentTime - Module.ItemDetail.Field.reqUnEquipAmmoTime < 0.3 then
    return
  end
  Module.ItemDetail.Field.reqUnEquipAmmoTime = currentTime
  if self._fUnEquipWeaponBulletCallback then
    self._fUnEquipWeaponBulletCallback()
    return
  end
  local weaponItem = Server.LootingServer:GetItemDataByGid(self.gunGid)
  if not weaponItem then
    Module.CommonTips:ShowSimpleTip(Module.ItemDetail.Config.Loc.curCantOp)
    return
  end
  local bRunWarehouseLogic = ItemOperaTool.CheckRunWarehouseLogic()
  if bRunWarehouseLogic then
    ItemOperaTool.DoUnloadingAllAmmo(weaponItem)
  else
    Module.Looting:DoReqUnEquipAmmoByGunGid(weaponItem)
  end
end

-- Original source @ItemDetailArmorPiercing.lua, lines 228-255.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercing][string:OnBulletItemClicked]
ItemDetailArmorPiercing.OnBulletItemClicked = function(self)
  if not self.bulletItem then
    return
  end
  self.bulletItem._bIsOnWeapon = true
  local parentPanel = Module.ItemDetail:GetItemDetailPanelUIInsByLevel(Module.ItemDetail.Config.ETipsLayerLevel.Main)
  local curLayerLevel = math.min(Module.ItemDetail.Field:GetPanelHandleNum() + 1, Module.ItemDetail.Config.ETipsLayerLevel.Second)
  local alignParent = self
  if parentPanel and parentPanel.GetWidget then
    alignParent = parentPanel:GetWidget()
  end
  local newPanelHandle = Module.ItemDetail:OpenItemDetailPanel(self.bulletItem, alignParent, false, false, nil, nil, nil, curLayerLevel)
end

-- Original source @ItemDetailArmorPiercing.lua, lines 257-263.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercing][string:SetTipsBtnVisible]
ItemDetailArmorPiercing.SetTipsBtnVisible = function(self, bShow)
  if bShow then
    self._wtTipsCheckbox:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  else
    self._wtTipsCheckbox:SetVisibility(ESlateVisibility.Collapsed)
  end
end

-- Original source @ItemDetailArmorPiercing.lua, lines 265-267.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercing][string:SetUnEquipWeaponBulletCallback]
ItemDetailArmorPiercing.SetUnEquipWeaponBulletCallback = function(self, fCallback)
  self._fUnEquipWeaponBulletCallback = fCallback
end

-- Original source @ItemDetailArmorPiercing.lua, lines 269-283.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercing][string:SetWeaponBulletUnEquipVisible]
ItemDetailArmorPiercing.SetWeaponBulletUnEquipVisible = function(self, bVisible)
  bVisible = bVisible and not Facade.GameFlowManager:IsInOBMode()
  if bVisible then
    self._wtUnEquip:Visible()
  else
    self._wtUnEquip:Collapsed()
  end
  if Facade.GameFlowManager:IsInOBMode() then
    Timer.DelayCall(0.01, function()
      if Facade.GameFlowManager:IsInOBMode() then
        self._wtUnEquip:Collapsed()
      end
    end)
  end
end

-- Original source @ItemDetailArmorPiercing.lua, lines 286-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.ItemDetailArmorPiercing][string:_SyncBulletItemBindState]
ItemDetailArmorPiercing.SyncBulletItemBindState = function(self)
  if not (self.bulletItem and self.gunGid) or not self.bulletId then
    return
  end
  local weaponItem = Server.LootingServer and Server.LootingServer:GetItemDataByGid(self.gunGid)
  local loadBullets = weaponItem and weaponItem.rawPropInfo and weaponItem.rawPropInfo.weapon and weaponItem.rawPropInfo.weapon.load_bullets
  if not loadBullets then
    return
  end
  local bestBindType = PropBindingType.BindingNotBind
  local bestBindPlayer = 0
  if 0 < #loadBullets then
    local playerState = Facade.GameFlowManager:GetOBOrLocalPlayerState()
    if isvalid(playerState) then
      local teammateSet = playerState:GetTeammateSet()
      local propInfo = loadBullets[#loadBullets]
      if propInfo and propInfo.contain_player_ids then
        for _, playerId in ipairs(propInfo.contain_player_ids) do
          if teammateSet:Contains(playerId) then
            bestBindType = PropBindingType.BindingTeammate
            bestBindPlayer = playerId
            break
          end
        end
      end
    end
  end
  self.bulletItem.bindType = bestBindType
  self.bulletItem.bindPlayerId = bestBindPlayer
end

return ItemDetailArmorPiercing
