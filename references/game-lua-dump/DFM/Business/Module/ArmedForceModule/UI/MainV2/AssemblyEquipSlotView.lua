-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.MainV2.AssemblyEquipSlotView
-- Debug source: @AssemblyEquipSlotView.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/MainV2/AssemblyEquipSlotView.lua
-- Native chunk: module_bytecode/000232_AssemblyEquipSlotView.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local CommonItemHighlight = require("DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighlight")
local IVMainIconComponent = require("DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMainIconComponent")
local IVQualityComponent = require("DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVQualityComponent")
local ArmedForceConfig = require("DFM.Business.Module.ArmedForceModule.ArmedForceConfig")
local InventoryConfig = require("DFM.Business.Module.InventoryModule.InventoryConfig")
local ItemHelperTool = require("DFM.StandaloneLua.BusinessTool.ItemHelperTool")
local ItemOperaTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemOperaTool")
local OutfitDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.OutfitDataLogic")
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local WeaponHelperTool = require("DFM.StandaloneLua.BusinessTool.WeaponHelperTool")
local ArmedForceExpiredLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForceExpiredLogic")
local ButtonName2ID = require("DFM.StandaloneLua.BusinessTool.LogAnalysis.ButtonIdConfig")
local TextStyleBlueprintLib = import("TextStyleBlueprintLib")
local WidgetUtil = require("DFM.YxFramework.Util.WidgetUtil")
local UAmmoDataManager = import("AmmoDataManager")
local FAnchors = import("Anchors")
local ammoMgr = UAmmoDataManager.Get()
local EComp = Module.CommonWidget.Config.EIVWarehouseTempComponent
local EIVSlotPos = Module.CommonWidget.Config.EIVSlotPos
local EIVCompOrder = Module.CommonWidget.Config.EIVCompOrder
local EIVItemViewMode = Module.CommonWidget.Config.EIVItemViewMode
local AssemblyEquipSlotView = ui("AssemblyEquipSlotView")
local DefaultColor = "C001"
if IsHD() then
  DefaultColor = "C002"
end
local AbnormalColor = "C004"

function AssemblyEquipSlotView:Ctor()
  self._slotType = self.Bp_SlotType
  self._slotGroup = self.BP_SlotGroup
  if self._slotGroup == ESlotGroup.None then
    self._slotGroup = Server.ArmedForceServer:GetCurSlotGroupId()
  end
  self.item = nil
  self._wtSoldOutInsId = nil
  self:_InitWidget()
  self:_InitSetup()
  if IsHD() then
    self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._OnHovered, self._OnUnhovered)
  end
  if IsHD() then
    self:SetCppValue("bIsFocusable", true)
  end
  self._wtTimeImg = self:Wnd("DFImage_Time", UIImage)
  self._wtDownload = self:Wnd("WBP_SlotCompDownload", UIWidgetBase)
  self._wtDownload:Collapsed()
end

function AssemblyEquipSlotView:OnHideBegin()
  if WidgetUtil.IsGamepad() then
    self:SetFocusLogic(false)
  else
    self:ShowCommonHoverTipsHD(false)
  end
end

function AssemblyEquipSlotView:OnClose()
  if self._wtSoldOutInsId then
    Facade.UIManager:RemoveSubUI(self, UIName2ID.IVSoldOutAbnormalComponent, self._wtSoldOutInsId)
    self._wtSoldOutInsId = nil
  end
end

function AssemblyEquipSlotView:OnDeactivate()
end

function AssemblyEquipSlotView:OnHide()
  Module.ArmedForce:RemoveAssembledTips(self)
  Module.CommonWidget:UnregisterCommonDragDrop(self)
  self:RemoveAllLuaEvent()
end

function AssemblyEquipSlotView:OnShowBegin()
  Module.CommonWidget:RegisterCommonDragDrop(self)
  Module.CommonWidget:InitCommonDragConfig(self, self._slotType)
  self:_CheckRentalStatus()
  self:AddListeners()
  self:RefreshView()
  if IsHD() then
    self:Visible()
  end
end

function AssemblyEquipSlotView:OnShow()
  self._bClosedTips = false
  local mousePos = UWidgetLayoutLibrary.GetMousePositionOnPlatform()
  local bInside = UIUtil.CheckAbsolutePointInsideWidget(self, mousePos)
  if bInside then
    if WidgetUtil.IsGamepad() then
      self:SetFocusLogic(true)
    else
      self:ShowCommonHoverTipsHD(true)
    end
  elseif WidgetUtil.IsGamepad() then
  else
    self:ShowCommonHoverTipsHD(false)
  end
end

function AssemblyEquipSlotView:AddListeners()
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtCurSlotGroupIdChanged, self._OnCurSlotGroupIdChanged, self)
  self:AddLuaEvent(Server.GunsmithServer.Events.evtCSWAssemblyApplySkinRes, self._OnApplySkin, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtSubViewChanged, self.OnSubViewChanged, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtEquipAbnormalChanged, self.OnEquipAbnormalChanged, self)
  self:AddLuaEvent(Server.InventoryServer.Events.evtInventoryFetchFinished, self._OnInventoryFetchFinished, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtPresetFitSampleItemFinished, self.OnPresetFitSampleItemFinished, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtOutFitBulletNumChanged, self.OnOutFitBulletNumChanged, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtOutFitCapacityChanged, self.OnOutFitCapacityChanged, self)
  self:AddLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult, self._OnDownloadFinished, self, false)
  if IsHD() then
    self:SetCppValue("bHandleHover", true)
  else
    self:SetCppValue("bHandleHover", false)
  end
end

