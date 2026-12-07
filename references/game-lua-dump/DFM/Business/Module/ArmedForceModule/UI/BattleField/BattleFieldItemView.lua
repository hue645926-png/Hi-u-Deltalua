-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.BattleField.BattleFieldItemView
-- Debug source: @BattleFieldItemView.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/BattleField/BattleFieldItemView.lua
-- Native chunk: module_bytecode/000209_BattleFieldItemView.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local BattleFieldItemView = ui("BattleFieldItemView")
local LogAnalysisTool = require("DFM.StandaloneLua.BusinessTool.LogAnalysis.LogAnalysisTool")
local ButtonIdConfig = require("DFM.StandaloneLua.BusinessTool.LogAnalysis.ButtonIdConfig")
local ButtonIdEnum = ButtonIdConfig.Enum
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local BattleFieldSelectionDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldSelectionDataLogic")
local BattleFieldPresetLogic = require("DFM.Business.Module.ArmedForceModule.Logic.BattleField.BattleFieldPresetLogic")
local ArmedForceExpiredLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceExpiredLogic")
local IVCommonItemTemplate = require("DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate")
local EComp = Module.CommonWidget.Config.EIVWarehouseTempComponent
local UWidgetLayoutLibrary = import("WidgetLayoutLibrary")
local CommonWidgetConfig = require("DFM.Business.Module.CommonWidgetModule.CommonWidgetConfig")
local EIVSlotPos = CommonWidgetConfig.EIVSlotPos

function BattleFieldItemView:Ctor()
  self._wtItemTemplate = self:Wnd("WBP_CommonItemTemplate", IVCommonItemTemplate)
  self._wtItemTemplate:BindCustomOnClicked(self._OnBattleFieldItemViewClicked, self)
  self._wtTextMini = self:Wnd("TextBlock_titleMini", UITextBlock)
  self._wtTextName = self:Wnd("TextBlock_titleName", UITextBlock)
  self._wtImgTime = self:Wnd("DFImage_Time", UIImage)
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._OnHovered, self._OnUnhovered)
end

function BattleFieldItemView:OnInitExtraData()
end

function BattleFieldItemView:OnOpen()
end

function BattleFieldItemView:OnShow()
  if IsHD() then
    local mousePos = UWidgetLayoutLibrary.GetMousePositionOnPlatform()
    local bInside = UIUtil.CheckAbsolutePointInsideWidget(self, mousePos)
    if bInside then
      self:ShowCommonHoverTipsHD(true)
    else
      self:ShowCommonHoverTipsHD(false)
    end
  end
end

function BattleFieldItemView:OnHideBegin()
  if IsHD() then
    self:ShowCommonHoverTipsHD(false)
  end
end

function BattleFieldItemView:_OnHovered()
  loginfo("BattleFieldItemView:_OnHovered()")
  if IsHD() then
    if self:IsInHideBeginState() or self:IsInHideState() then
      return
    end
    self:ShowCommonHoverTipsHD(true)
  end
end

function BattleFieldItemView:_OnUnhovered()
  loginfo("BattleFieldItemView:_OnUnhovered()")
  if IsHD() then
    if self:IsInHideBeginState() or self:IsInHideState() then
      return
    end
    self:ShowCommonHoverTipsHD(false)
  end
end

function BattleFieldItemView:GetTipsAnchor()
  return self._wtDFTipsAnchor
end

function BattleFieldItemView:ShowCommonHoverTipsHD(bHovered)
  local bIsReady2Go, readyState = Server.MatchServer:GetIsReadytoGo()
  if bIsReady2Go or bHovered and (self:IsInHideBeginState() or self:IsInHideState()) then
    return
  end
  if IsHD() then
    if bHovered and not self._bClosedTips then
      local data = {}
      if self.item then
        local equipmentFeature = self.item:GetFeature(EFeatureType.Equipment)
        local weaponFeature = self.item:GetFeature(EFeatureType.Weapon)
        if bHovered and weaponFeature and not weaponFeature:IsMeleeWeapon() and not ItemHelperTool.IsArmedForceWithTDMSlotType(self.slotType) then
          data.actionName = "Assembly_AssembleGun"
          
          function data.func()
            local bExecResult = BattleFieldPresetLogic.TryToAssemlyMPGunInSlot(self.item)
            if bExecResult then
              self._bClosedTips = true
              Timer.DelayCall(0.2, function()
                self._bClosedTips = false
              end, self)
            else
              Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.CantGoToWeaponAssemblyNeedDownload)
              self:_OnBattleFieldItemViewClicked()
            end
          end
          
          data.caller = self
        end
      end
      if next(data) then
        Module.ArmedForce:ShowAssembledTips({
          {
            id = UIName2ID.Assembled_CommonHDKeyTips_V1,
            data = data
          }
        }, self)
      end
    else
      Module.ArmedForce:RemoveAssembledTips(self)
    end
  end
end

function BattleFieldItemView:OnClose()
  self.item = nil
  if not hasdestroy(self._wtItemTemplate) then
    self._wtItemTemplate:UnBindCustomOnClicked()
  end
  if not hasdestroy(self._redDotIns) then
    Module.ReddotTrie:UnRegisterDynamicReddot(EReddotTrieObserverType.Collection, ECollectionDynamicDataType.WeaponSkin, self._redDotIns)
  end
  self._redDotIns = nil
