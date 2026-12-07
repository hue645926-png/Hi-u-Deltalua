-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.DFHD.AssemblyHDDrugsBtn
-- Debug source: @AssemblyHDDrugsBtn.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/DFHD/AssemblyHDDrugsBtn.lua
-- Native chunk: module_bytecode/000219_AssemblyHDDrugsBtn.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local WidgetUtil = require("DFM.YxFramework.Util.WidgetUtil")
local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local AssemblyHDDrugsBtn = ui("AssemblyHDDrugsBtn")

local function log(...)
  loginfo("[AssemblyHDDrugsBtn]", ...)
end

function AssemblyHDDrugsBtn:Ctor()
  self._wtContent = self:Wnd("DFTextBlock_2", UITextBlock)
  self._wtBtn = self:Wnd("DFButton_1", UIButton)
  self._wtBtn:Event("OnClicked", self._OnBtnClicked, self)
  self._callBackIns = nil
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._OnHovered, self._OnUnhovered)
  self._wAbnormalTips = self:Wnd("Reminder_Icon", UIImage)
end

function AssemblyHDDrugsBtn:OnOpen()
  self:Bp_SetType(1)
  self:AddLuaEvent(Module.ArmedForce.Config.evtEquipAbnormalChanged, self.OnEquipAbnormalChanged, self)
  self:AddLuaEvent(Server.ArmedForceServer.Events.evtArmedForceRentalStatusChanged, self._OnArmedForceRentalStatusChanged, self)
end

function AssemblyHDDrugsBtn:OnClose()
  self:RemoveAllLuaEvent()
end

function AssemblyHDDrugsBtn:OnShowBegin()
  self:_CheckRentalStatus()
  if self.Bp_AbnormalType == Module.ArmedForce.Config.EAbnormalType.LackMedicine then
    self._wtContent:SetText(Module.ArmedForce.Config.Loc.MedicineBox)
  elseif self.Bp_AbnormalType == Module.ArmedForce.Config.EAbnormalType.LackBullet then
    self._wtContent:SetText(Module.ArmedForce.Config.Loc.AmmunitionBox)
  end
  if IsHD() then
    self:Visible()
  end
end

function AssemblyHDDrugsBtn:OnShow()
  local mousePos = UWidgetLayoutLibrary.GetMousePositionOnPlatform()
  local bInside = UIUtil.CheckAbsolutePointInsideWidget(self, mousePos)
  if bInside then
    self:ShowCommonHoverTipsHD(true)
  else
    self:ShowCommonHoverTipsHD(false)
  end
end

function AssemblyHDDrugsBtn:OnHideBegin()
  self:ShowCommonHoverTipsHD(false)
end

function AssemblyHDDrugsBtn:OnHide()
  Module.ArmedForce:RemoveAssembledTips(self)
end

function AssemblyHDDrugsBtn:OnInitExtraData()
end

function AssemblyHDDrugsBtn:GetTipsAnchor()
  return self._wtDFTipsAnchor
end

function AssemblyHDDrugsBtn:PlayFadeAnimation(animation)
end

function AssemblyHDDrugsBtn:BindClickEvent(fCallBack, caller, ...)
  self._callBackIns = SafeCallBack(fCallBack, caller, ...)
end

function AssemblyHDDrugsBtn:Event(delegateName, fCallback, ...)
  if delegateName == "OnClicked" then
    self:BindClickEvent(fCallback, ...)
  end
end

function AssemblyHDDrugsBtn:_OnBtnClicked()
  if self._callBackIns then
    self._callBackIns(self)
  end
end

function AssemblyHDDrugsBtn:_GetDrugNum()
  local drugNum = 0
  
  local function fCheckMedicine(itemList)
    if itemList then
      for _, item in pairs(itemList) do
        if item.itemMainType == EItemType.Medicine then
          local healthFeature = item:GetFeature(EFeatureType.Health)
          if healthFeature and healthFeature.medicineType then
            drugNum = drugNum + item.num
          end
        end
      end
    end
  end
  
  local groupID = Server.ArmedForceServer:GetCurSlotGroupId()
  local containerSlot = Server.InventoryServer:GetSlot(ESlotType.BagSpaceContainer, groupID)
  local itemList = containerSlot:GetItems()
  fCheckMedicine(itemList)
  containerSlot = Server.InventoryServer:GetSlot(ESlotType.SafeBoxContainer, groupID)
  itemList = containerSlot:GetItems()
  fCheckMedicine(itemList)
  return drugNum