function AssemblyEquipSlotView:_InitWidget()
  self._wtBgImg = self:Wnd("wtBgImg", UIWidgetBase)
  self._wtEmptyIconRoot = self:Wnd("wtEmptyIconRoot", UIWidgetBase)
  self._wtHighlight = self:Wnd("wtHighlight", CommonItemHighlight)
  self._wtMainIcon = self:Wnd("wtMainIcon", IVMainIconComponent)
  self._wtNeedBuy = self:Wnd("WBP_SlotCompShoppingCart", UIWidgetBase)
  self._wtAbnormalTips = self:Wnd("Reminder_Icon", UIImage)
  self._wtAbnormalTips:Collapsed()
  self._wtEmptyIcon = self:Wnd("wtEmptyIcon", UIImage)
  self._wtItemName = self:Wnd("DFTextBlock_427", UITextBlock)
  self._wtSlotName = self:Wnd("DFTextBlock_193", UITextBlock)
  self._wtItemQuality = self:Wnd("wtItemQuality", IVQualityComponent)
  self._wtBottomRightIconText = self:Wnd("wtBottomRightIconText", IVTextIconComponent)
  self._wtBottomRightIconText:SetComponentPos(EIVSlotPos.BottomRight)
  self._wtBottomRightIconText:GetItemViewMode(EIVItemViewMode.EquipmentSlotItemView)
  self._wtBottomRightIconText:SetStyle(Module.CommonWidget.Config.EIVIconTextStyle.Custom)
  self._wtCanvasPanel = self:Wnd("CanvasPanel_0", UIWidgetBase)
  TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtBottomRightIconText._wtMainText, DefaultColor)
  self:_InitMeleeWidget()
end

function AssemblyEquipSlotView:_InitMeleeWidget()
  local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
  if self._slotType == ESlotType.MeleeWeapon then
    if slotGroupId == ESlotGroup.Player or slotGroupId == ESlotGroup.SOLChallenge then
      self._wtMainIcon:GetItemViewMode(EIVItemViewMode.WHEquipmentItemView)
    elseif IsHD() then
      self._wtMainIcon:GetItemViewMode(EIVItemViewMode.EquipmentSlotItemView)
    else
      self._wtMainIcon:GetItemViewMode(EIVItemViewMode.ListItemView)
    end
  elseif self._slotType == ESlotType.Pistrol then
    self._wtMainIcon:GetItemViewMode(EIVItemViewMode.EquipmentPistrolSlotItemView)
  else
    self._wtMainIcon:GetItemViewMode(EIVItemViewMode.EquipmentSlotItemView)
  end
end

function AssemblyEquipSlotView:InitServerSlot(slotType, groupId)
  self._slotType = slotType
  self._slotGroup = groupId
end

function AssemblyEquipSlotView:InitGroup(groupId)
  self._slotGroup = groupId
end

function AssemblyEquipSlotView:InitSlotType(slotType)
  self._slotType = slotType
end

function AssemblyEquipSlotView:_InitSetup()
  self:SetCppValue("DragMode", Module.CommonWidget:GetDefaultDragMode())
  self:SetCppValue("bIgnoreFirstSample", false)
  self:SetCppValue("DragThreshold", 20)
  local maxDragPointSampleNum = Module.CommonWidget:GetMaxDragPointSampleNum()
  self:SetCppValue("MaxDragPointSampleNum", maxDragPointSampleNum)
  local dragAngle = Module.CommonWidget:GetDragAngle()
  self:SetCppValue("DragAngle", dragAngle)
end

function AssemblyEquipSlotView:RefreshView()
  local selfSlot = self:_GetSelfSlot()
  self.item = selfSlot:GetEquipItem()
  self:_OnRefreshSlot(self.item)
  self:_CheckInteractive()
end

function AssemblyEquipSlotView:_OnRefreshSlot(item)
  if item then
    self._wtEmptyIconRoot:Collapsed()
    if self.bUseHDStyle then
      self._wtEmptyTxt:Collapsed()
    end
    self:_InitItem(item)
    if self.Bp_SetType then
      self:Bp_SetType(1)
    end
    self._wtBottomRightIconText:BindItem(item)
    self:_CheckBottomRightIconText(item)
    if item.bNeedBuy then
      local weaponFeature = item:GetFeature(EFeatureType.Weapon)
      if self._slotGroup == ESlotGroup.OutFit and weaponFeature then
        local bSoldOut = self:_CheckOutFitWeaponSoldOut()
        if bSoldOut then
          self._wtNeedBuy:Collapsed()
          self:_SetSoldOut(true)
        else
          self._wtNeedBuy:SelfHitTestInvisible()
          self:_SetSoldOut(false)
        end
      else
        local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(item.id)
        local propInfo = item:GetRawPropInfo()
        local durabilitylvl = 0
        if Server.ComparePriceServer:GetIsInAuctionFailover() then
          durabilitylvl = 1
        elseif propInfo then
          durabilitylvl = Server.AuctionServer:GetArmorDurabilitylvlByDurability(item.id, propInfo.health_max)
        end
        if (self._slotType == ESlotType.BreastPlate or self._slotType == ESlotType.Helmet) and durabilitylvl == 0 then
          self._wtNeedBuy:Collapsed()
          self:_SetSoldOut(true)
        elseif goods and goods:GetIsSufficient(durabilitylvl) then
          self._wtNeedBuy:SelfHitTestInvisible()
          self:_SetSoldOut(false)
        else
          self._wtNeedBuy:Collapsed()
          self:_SetSoldOut(true)
        end
      end
    else
      self._wtNeedBuy:Collapsed()
      self:_SetSoldOut(false)
    end
    if ArmedForceExpiredLogic.CheckIsTimeLimited(item) then
      local hasExpired = ArmedForceExpiredLogic.CheckExpired(item)
      if hasExpired then
        self._wtTimeImg:SetColorAndOpacity(Facade.ColorManager:GetLinerColorByRowName("C004"))
        Module.ArmedForce.Config.evtOnEquipItemExpiredChanged:Invoke(self._slotType, true)
      else
        self._wtTimeImg:SetColorAndOpacity(Facade.ColorManager:GetLinerColorByRowName("C001"))
        Module.ArmedForce.Config.evtOnEquipItemExpiredChanged:Invoke(self._slotType, false)
      end
      self._wtTimeImg:SelfHitTestInvisible()
    else
      self._wtTimeImg:Collapsed()
      Module.ArmedForce.Config.evtOnEquipItemExpiredChanged:Invoke(self._slotType, false)
    end
    local itemMainType = item.itemMainType
    local isFirearm = itemMainType == EItemType.Weapon or itemMainType == EItemType.Receiver or itemMainType == EItemType.WeaponSkin
    if not isFirearm then
      self._wtDownload:Collapsed()
    else
      local moduleName = Module.LitePackage:GetDownloadCategary(item.id)
      local bDownloaded = false
      if moduleName and moduleName ~= "None" then
        bDownloaded = Module.LitePackage:IsDownloadedByModuleName(moduleName)
      else
        bDownloaded = true
      end
      if bDownloaded then
        self._wtDownload:Collapsed()
      else
        self._wtDownload:SelfHitTestInvisible()
      end
    end
  else
    self._wtEmptyIconRoot:SelfHitTestInvisible()
    if self.bUseHDStyle then
      self._wtEmptyTxt:SelfHitTestInvisible()
    end
    self:_InitItem(nil)
    if self.Bp_SetType then
      self:Bp_SetType(0)
    end
    self._wtBottomRightIconText:BindItem(nil)
    self._wtBottomRightIconText:Collapsed()
    self._wtNeedBuy:Collapsed()
    self._wtItemQuality:Collapsed()
    self:_SetSoldOut(false)
    self._wtTimeImg:Collapsed()
    self._wtDownload:Collapsed()
    Module.ArmedForce.Config.evtOnEquipItemExpiredChanged:Invoke(self._slotType, false)
  end
  self:_CheckItemName(item)
  self:_CheckItemQuality(item)
