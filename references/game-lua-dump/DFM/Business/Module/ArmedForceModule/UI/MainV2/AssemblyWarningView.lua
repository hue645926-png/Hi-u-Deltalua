-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.MainV2.AssemblyWarningView
-- Debug source: @AssemblyWarningView.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/MainV2/AssemblyWarningView.lua
-- Native chunk: module_bytecode/000236_AssemblyWarningView.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local AssemblyWarningView = ui("AssemblyWarningView")
local CommonPopWindows = require("DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows")
local ItemBaseTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemBaseTool")
local EGPUINavWidgetFocusedAction = import("EGPUINavWidgetFocusedAction")
local WidgetUtil = require("DFM.YxFramework.Util.WidgetUtil")

local function log(...)
  loginfo("[AssemblyWarningView]", ...)
end

function AssemblyWarningView:Ctor()
  self.equipAbnormalList = {}
  self._bShowButton = false
  self._wtCommonPopWinV2 = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._OnCloseBtnClicked, self)
  self._wtCommonPopWinV2:BindCloseCallBack(fCallbackIns)
  if IsHD() then
    self._wtCommonPopWinV2:OverrideGamepadSetting("Assembly_LongPress_A_Gamepad", nil, WidgetUtil.EUINavDynamicType.NoA_Direction)
  end
  local dfCommonButtons = self._wtCommonPopWinV2:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
    {
      btnText = Module.ArmedForce.Config.Loc.ConfirmAssemblyBtnText,
      fClickCallback = self._OnConfirmBtnClicked,
      caller = self
    }
  })
  self._wtConfirmBtn = dfCommonButtons[CommonPopWindows.EHandleBtnType.Confirm]
  self:InitScrollGridBox()
end

function AssemblyWarningView:OnOpen()
  if self._bShowButton then
    self._wtConfirmBtn:SelfHitTestInvisible()
  else
    self._wtConfirmBtn:Collapsed()
  end
  self._wtScrollGridBox:RefreshVisibleItems()
end

function AssemblyWarningView:OnClose()
end

function AssemblyWarningView:OnShowBegin()
  if IsHD() then
    self._wtConfirmBtn:SetMainTitle(Module.ArmedForce.Config.Loc.StillWantToContinueBtnText)
    self:_EnableNavigation(true)
  else
    self._wtConfirmBtn:SetMainTitle(Module.ArmedForce.Config.Loc.ConfirmAssemblyBtnText)
  end
end

function AssemblyWarningView:OnHideBegin()
  if IsHD() then
    self:_EnableNavigation(false)
  end
end

function AssemblyWarningView:OnShow()
end

function AssemblyWarningView:OnHide()
end

function AssemblyWarningView:OnInitExtraData(bShowButton, fOnConfirm)
  self._bShowButton = bShowButton or false
  self._fOnConfirm = fOnConfirm
  self.errorTips = Module.ArmedForce.Field:GetCheckEquipAbnormalList()
  local n = #self.errorTips
  for i = 1, n - 1 do
    for j = 1, n - i do
      local priorityA = self:GetAbnormalPriority(self.errorTips[j])
      local priorityB = self:GetAbnormalPriority(self.errorTips[j + 1])
      if priorityA < priorityB then
        self.errorTips[j], self.errorTips[j + 1] = self.errorTips[j + 1], self.errorTips[j]
      end
    end
  end
end

function AssemblyWarningView:GetAbnormalPriority(abnormalData)
  local priority = 0
  if abnormalData == nil then
    return priority
  end
  if abnormalData.abnormalType == Module.ArmedForce.Config.EAbnormalType.ExpiredStatus then
    local abnormalSubType = abnormalData.param.abnormalSubType
    if abnormalSubType == ESlotType.SafeBox then
      priority = 2
    elseif abnormalSubType == ESlotType.KeyChain then
      priority = 1
    end
  end
  return priority
end

