-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.DFHD.AssemblyEquipAmmoCase
-- Debug source: @AssemblyEquipAmmoCase.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/DFHD/AssemblyEquipAmmoCase.lua
-- Native chunk: module_bytecode/000218_AssemblyEquipAmmoCase.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local WeaponAssemblyTool = require("DFM.StandaloneLua.BusinessTool.StructTool.WeaponAssemblyTool")
local WidgetUtil = require("DFM.YxFramework.Util.WidgetUtil")
local AssemblyEquipAmmoCase = ui("AssemblyEquipAmmoCase")

local function log(...)
  loginfo("[AssemblyEquipAmmoCase]", ...)
end

function AssemblyEquipAmmoCase:Ctor()
  self._wtMainWeaponLeftBulletCaseItem = self:Wnd("wtMainWeaponLeftBulletCaseItem", UIWidgetBase)
  self._wtMainWeaponRightBulletCaseItem = self:Wnd("wtMainWeaponRightBulletCaseItem", UIWidgetBase)
  self._wtPistrolBulletCaseItem = self:Wnd("wtPistrolBulletCaseItem", UIWidgetBase)
  self._callBackIns = nil
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._OnHovered, self._OnUnhovered)
  self._wAbnormalTips = self:Wnd("Reminder_Icon", UIImage)
end

function AssemblyEquipAmmoCase:OnOpen()
  self:AddLuaEvent(Module.ArmedForce.Config.evtEquipAbnormalChanged, self.OnEquipAbnormalChanged, self)
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtArmedForceRentalStatusChanged, self._OnArmedForceRentalStatusChanged, self)
end

function AssemblyEquipAmmoCase:OnClose()
  self:RemoveAllLuaEvent()
end

function AssemblyEquipAmmoCase:OnShowBegin()
  self:_RefreshView()
  if IsHD() then
    self:Visible()
  end
end

function AssemblyEquipAmmoCase:OnShow()
  local mousePos = UWidgetLayoutLibrary.GetMousePositionOnPlatform()
  local bInside = UIUtil.CheckAbsolutePointInsideWidget(self, mousePos)
  if bInside then
    self:ShowCommonHoverTipsHD(true)
  else
    self:ShowCommonHoverTipsHD(false)
  end
end

function AssemblyEquipAmmoCase:OnHideBegin()
  self:ShowCommonHoverTipsHD(false)
end

function AssemblyEquipAmmoCase:OnHide()
  Module.ArmedForce:RemoveAssembledTips(self)
end

function AssemblyEquipAmmoCase:OnInitExtraData()
end

function AssemblyEquipAmmoCase:GetTipsAnchor()
  return self._wtDFTipsAnchor
end

function AssemblyEquipAmmoCase:PlayFadeAnimation(animation)
end

function AssemblyEquipAmmoCase:OnClicked()
  if self._callBackIns then
    self._callBackIns(self)
  end
end

function AssemblyEquipAmmoCase:BindClickEvent(fCallBack, caller, ...)
  self._callBackIns = SafeCallBack(fCallBack, caller, ...)
end

function AssemblyEquipAmmoCase:Event(delegateName, fCallback, ...)
  if delegateName == "OnClicked" then
    self:BindClickEvent(fCallback, ...)
  end
end

function AssemblyEquipAmmoCase:OnEquipAbnormalChanged()
  self._abnormalStrs = {}
  if IsHD() then
    local checkEquipAbnormalList = Module.ArmedForce.Field:GetCheckEquipAbnormalList()
    if next(checkEquipAbnormalList) then
      local findAbnormaData = table.find(checkEquipAbnormalList, function(v, k)
        return v.abnormalType == self.Bp_AbnormalType
      end)
      if findAbnormaData then
        if findAbnormaData.param and findAbnormaData.param.abnormalTypeList then
          for index, slotType in ipairs(findAbnormaData.param.abnormalTypeList) do
            local slotTypeName = Module.Inventory.Config.SlotNameMapping[slotType]
            table.insert(self._abnormalStrs, string.format(Module.ArmedForce.Config.Loc.AbnormalHoveredBulletTips, slotTypeName))
          end
        end
        self._wAbnormalTips:SelfHitTestInvisible()
      else
        self._wAbnormalTips:Collapsed()
      end
    else
      self._wAbnormalTips:Collapsed()
    end
    self:_RefreshView()
  end