end

function AssemblyEquipSlotView:_SetSoldOut(bSoldOut)
  if bSoldOut then
    local wtSoldOut
    if self._wtSoldOutInsId then
      local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.IVSoldOutAbnormalComponent, self._wtSoldOutInsId)
      wtSoldOut = getfromweak(weakUIIns)
    else
      local weakUIIns, instanceId = Facade.UIManager:AddSubUI(self, UIName2ID.IVSoldOutAbnormalComponent, self._wtCanvasPanel)
      self._wtSoldOutInsId = instanceId
      wtSoldOut = getfromweak(weakUIIns)
    end
    if wtSoldOut then
      UIUtil.SetWidgetToParent_Full(wtSoldOut, self._wtCanvasPanel)
      wtSoldOut.Slot:SetZOrder(1)
      wtSoldOut:SelfHitTestInvisible()
      wtSoldOut:PlayAnimation(wtSoldOut.Anim_Reminder_Icon_loop, 0, 0, EUMGSequencePlayMode.Forward, 1, true)
      if IsHD() then
        wtSoldOut:BP_SetType(1)
      else
        wtSoldOut:BP_SetType(0)
      end
    end
  elseif self._wtSoldOutInsId then
    local weakUIIns, instanceId = Facade.UIManager:GetSubUI(self, UIName2ID.IVSoldOutAbnormalComponent, self._wtSoldOutInsId)
    local wtSoldOut = getfromweak(weakUIIns)
    if wtSoldOut then
      wtSoldOut:StopAnimation(wtSoldOut.Anim_Reminder_Icon_loop)
      wtSoldOut:Collapsed()
    end
  end
end

function AssemblyEquipSlotView:_CheckOutFitWeaponSoldOut()
  local presetData = Module.ArmedForce.Field:GetMapPos2FitPresetData(self._slotType)
  if presetData and presetData.weaponData then
    local goodsList = presetData.weaponData.goodsList
    if goodsList then
      for _, goods in pairs(goodsList) do
        if not (not goods or goods:GetIsSufficient(durabilitylvl)) or not goods then
          return true
        end
      end
    end
    local propInfo = presetData.weaponData.propInfo
    local bullets = WeaponAssemblyTool.GetWeaponBullets(propInfo)
    local bInSOLChallengeMode = Module.LobbySOLChallenge:CheckInSOLChallengeMode()
    for _, bulletPropInfo in ipairs(bullets) do
      local quickOperationDataInfo = Module.ArmedForce.Field:GetQuickOperationDataInfo(bulletPropInfo.id)
      if quickOperationDataInfo then
        local itemdata = quickOperationDataInfo:GetItemDataByGid(propInfo.gid)
        if itemdata and itemdata.buyNum > 0 then
          local goods = Module.ArmedForce.Field:GetMapArmedForceGoods(bulletPropInfo.id)
          if not goods then
            return true
          end
          if bInSOLChallengeMode then
            local shopItem = goods:GetShopItem()
            if shopItem and itemdata.buyNum > shopItem:GetCurrentStock() then
              return true
            end
          elseif not goods:GetIsSufficient() then
            return true
          end
        end
      end
    end
  end
end

function AssemblyEquipSlotView:_CheckBottomRightIconText(item)
  if not item then
    return
  end
  local itemFeature = item:GetFeature()
  local featureType = item:GetFeatureType()
  if featureType == EFeatureType.Weapon then
    self:_RefreshWeaponAmmo(item)
  elseif featureType == EFeatureType.Equipment then
    local equipmentFeature = itemFeature
    if equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate() then
      self:_RefreshDurability(item)
    elseif equipmentFeature:IsBag() or equipmentFeature:IsChestHanging() then
      self:_RefreshCapacity(item)
    else
      self._wtBottomRightIconText:SetStyle(Module.CommonWidget.Config.EIVIconTextStyle.None)
      self._wtBottomRightIconText:RefreshComponent()
    end
  end
end