function AssemblyWarningView:OnNavBack()
  return false
end

function AssemblyWarningView:InitScrollGridBox()
  self._wtScrollGridBox = UIUtil.WndScrollGridBox(self, "DFScrollGridBox_86", self._OnGetItemCount, self._OnProcessItemWidget)
end

function AssemblyWarningView:_OnGetItemCount()
  local count = #self.errorTips or 0
  return count
end

function AssemblyWarningView:_OnProcessItemWidget(position, itemWidget)
  local abnormalData = self.errorTips[position + 1]
  if abnormalData then
    itemWidget:SetAbnormalData(abnormalData, self._OnJumpBtnClicked, self)
  else
    logerror("Missing type info for position", position)
  end
end

function AssemblyWarningView:_OnCloseBtnClicked()
  Facade.UIManager:CloseUI(self)
end

function AssemblyWarningView:_OnConfirmBtnClicked()
  if self._fOnConfirm then
    LogAnalysisTool.SetPresetTipValueByStr("IsIgnoreTip", 1)
    self._fOnConfirm()
  end
end

function AssemblyWarningView:_OnJumpBtnClicked(abnormalData)
  local groupId = Module.LobbySOLChallenge:CheckInSOLChallengeMode() and ESlotGroup.SOLChallenge or ESlotGroup.Player
  local abnormalType = abnormalData.abnormalType
  local bIsReady2Go, readyState = Server.MatchServer:GetIsReadytoGo()
  if bIsReady2Go then
    if readyState == 1 then
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InMatching)
    else
      Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.InReadying)
    end
    Facade.UIManager:CloseUI(self)
    return
  end
  if Server.ArmedForceServer:CheckIsRentalStatus() and not table.contains(Module.ArmedForce.Config.ERentalCheckAbnormalType, abnormalType) then
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.EquipmentInRentalStatusCannotBeModifiedTips)
    Facade.UIManager:CloseUI(self)
    return
  end
  Facade.UIManager:CloseUI(self)
  if abnormalType == Module.ArmedForce.Config.EAbnormalType.LackBullet then
    if abnormalData.param and abnormalData.param.abnormalTypeList then
      local slotType = abnormalData.param.abnormalTypeList[1]
      if slotType then
        Module.ArmedForce.Config.evtSubViewChanged:Invoke(Module.ArmedForce.Config.ESubViewType.Bullet)
      end
    end
  elseif abnormalType == Module.ArmedForce.Config.EAbnormalType.InsufficientDurability then
    if abnormalData.param and abnormalData.param.abnormalTypeList then
      local slotType = abnormalData.param.abnormalTypeList[1]
      local slot = Server.InventoryServer:GetSlot(slotType)
      local item = slot:GetEquipItem()
      if item then
        Facade.UIManager:AsyncShowUI(UIName2ID.WarehouseRepairWindow, nil, nil, item)
      end
    end
  elseif abnormalType == Module.ArmedForce.Config.EAbnormalType.HasUnnecessaryItems then
    Module.Inventory:ShowMainPanel(true, self:_GetSafeBoxTabIndex())
  elseif abnormalType == Module.ArmedForce.Config.EAbnormalType.LackMedicine then
    Module.ArmedForce.Config.evtSubViewChanged:Invoke(Module.ArmedForce.Config.ESubViewType.Medicine)
  elseif abnormalType == Module.ArmedForce.Config.EAbnormalType.StorageSpaceIsTight then
    Module.Inventory:ShowMainPanel(true, 2)
  elseif abnormalType == Module.ArmedForce.Config.EAbnormalType.EquipmentAllValueNotEnough or abnormalType == Module.ArmedForce.Config.EAbnormalType.EquipmentAllValueExceeds then
  elseif abnormalType == Module.ArmedForce.Config.EAbnormalType.LackNight then
    local abnormalSubType = abnormalData.param.abnormalSubType
    if abnormalSubType == ItemBaseTool.EItemSpeicalType.NightVision then
      Module.ArmedForce.Config.evtSlotViewClicked:Invoke(ESlotType.Helmet, groupId)
    elseif abnormalSubType == ItemBaseTool.EItemSpeicalType.ThermalImagine or abnormalSubType == ItemBaseTool.EItemSpeicalType.Flashlight then
      Module.ArmedForce.Config.evtSlotViewClicked:Invoke(self:_GetJumpWeaponSlotType(), groupId)
    end
  elseif abnormalType == Module.ArmedForce.Config.EAbnormalType.ExpiredStatus then
    local abnormalSubType = abnormalData.param.abnormalSubType
    local slot = Server.InventoryServer:GetSlot(abnormalSubType)
    local equipItem = slot:GetEquipItem()
    if equipItem then
      if abnormalSubType == ESlotType.SafeBox then
        Facade.UIManager:AsyncShowUI(UIName2ID.SafeBoxAndKeyChainMain, nil, nil, abnormalSubType, equipItem)
      elseif abnormalSubType == ESlotType.KeyChain then
        Facade.UIManager:AsyncShowUI(UIName2ID.SafeBoxAndKeyChainPopWindow, nil, nil, abnormalSubType, equipItem)
      end
    end
  elseif abnormalType == Module.ArmedForce.Config.EAbnormalType.RentalVoucherDoNotMeetEntryRequirements then
    if IsHD() then
      Facade.UIManager:AsyncShowUI(UIName2ID.AssemblyHDRentalMainPanel, nil, nil)
    else
      Facade.UIManager:AsyncShowUI(UIName2ID.AssemblyRentalMainPanel, nil, nil)
    end
  elseif abnormalType == Module.ArmedForce.Config.EAbnormalType.ExpiredProp then
    Module.Inventory:ShowMainPanel(true, 2)
  end