end

function AssemblyEquipAmmoCase:_OnHovered()
  self:ShowCommonHoverTipsHD(true)
  if WidgetUtil.IsGamepad() then
    local inputSummaryList = {}
    table.insert(inputSummaryList, {
      actionName = "Assembly_DoEquipItem",
      func = self.OnClicked,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    })
    Module.ArmedForce.Config.evtInputSummaryListChanged:Invoke(inputSummaryList)
  end
end

function AssemblyEquipAmmoCase:_OnUnhovered()
  self:ShowCommonHoverTipsHD(false)
  if self:IsInShowState() or self:IsInShowBeginState() then
    Module.ArmedForce.Config.evtInputSummaryListChanged:Invoke()
  end
end

function AssemblyEquipAmmoCase:ShowCommonHoverTipsHD(bHovered)
  if bHovered and (self:IsInHideBeginState() or self:IsInHideState() or self:IsInShowBeginState()) then
    return
  end
  if Server.ArmedForceServer:CheckIsRentalStatus() then
    return
  end
  if IsHD() then
    if bHovered then
      if not table.isempty(self._abnormalStrs) then
        local contents = {}
        for index, abnormalStr in ipairs(self._abnormalStrs) do
          table.insert(contents, {
            id = UIName2ID.Assembled_CommonMessageTips_V2,
            data = {textContent = abnormalStr, styleRowId = "C001"}
          })
        end
        Module.ArmedForce:ShowAssembledTips(contents, self)
      end
    else
      Module.ArmedForce:RemoveAssembledTips(self)
    end
  end
end

function AssemblyEquipAmmoCase:_GetBulletCaseItemBySlotType(slotType)
  if slotType == ESlotType.MainWeaponLeft then
    return self._wtMainWeaponLeftBulletCaseItem
  elseif slotType == ESlotType.MainWeaponRight then
    return self._wtMainWeaponRightBulletCaseItem
  elseif slotType == ESlotType.Pistrol then
    return self._wtPistrolBulletCaseItem
  end
end

AssemblyEquipAmmoCase.AmmoCaseItemType = {
  ESlotType.MainWeaponLeft,
  ESlotType.MainWeaponRight,
  ESlotType.Pistrol
}

function AssemblyEquipAmmoCase:_RefreshView()
  local groupID = Server.ArmedForceServer:GetCurSlotGroupId()
  self:_CheckRentalStatus()
  local checkEquipAbnormalList = Module.ArmedForce.Field:GetCheckEquipAbnormalList()
  local findAbnormaData
  if next(checkEquipAbnormalList) then
    findAbnormaData = table.find(checkEquipAbnormalList, function(v, k)
      return v.abnormalType == Module.ArmedForce.Config.EAbnormalType.LackBullet
    end)
  end
  local bHighlight = false
  
  local function fRefreshAmmoCaseItem(slotType)
    local bulletCaseItem = self:_GetBulletCaseItemBySlotType(slotType)
    if bulletCaseItem then
      local slot = Server.InventoryServer:GetSlot(slotType, groupID)
      local weaponItem = slot:GetEquipItem()
      if weaponItem then
        if findAbnormaData and findAbnormaData.param and findAbnormaData.param.abnormalTypeList then
          local bulletLackSlotType = table.find(findAbnormaData.param.abnormalTypeList, function(v, k)
            return v == slotType
          end)
          if bulletLackSlotType then
            bulletCaseItem:Bp_SetType(1)
          else
            bHighlight = true
            bulletCaseItem:Bp_SetType(0)
          end
        else
          bHighlight = true
          bulletCaseItem:Bp_SetType(0)
        end
      else
        bulletCaseItem:Bp_SetType(1)
      end
    end
  end
  
  for _, slotType in ipairs(AssemblyEquipAmmoCase.AmmoCaseItemType) do
    fRefreshAmmoCaseItem(slotType)
  end
  self:Bp_SetType(bHighlight and 1 or 0)
end

function AssemblyEquipAmmoCase:_CheckRentalStatus()
  local bRentalStatus = Server.ArmedForceServer:CheckIsRentalStatus()
  self:Bp_SetLock(bRentalStatus)
end

function AssemblyEquipAmmoCase:_OnArmedForceRentalStatusChanged(bRentalStatus)
  self:_CheckRentalStatus()
end

return AssemblyEquipAmmoCase