function AssemblyEquipSlotView:_CheckItemQuality(item)
  if IsHD() then
    self._wtBgImg:Collapsed()
    self._wtItemQuality:Collapsed()
  elseif not IsHD() and self._slotGroup == ESlotGroup.OutFit then
    self._wtItemQuality:BindItem(item)
    self._wtItemQuality:RefreshComponent()
    if self._wtItemQuality:IsVisible() then
      self._wtBgImg:Collapsed()
    else
      self._wtBgImg:SelfHitTestInvisible()
    end
  else
    self._wtBgImg:SelfHitTestInvisible()
    self._wtItemQuality:Collapsed()
  end
end

function AssemblyEquipSlotView:_CheckItemName(item)
  if IsHD() then
    self._wtSlotName:SelfHitTestInvisible()
    self._wtItemName:SelfHitTestInvisible()
    if item then
      self._wtItemName:SetText(item.name)
    else
      self._wtItemName:SetText(Module.ArmedForce.Config.Loc.NotAssembled)
    end
  elseif self._slotGroup == ESlotGroup.OutFit then
    self._wtSlotName:Collapsed()
    if item then
      self._wtItemName:SelfHitTestInvisible()
      self._wtItemName:SetText(item.name)
    else
      self._wtItemName:Collapsed()
    end
  else
    self._wtItemName:Collapsed()
    self._wtSlotName:SelfHitTestInvisible()
  end
end

function AssemblyEquipSlotView:_RefreshWeaponAmmo(item)
  local weawponFeature = item:GetFeature(EFeatureType.Weapon)
  if weawponFeature and not weawponFeature:IsMeleeWeapon() then
    local propInfo = item:GetRawPropInfo()
    local curNum, maxNum = WeaponAssemblyTool.GetWeaponBulletNumAndCapacity(propInfo)
    local allMatchWeaponAmmoNum = self:_GetAllMatchWeaponAmmoNum(item)
    local txt
    if WeaponHelperTool.IsDualClipMag(propInfo) then
      curNum = curNum or 0
      maxNum = maxNum or 0
      local singleCapacity = math.floor(maxNum / 2)
      local countNum1 = curNum >= singleCapacity and singleCapacity or curNum
      local countNum2 = math.max(curNum - singleCapacity, 0)
      local param = {
        countNum1 = countNum1,
        countNum2 = countNum2,
        maxNum = allMatchWeaponAmmoNum
      }
      txt = StringUtil.Key2StrFormat(Module.ArmedForce.Config.Loc.NumFormatDualMag, param)
    else
      local param = {countNum = curNum, maxNum = allMatchWeaponAmmoNum}
      txt = StringUtil.Key2StrFormat(Module.ArmedForce.Config.Loc.NumFormat, param)
    end
    local iconPath = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_ItemProp_Icon_0016.CommonHall_ItemProp_Icon_0016'"
    self._wtBottomRightIconText:ShowIconAndText(iconPath, txt)
    self._wtBottomRightIconText._wtMainIcon:SelfHitTestInvisible()
    self._wtBottomRightIconText._wtMainIcon:AsyncSetImagePath(iconPath, false)
    self._wtBottomRightIconText:RefreshComponent()
    self._wtBottomRightIconText._wtMainIcon:SetColorAndOpacity(Facade.ColorManager:GetLinerColorByRowName(DefaultColor))
    TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtBottomRightIconText._wtMainText, DefaultColor)
  else
    self._wtBottomRightIconText:Collapsed()
  end
end

local ContainerTypeList = {
  ESlotType.ChestHangingContainer,
  ESlotType.Pocket,
  ESlotType.BagContainer,
  ESlotType.SafeBoxContainer
}

function AssemblyEquipSlotView:_GetAllMatchWeaponAmmoNum(weaponitem)
  local allMatchWeaponAmmoNum = 0
  if weaponitem then
    local curNum, maxNum = WeaponAssemblyTool.GetWeaponBulletNumAndCapacity(weaponitem:GetRawPropInfo())
    allMatchWeaponAmmoNum = allMatchWeaponAmmoNum + curNum
    for _, containerSlotType in ipairs(ContainerTypeList) do
      local slot = Server.InventoryServer:GetSlot(containerSlotType, self._slotGroup)
      local items = slot:GetItems()
      if items then
        for _, item in pairs(items) do
          if ammoMgr:IsMatchWeapon(weaponitem.id, item.id) then
            allMatchWeaponAmmoNum = allMatchWeaponAmmoNum + item.num
          end
        end
      end
    end
  end
  return allMatchWeaponAmmoNum
end

function AssemblyEquipSlotView:_RefreshDurability(item)
  local itemFeature = item:GetFeature(EFeatureType.Equipment)
  if itemFeature:IsHelmet() or itemFeature:IsBreastPlate() then
    local curDurability = itemFeature.curDurability or 0
    local maxDurability = itemFeature.maxDurability or 0
    local param = {countNum = curDurability, maxNum = maxDurability}
    local txt = StringUtil.Key2StrFormat(Module.ArmedForce.Config.Loc.NumFormat, param)
    local iconPath = "PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_ItemProp_Icon_0017.CommonHall_ItemProp_Icon_0017'"
    self._wtBottomRightIconText:ShowIconAndText(iconPath, txt)
    self._wtBottomRightIconText:RefreshComponent()
    if curDurability <= 0 then
      self._wtBottomRightIconText._wtMainIcon:SetColorAndOpacity(Facade.ColorManager:GetLinerColorByRowName(AbnormalColor))
      TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtBottomRightIconText._wtMainText, AbnormalColor)
    else
      self._wtBottomRightIconText._wtMainIcon:SetColorAndOpacity(Facade.ColorManager:GetLinerColorByRowName(DefaultColor))
      TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtBottomRightIconText._wtMainText, DefaultColor)
    end
  else
    self._wtBottomRightIconText:Collapsed()
  end
end