end

function BattleFieldItemView:InitSlotType(slotType)
  self.slotType = slotType
end

function BattleFieldItemView:_RefreshExpiredIcon()
  local bShowExpiredIcon = false
  if self.item then
    local bWeaponExpired, bCauseByPart = ArmedForceExpiredLogic.CheckExpired(self.item)
    bShowExpiredIcon = bWeaponExpired
  end
  if bShowExpiredIcon then
    self._wtImgTime:SelfHitTestInvisible()
  else
    self._wtImgTime:Collapsed()
  end
end

function BattleFieldItemView:SetCommonItem(item)
  self._wtItemTemplate:EnableComponent(EComp.BottomLeftIconText, false)
  self._wtItemTemplate:EnableComponent(EComp.ItemBg, false)
  self._wtItemTemplate:EnableComponent(EComp.BottomRightIconText, false)
  self._wtItemTemplate:EnableComponent(EComp.ItemQuality, false)
  self._wtItemTemplate:EnableComponent(EComp.ItemSelected, false)
  if item then
    self.item = item
    self._wtItemTemplate.itemviewMode = Module.CommonWidget.Config.EIVItemViewMode.EquipmentSlotItemView
    self._wtItemTemplate:ChangeDefaultMode()
    self._wtItemTemplate:InitItem(item)
    self._wtItemTemplate:EnableComponent(EComp.BottomLeftExpireIcon, false)
    local itemIcon = self._wtItemTemplate:GetComponent(EComp.ItemIcon)
    itemIcon:SelfHitTestInvisible()
    self:_CheckWeaponDownload()
    self._wtTextName:SetText(item.name)
    local typeName = Module.Inventory.Config.SlotNameMapping[self.slotType] or Module.ArmedForce.Config.Loc.NoConfig
    local slotNameStr = typeName
    if slotNameStr then
      self._wtTextMini:SetText(slotNameStr)
    end
    local skinID = ItemBase.GetWeaponSkinIDFromPropInfo(item:GetRawPropInfo())
    local itemType = ItemHelperTool.GetMainTypeById(skinID)
    local itemSubType = ItemHelperTool.GetSubTypeById(skinID)
    if self.slotType == ESlotType.MP_ArmedForceTDMProp and Server.CollectionServer:CheckMPArmPropAnyConfigSkinID(item.id) then
      local skinIDList = Server.CollectionServer:GetMPArmPropSkinIDList(item.id)
      if skinIDList and 0 < #skinIDList then
        do
          local fCheckFunc = CreateCallBack(function(self, curUpdateReddotObType)
            for _, id in ipairs(skinIDList) do
              if Server.CollectionServer:IsPropWithRedDot(id) then
                return true
              end
            end
            return false
          end, self)
          if isvalid(self._redDotIns) and self._redDotIns:GetIsValid() then
            Module.ReddotTrie:UpdateDynamicReddot(self._wtItemTemplate, EReddotTrieObserverType.Collection, ECollectionDynamicDataType.WeaponSkin, self._redDotIns, fCheckFunc, nil)
          else
            self._redDotIns = Module.ReddotTrie:RegisterDynamicReddot(EReddotTrieObserverType.Collection, ECollectionDynamicDataType.WeaponSkin, fCheckFunc, nil, self._wtItemTemplate, {
              EReddotType.Normal
            })
          end
        end
      end
    end
    if IsHD() then
      self:Visible()
    end
  else
    self.item = nil
    local itemIcon = self._wtItemTemplate:GetComponent(EComp.ItemIcon)
    itemIcon:Collapsed()
    self._wtTextName:SetText(Module.ArmedForce.Config.Loc.NoConfig)
    self._wtTextMini:SetText(Module.ArmedForce.Config.Loc.NoConfig)
    self:Collapsed()
  end
  self:_RefreshExpiredIcon()
end

function BattleFieldItemView:_CheckWeaponDownload()
  if not self.item then
    self._wtItemTemplate:EnableComponent(EComp.TopRightDownload, false)
    return
  end
  local downloadComp = self._wtItemTemplate:FindOrAdd(EComp.TopRightDownload, UIName2ID.IVTextIconComponent, EIVSlotPos.TopRight)
  downloadComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.WeaponDownload)
  downloadComp:BindItem(self.item)
  self._wtItemTemplate:EnableComponent(EComp.TopRightDownload, true)
  downloadComp:RefreshComponent()
end

function BattleFieldItemView:_OnBattleFieldItemViewClicked()
  Module.ArmedForce.Config.evtOnAssemblyWeaponClicked:Invoke(self.slotType)
  if ItemHelperTool.IsMPEquipmentSlotType(self.slotType) then
    Facade.UIManager:AsyncShowUI(UIName2ID.AssemblySelectionMPMain, nil, nil, self.slotType, ESlotGroup.MPApply)
  end
  if self.slotType == ESlotType.MP_MainWeapon then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPMainWeapon)
  elseif self.slotType == ESlotType.MP_SecondaryWeapon then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPSecondaryWeapon)
  elseif self.slotType == ESlotType.MP_MeleeWeapon then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPMeleeWeapon)
  elseif self.slotType == ESlotType.MP_ArmedForceTDMProp then
    LogAnalysisTool.SignButtonClicked(ButtonIdEnum.MPArmedForceTDMProp)
  end
end

return BattleFieldItemView