end

function AssemblyHDDrugsBtn:OnPostUpdateDeposData()
  local drugNum = self:_GetDrugNum()
  self._wtContent:SetText(drugNum)
end

function AssemblyHDDrugsBtn:OnEquipAbnormalChanged()
  self._abnormalStrs = {}
  if IsHD() then
    local checkEquipAbnormalList = Module.ArmedForce.Field:GetCheckEquipAbnormalList()
    if next(checkEquipAbnormalList) then
      local findAbnormaData = table.find(checkEquipAbnormalList, function(v, k)
        return v.abnormalType == self.Bp_AbnormalType
      end)
      if findAbnormaData then
        self._wAbnormalTips:SelfHitTestInvisible()
        if self.Bp_AbnormalType == Module.ArmedForce.Config.EAbnormalType.LackMedicine then
          if findAbnormaData.param and findAbnormaData.param.abnormalTypeList then
            for index, lackMedicineType in ipairs(findAbnormaData.param.abnormalTypeList) do
              table.insert(self._abnormalStrs, Module.ArmedForce.Config.Loc.MedicineTypeString[lackMedicineType])
            end
          end
        elseif self.Bp_AbnormalType == Module.ArmedForce.Config.EAbnormalType.LackBullet and findAbnormaData.param and findAbnormaData.param.abnormalTypeList then
          for index, slotType in ipairs(findAbnormaData.param.abnormalTypeList) do
            local slotTypeName = Module.Inventory.Config.SlotNameMapping[slotType]
            table.insert(self._abnormalStrs, string.format(Module.ArmedForce.Config.Loc.AbnormalHoveredBulletTips, slotTypeName))
          end
        end
      else
        self._wAbnormalTips:Collapsed()
      end
    else
      self._wAbnormalTips:Collapsed()
    end
  end
end

function AssemblyHDDrugsBtn:_OnHovered()
  self:ShowCommonHoverTipsHD(true)
  if WidgetUtil.IsGamepad() then
    local inputSummaryList = {}
    table.insert(inputSummaryList, {
      actionName = "Assembly_DoEquipItem",
      func = self._OnBtnClicked,
      caller = self,
      bUIOnly = false,
      bHideIcon = false
    })
    Module.ArmedForce.Config.evtInputSummaryListChanged:Invoke(inputSummaryList)
  end
end

function AssemblyHDDrugsBtn:_OnUnhovered()
  self:ShowCommonHoverTipsHD(false)
  if self:IsInShowState() or self:IsInShowBeginState() then
    Module.ArmedForce.Config.evtInputSummaryListChanged:Invoke()
  end
end

function AssemblyHDDrugsBtn:ShowCommonHoverTipsHD(bHovered)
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
          if self.Bp_AbnormalType == Module.ArmedForce.Config.EAbnormalType.LackMedicine then
            table.insert(contents, {
              id = UIName2ID.Assembled_CommonMessageTips_V2,
              data = {
                textContent = string.format(Module.ArmedForce.Config.Loc.UnableToResolveTheState, abnormalStr),
                styleRowId = "C001"
              }
            })
          elseif self.Bp_AbnormalType == Module.ArmedForce.Config.EAbnormalType.LackBullet then
            table.insert(contents, {
              id = UIName2ID.Assembled_CommonMessageTips_V2,
              data = {textContent = abnormalStr, styleRowId = "C001"}
            })
          end
        end
        Module.ArmedForce:ShowAssembledTips(contents, self)
      end
    else
      Module.ArmedForce:RemoveAssembledTips(self)
    end
  end
end

function AssemblyHDDrugsBtn:_RefreshView()
  local carryMedicineType = Module.ArmedForce.Field:GetMedicineType() or {}
  local bHighlight = 0 < #carryMedicineType
  self:Bp_SetType(bHighlight and 1 or 0)
end

function AssemblyHDDrugsBtn:_CheckRentalStatus()
  local bRentalStatus = Server.ArmedForceServer:CheckIsRentalStatus()
  self:Bp_SetLock(bRentalStatus)
end

function AssemblyHDDrugsBtn:_OnArmedForceRentalStatusChanged(bRentalStatus)
  self:_CheckRentalStatus()
end

return AssemblyHDDrugsBtn