function AssemblyEquipSlotView:_RefreshCapacity(item)
  local equipmentFeature = item:GetFeature(EFeatureType.Equipment)
  if equipmentFeature:IsBag() or equipmentFeature:IsChestHanging() then
    local inSlot = item.InSlot
    local containerType = inSlot:GetContainerSlotType()
    local slotGroup = inSlot:GetSlotGroup()
    local playerContainerSlot = Server.InventoryServer:GetSlot(containerType, slotGroup)
    local totalCapacity = playerContainerSlot:GetTotalCapacity()
    local usedCapacity = playerContainerSlot:GetUsedCapacity()
    local param = {countNum = usedCapacity, maxNum = totalCapacity}
    local txt = StringUtil.Key2StrFormat(Module.ArmedForce.Config.Loc.NumFormat, param)
    local iconPath = "PaperSprite'/Game/UI/UIAtlas/Common/BakedSprite/Common_EquipClass_Icon_0001.Common_EquipClass_Icon_0001'"
    self._wtBottomRightIconText:ShowIconAndText(iconPath, txt)
    self._wtBottomRightIconText:RefreshComponent()
    if usedCapacity == totalCapacity then
      self._wtBottomRightIconText._wtMainIcon:SetColorAndOpacity(Facade.ColorManager:GetLinerColorByRowName(AbnormalColor))
      TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtBottomRightIconText._wtMainText, AbnormalColor)
    else
      self._wtBottomRightIconText._wtMainIcon:SetColorAndOpacity(Facade.ColorManager:GetLinerColorByRowName(DefaultColor))
      TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtBottomRightIconText._wtMainText, DefaultColor)
    end
  else
    self._wtBottomRightIconText:Collapsed()
  end
end

function AssemblyEquipSlotView:_InitItem(item)
  if item then
    self._wtMainIcon:SelfHitTestInvisible()
    self._wtMainIcon:BindItem(item)
    self._wtMainIcon:SetUseOriginalSkin()
    self._wtMainIcon:RefreshComponent()
  else
    self._wtMainIcon:BindItem(nil)
    self._wtMainIcon:Collapsed()
  end
end

function AssemblyEquipSlotView:_OnHovered()
  if self:IsInHideBeginState() or self:IsInHideState() or self:IsInShowBeginState() then
    return
  end
  if Module.ArmedForce.Field.bNotShowHoverTips then
    return
  end
  if WidgetUtil.IsGamepad() then
    self:SetFocusLogic(true)
  else
    self:ShowCommonHoverTipsHD(true)
  end
end

function AssemblyEquipSlotView:_OnUnhovered()
  if self:IsInHideBeginState() or self:IsInHideState() or self:IsInShowBeginState() then
    return
  end
  if WidgetUtil.IsGamepad() then
    self:SetFocusLogic(false)
  else
    self:ShowCommonHoverTipsHD(false)
  end
end

function AssemblyEquipSlotView:GetTipsAnchor()
  return self._wtDFTipsAnchor
end

function AssemblyEquipSlotView:SetFocusLogic(bFocus)
  if bFocus then
    local inputSummaryList = {}
    local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
    local curOutfitID = Module.ArmedForce.Field:GetCurOperationOutfitID()
    if slotGroupId == ESlotGroup.Player or slotGroupId == ESlotGroup.MainRental or slotGroupId == ESlotGroup.SOLChallenge or slotGroupId == ESlotGroup.OutFit and curOutfitID and curOutfitID <= 1 and self._slotType ~= ESlotType.MeleeWeapon then
      table.insert(inputSummaryList, {
        actionName = "Assembly_DoEquipItem",
        func = self.OnClicked,
        caller = self,
        bUIOnly = false,
        bHideIcon = false
      })
    end
    if self.item and (slotGroupId == ESlotGroup.Player or slotGroupId == ESlotGroup.SOLChallenge or slotGroupId == ESlotGroup.OutFit and curOutfitID and curOutfitID <= 1) then
      local equipmentFeature = self.item:GetFeature(EFeatureType.Equipment)
      local weaponFeature = self.item:GetFeature(EFeatureType.Weapon)
      if equipmentFeature and (slotGroupId == ESlotGroup.Player or slotGroupId == ESlotGroup.SOLChallenge) and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) and 1 > equipmentFeature:GetDurabilityPercent() and equipmentFeature:GetDurabilityMaxValue() > equipmentFeature.MIN_CAN_REPAIR_DURABILITY then
        table.insert(inputSummaryList, {
          actionName = "Assembly_Repair",
          func = CreateCallBack(function()
            LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SOLAssemblyRepair)
            local selfSlot = self:_GetSelfSlot()
            local item = selfSlot:GetEquipItem()
            if item then
              local buttonTypeData = Module.ItemDetail.Config.ButtonType.Repair
              buttonTypeData.fOnClick(item)
            end
          end, self),
          caller = self,
          bUIOnly = false,
          bHideIcon = false
        })
      elseif weaponFeature and not weaponFeature:IsMeleeWeapon() and (slotGroupId == ESlotGroup.Player or slotGroupId == ESlotGroup.SOLChallenge) then
        table.insert(inputSummaryList, {
          actionName = "Assembly_AssembleGun",
          func = CreateCallBack(function()
            LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SOLAssemblyModifiedGun)
            local selfSlot = self:_GetSelfSlot()
            local item = selfSlot:GetEquipItem()
            if item then
              local GunsmithUIParam = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam")
              local uiParam = GunsmithUIParam.SetFromItemBase(item, slotGroupId)
              uiParam:SetSlotType(self._slotType)
              Module.Gunsmith:OpenGunsmithMainUI(uiParam)
            end
          end, self),
          caller = self,
          bUIOnly = false,
          bHideIcon = false
        })
      end
      if (equipmentFeature or weaponFeature) and self._slotType ~= ESlotType.MeleeWeapon then
        table.insert(inputSummaryList, {
          actionName = "Assembly_DoUnEquipItem",
          func = CreateCallBack(function()
            local selfSlot = self:_GetSelfSlot()
            local item = selfSlot:GetEquipItem()
            if item then
              local fOnClick
              if slotGroupId == ESlotGroup.Player or slotGroupId == ESlotGroup.SOLChallenge then
                local buttonTypeData = Module.ItemDetail.Config.ButtonType.UnEquip
                if IsConsole() then
                  buttonTypeData = Module.ItemDetail.Config.ButtonTypeConsole.UnEquip
                end
                fOnClick = buttonTypeData.fOnClick
              elseif slotGroupId == ESlotGroup.OutFit then
                function fOnClick(item)
                  local equipPosition = Module.ArmedForce.Field:GetCurOperationOutfitEquipPositionBySlotType(item.InSlot.SlotType)
                  
                  if equipPosition then
                    equipPosition.load_props = {}
                    OutfitDataLogic.UpdateOutfitEquipPosition(equipPosition, true)
                    self:SetFocusLogic(bFocus)
                  end
                end
              end
              if fOnClick then
                fOnClick(item)
              end
            end
          end, self),
          caller = self,
          bUIOnly = false,
          bHideIcon = false
        })
      end
    end
    WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoA_Direction, self)
    Module.ArmedForce.Config.evtInputSummaryListChanged:Invoke(inputSummaryList)
  else
    WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
    Module.ArmedForce.Config.evtInputSummaryListChanged:Invoke()
  end