end

function AssemblyWarningView:_GetSafeBoxTabIndex()
  local safeBoxTabIndex = 4
  local groupID = Server.ArmedForceServer:GetCurSlotGroupId()
  local bagSlot = Server.InventoryServer:GetSlot(ESlotType.Bag, groupID)
  local bagItem = bagSlot:GetEquipItem()
  if bagItem then
    safeBoxTabIndex = safeBoxTabIndex + 1
  end
  local chestHangingSlot = Server.InventoryServer:GetSlot(ESlotType.ChestHanging, groupID)
  local chestHangingItem = chestHangingSlot:GetEquipItem()
  if chestHangingItem then
    safeBoxTabIndex = safeBoxTabIndex + 1
  end
  return safeBoxTabIndex
end

function AssemblyWarningView:_GetJumpWeaponSlotType()
  local weaponSlotType = {
    ESlotType.MainWeaponLeft,
    ESlotType.MainWeaponRight,
    ESlotType.Pistrol
  }
  for _, slotType in ipairs(weaponSlotType) do
    local slot = Server.InventoryServer:GetSlot(slotType)
    local weapon = slot:GetEquipItem()
    if weapon then
      return slotType
    end
  end
  return ESlotType.MainWeaponLeft
end

function AssemblyWarningView:_EnableNavigation(bEnable)
  if not IsHD() then
    return
  end
  if bEnable then
    if not self._wtNavGroup then
      self._wtNavGroup = WidgetUtil.RegisterNavigationGroup(self._wtScrollGridBox, self, "Hittest")
      if self._wtNavGroup then
        self._wtNavGroup:AddNavWidgetToArray(self._wtScrollGridBox)
        self._wtNavGroup:SetScrollRecipient(self._wtScrollGridBox)
      end
      WidgetUtil.TryFocusDefaultWidgetByGroup(self._wtNavGroup)
    end
  else
    WidgetUtil.RemoveNavigationGroup(self)
    self._wtNavGroup = nil
  end
end

return AssemblyWarningView