end

function AssemblyEquipSlotView:ShowCommonHoverTipsHD(bHovered)
  local bIsReady2Go, readyState = Server.MatchServer:GetIsReadytoGo()
  if bIsReady2Go or bHovered and (self:IsInHideBeginState() or self:IsInHideState() or self:IsInShowBeginState()) then
    return
  end
  if Server.ArmedForceServer:CheckIsRentalStatus() then
    return
  end
  if IsHD() then
    local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
    local curOutfitID = Module.ArmedForce.Field:GetCurOperationOutfitID()
    if bHovered and (slotGroupId == ESlotGroup.Player or slotGroupId == ESlotGroup.SOLChallenge or slotGroupId == ESlotGroup.OutFit and curOutfitID and curOutfitID <= 1) and not self._bClosedTips then
      local contents = {}
      if self.item then
        local equipmentFeature = self.item:GetFeature(EFeatureType.Equipment)
        local weaponFeature = self.item:GetFeature(EFeatureType.Weapon)
        if bHovered then
          if (equipmentFeature or weaponFeature) and self._slotType ~= ESlotType.MeleeWeapon then
            table.insert(contents, {
              id = UIName2ID.Assembled_CommonHDKeyTips_V1,
              data = {
                actionName = "Assembly_DoUnEquipItem",
                func = function()
                  local selfSlot = self:_GetSelfSlot()
                  local item = selfSlot:GetEquipItem()
                  if item then
                    local fOnClick
                    if slotGroupId == ESlotGroup.Player or slotGroupId == ESlotGroup.SOLChallenge then
                      local buttonTypeData = Module.ItemDetail.Config.ButtonType.UnEquip
                      if IsConsole() then
                        buttonTypeData = Module.ItemDetail.Config.ButtonTypeConsole.UnEquip
                      end
                      fOnClick = buttonTypeData.fOnClick
                    elseif slotGroupId == ESlotGroup.OutFit then
                      function fOnClick(item)
                        local equipPosition = Module.ArmedForce.Field:GetCurOperationOutfitEquipPositionBySlotType(item.InSlot.SlotType)
                        
                        if equipPosition then
                          equipPosition.load_props = {}
                          OutfitDataLogic.UpdateOutfitEquipPosition(equipPosition, true)
                        end
                        self:ShowCommonHoverTipsHD(false)
                      end
                    end
                    if fOnClick then
                      fOnClick(item)
                      self._bClosedTips = true
                      Timer.DelayCall(0.2, function()
                        self._bClosedTips = false
                      end, self)
                    end
                  end
                end,
                caller = self
              }
            })
          end
          if equipmentFeature and (slotGroupId == ESlotGroup.Player or slotGroupId == ESlotGroup.SOLChallenge) and (equipmentFeature:IsHelmet() or equipmentFeature:IsBreastPlate()) and 1 > equipmentFeature:GetDurabilityPercent() and equipmentFeature:GetDurabilityMaxValue() > equipmentFeature.MIN_CAN_REPAIR_DURABILITY then
            table.insert(contents, {
              id = UIName2ID.Assembled_CommonHDKeyTips_V1,
              data = {
                actionName = "Assembly_Repair",
                func = function()
                  LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SOLAssemblyRepair)
                  local selfSlot = self:_GetSelfSlot()
                  local item = selfSlot:GetEquipItem()
                  if item then
                    Module.ArmedForce:RemoveAssembledTips(self)
                    local buttonTypeData = Module.ItemDetail.Config.ButtonType.Repair
                    buttonTypeData.fOnClick(item)
                    self._bClosedTips = true
                    Timer.DelayCall(0.2, function()
                      self._bClosedTips = false
                    end, self)
                  end
                end,
                caller = self
              }
            })
          elseif weaponFeature and not weaponFeature:IsMeleeWeapon() and (slotGroupId == ESlotGroup.Player or slotGroupId == ESlotGroup.SOLChallenge) then
            table.insert(contents, {
              id = UIName2ID.Assembled_CommonHDKeyTips_V1,
              data = {
                actionName = "Assembly_AssembleGun",
                func = function()
                  LogAnalysisTool.SignButtonClicked(ButtonName2ID.Enum.SOLAssemblyModifiedGun)
                  local selfSlot = self:_GetSelfSlot()
                  local item = selfSlot:GetEquipItem()
                  if item then
                    Module.ArmedForce:RemoveAssembledTips(self)
                    local GunsmithUIParam = require("DFM.Business.DataStruct.GunsmithStruct.GunsmithUIParam")
                    local uiParam = GunsmithUIParam.SetFromItemBase(item, slotGroupId)
                    uiParam:SetSlotType(self._slotType)
                    Module.Gunsmith:OpenGunsmithMainUI(uiParam)
                    self._bClosedTips = true
                    Timer.DelayCall(0.2, function()
                      self._bClosedTips = false
                    end, self)
                  end
                end,
                caller = self
              }
            })
          elseif self.item:IsBullet() and self._abnormalStr then
            table.insert(contents, {
              id = UIName2ID.Assembled_CommonMessageTips_V2,
              data = {
                textContent = self._abnormalStr,
                styleRowId = "C004"
              }
            })
          end
        end
      elseif self._abnormalStr then
        table.insert(contents, {
          id = UIName2ID.Assembled_CommonMessageTips_V2,
          data = {
            textContent = self._abnormalStr,
            styleRowId = "C004"
          }
        })
      end
      if next(contents) then
        Module.ArmedForce:ShowAssembledTips(contents, self)
      end
    else
      Module.ArmedForce:RemoveAssembledTips(self)
    end
  end
end

function AssemblyEquipSlotView:HideDragHint()
  self._wtHighlight:Collapsed()
end

function AssemblyEquipSlotView:RefreshDragHint(dragDropInfo, bIsDragEnter)
  local slot = self:_GetSelfSlot()
  self._wtHighlight:RefreshDragHintStatus(dragDropInfo, slot, bIsDragEnter)
  if bIsDragEnter and self.item and not Facade.GameFlowManager:CheckIsInFrontEnd() then
    self:_ShowRepairHint(dragDropInfo, slot)
  end
end

function AssemblyEquipSlotView:_GetSelfSlot()
  if self._slotType ~= ESlotType.MeleeWeapon then
    return Server.InventoryServer:GetSlot(self._slotType, self._slotGroup)
  else
    local groupId = Module.LobbySOLChallenge:CheckInSOLChallengeMode() and ESlotGroup.SOLChallenge or ESlotGroup.Player
    return Server.InventoryServer:GetSlot(self._slotType, groupId)
  end
end

function AssemblyEquipSlotView:CDDL_GetSlot()
  return self:_GetSelfSlot()
end

function AssemblyEquipSlotView:GetSlotType()
  return self._slotType
end

function AssemblyEquipSlotView:_OnItemMove(moveItemInfo)
  if not moveItemInfo or not moveItemInfo.item then
    return
  end
  local oldLoc = moveItemInfo.OldLoc
  local newLoc = moveItemInfo.NewLoc
  local itemSlot = moveItemInfo.item.InSlot
  local selfSlot = self:_GetSelfSlot()
  local bSelfUpdate = selfSlot == itemSlot
  local bPutIn = newLoc and (selfSlot == newLoc.ItemSlot or selfSlot == Server.InventoryServer:GetRefContainerItemSlot(newLoc.ItemSlot))
  local bPutOut = oldLoc and (selfSlot == oldLoc.ItemSlot or selfSlot == Server.InventoryServer:GetRefContainerItemSlot(oldLoc.ItemSlot))
  local bWeapon2Bullet = oldLoc and oldLoc.ItemSlot:IsWeaponSlot() and selfSlot:IsBulletSlot()
  if bSelfUpdate or bPutIn or bPutOut or bWeapon2Bullet then
    ArmedForceConfig.evtUIRootVisible:Invoke(ESlateVisibility.SelfHitTestInvisible)
    self:RefreshView()
    if self:IsInShowState() then
      local mousePos = UWidgetLayoutLibrary.GetMousePositionOnPlatform()
      local bInside = UIUtil.CheckAbsolutePointInsideWidget(self, mousePos)
      if bInside then
        self:ShowCommonHoverTipsHD(true)
      else
        self:ShowCommonHoverTipsHD(false)
      end
    end
  end
end

function AssemblyEquipSlotView:_OnPresetFitSampleItem(slotType)
  if ItemHelperTool.IsSOLArmedForceSlotType(self:GetSlotType()) then
    return
  end
  if self:GetSlotType() == slotType then
    self:RefreshView()
  end
end

function AssemblyEquipSlotView:_OnCurSlotGroupIdChanged(newSlotGroupId)
  self:_CheckRentalStatus()
  self:RefreshView()
end

function AssemblyEquipSlotView:_OnApplySkin(res)
  if res.result == 0 then
    for _, dataChange in ipairs(res.changes.prop_changes) do
      if dataChange.prop.position == self:GetSlotType() then
        Timer.DelayCall(0.02, function()
          self:RefreshView()
        end, self)
      end
    end
  end
end

function AssemblyEquipSlotView:OnSubViewChanged()
  self._bIntercept = true
  Timer.DelayCall(1, function()
    self._bIntercept = false
  end, self)
end

function AssemblyEquipSlotView:OnEquipAbnormalChanged()
  self._abnormalStr = nil
  if DFHD_LUA == 1 then
    local checkEquipAbnormalList = Module.ArmedForce.Field:GetCheckEquipAbnormalList()
    if next(checkEquipAbnormalList) then
      local findAbnormaData = table.find(checkEquipAbnormalList, function(v, k)
        return v.abnormalType == self.Bp_AbnormalType
      end)
      if findAbnormaData then
        if ItemHelperTool.IsBulletSlotType(self:GetSlotType()) and findAbnormaData.param and findAbnormaData.param.abnormalTypeList then
          local abnormaSlotType = table.find(findAbnormaData.param.abnormalTypeList, function(v, k)
            return v == self:GetSlotType()
          end)
          if abnormaSlotType then
            self._abnormalStr = Module.ArmedForce.Config.Loc.AbnormalHoveredBulletTips
            self._wtAbnormalTips:SelfHitTestInvisible()
          else
            self._wtAbnormalTips:Collapsed()
          end
        elseif (self:GetSlotType() == ESlotType.Helmet or self:GetSlotType() == ESlotType.BreastPlate) and findAbnormaData.param and findAbnormaData.param.abnormalTypeList then
          local abnormaSlotType = table.find(findAbnormaData.param.abnormalTypeList, function(v, k)
            return v == self:GetSlotType()
          end)
          if abnormaSlotType then
            self._wtAbnormalTips:SelfHitTestInvisible()
          else
            self._wtAbnormalTips:Collapsed()
          end
        else
          self._wtAbnormalTips:SelfHitTestInvisible()
        end
      else
        self._wtAbnormalTips:Collapsed()
      end
    else
      self._wtAbnormalTips:Collapsed()
    end
  else
    self._wtAbnormalTips:Collapsed()
  end
end

function AssemblyEquipSlotView:_OnInventoryFetchFinished()
  self:RefreshView()
end

function AssemblyEquipSlotView:_OnDownloadFinished()
  self:RefreshView()
end

function AssemblyEquipSlotView:OnPresetFitSampleItemFinished()
  self:RefreshView()
end

function AssemblyEquipSlotView:OnOutFitBulletNumChanged()
  if ItemHelperTool.IsSOLWeaponSlotType(self._slotType) and self.item then
    self:_RefreshWeaponAmmo(self.item)
  end
end

function AssemblyEquipSlotView:OnOutFitCapacityChanged(slotType)
  if self.item and slotType and slotType == self:_GetSelfSlot():GetContainerSlotType() then
    logerror("【AssemblyEquipSlotView】管理warehouse对象池 OnOutFitCapacityChanged", slotType)
    self:_RefreshCapacity(self.item)
  end
end

function AssemblyEquipSlotView:_CheckRentalStatus()
  local groupId = Server.ArmedForceServer:GetCurSlotGroupId()
  self:InitGroup(groupId)
  local bRentalStatus = Server.ArmedForceServer:CheckIsRentalStatus()
  self:Bp_SetLock(bRentalStatus)
end

function AssemblyEquipSlotView:RefreshSpecialSlotView()
end

function AssemblyEquipSlotView:SetAbnormal(bAbnormal)
end

function AssemblyEquipSlotView:_CheckInteractive()
  local bHandleDrag = false
  local groupId = Server.ArmedForceServer:GetCurSlotGroupId()
  if self.item and self.item.InSlot and ItemHelperTool.IsSOLWeaponSlotType(self._slotType) and not Server.ArmedForceServer:CheckIsRentalStatus() and (groupId == ESlotGroup.Player or groupId == ESlotGroup.SOLChallenge) then
    bHandleDrag = true
  end
  self:SetCppValue("bHandleDrag", bHandleDrag)
end

function AssemblyEquipSlotView:OnClicked()
  if not self._bIntercept then
    local slotGroupId = Server.ArmedForceServer:GetCurSlotGroupId()
    if slotGroupId == ESlotGroup.OutFit then
      local curOutfirtID = Module.ArmedForce.Field:GetCurOperationOutfitID()
      if curOutfirtID and curOutfirtID <= 1 and self._slotType ~= ESlotType.MeleeWeapon then
        Module.ArmedForce.Field:SetWaitToFocusItem(self)
        ArmedForceConfig.evtSlotViewClicked:Invoke(self:GetSlotType(), slotGroupId)
      end
    else
      ArmedForceConfig.evtSlotViewClicked:Invoke(self:GetSlotType(), slotGroupId)
    end
  end
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UIItemSelect)
end

function AssemblyEquipSlotView:OnDragDetected(inGeometry, inDragDropEvent, operation)
  loginfo("ArmedForceNormalSlotView:OnDragDetected")
  if self.item then
    self._triggerDragScale = FVector2D(1.2, 1.2)
    local previewItem, _ = Module.CommonWidget:GetOrCreateDragItemView()
    local geometry = self:GetCachedGeometry()
    local viewSize = geometry:GetLocalSize()
    viewSize.X = viewSize.X * self._triggerDragScale.X
    viewSize.Y = viewSize.Y * self._triggerDragScale.Y
    previewItem:SetItem(self.item, viewSize.X, viewSize.Y)
    operation.WidgetReference = self
    operation.DefaultDragVisual = previewItem
    ArmedForceConfig.evtUIRootVisible:Invoke(ESlateVisibility.Visible)
  end
end

function AssemblyEquipSlotView:OnDrop(inGeometry, inDragDropEvent, operation)
  local slot = self:_GetSelfSlot()
  local dragDropInfo = Module.CommonWidget:GetCurDragDropInfo()
  if dragDropInfo then
    local item = dragDropInfo.item
    local fastEquipCheckResult = Module.Inventory:CommonOnDropForFastEquip(operation, slot, 0, 0, 1)
    if fastEquipCheckResult ~= InventoryConfig.EFastEquipCheckResult.NoFastEquip then
      return
    end
    if slot and item then
      if slot:IsEquipContainerSlot() and slot:GetEquipItem() then
        if slot:CheckItemFitSlot(item) then
          ItemOperaTool.DoEquipItem(item, slot, true)
        else
          local refContainerSlotType = slot:GetContainerSlotType()
          local refContainerSlot = Server.InventoryServer:GetSlot(refContainerSlotType)
          ItemOperaTool.DoCarryItem(item, refContainerSlot, true)
        end
      elseif slot:IsEquipableSlot() then
        ItemOperaTool.DoEquipItem(item, slot, true)
      end
    end
  end
  ArmedForceConfig.evtUIRootVisible:Invoke(ESlateVisibility.SelfHitTestInvisible)
end

function AssemblyEquipSlotView:ConditionalUpdateWhenItemDrag(item, bDragStart)
  local slot = self:_GetSelfSlot()
  if slot and item then
    local equipItem = slot:GetEquipItem()
    if item == equipItem then
      if bDragStart then
        self:_OnRefreshSlot(nil, true)
      else
        self:RefreshView()
      end
    end
  end
end

return AssemblyEquipSlotView
