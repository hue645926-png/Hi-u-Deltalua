-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.DFHD.AssemblyHDStorageButton
-- Debug source: @AssemblyHDStorageButton.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/DFHD/AssemblyHDStorageButton.lua
-- Native chunk: module_bytecode/000223_AssemblyHDStorageButton.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local AssemblyHDStorageButton = ui("AssemblyHDStorageButton")

local function log(...)
  loginfo("[AssemblyHDStorageButton]", ...)
end

function AssemblyHDStorageButton:Ctor()
  self._bShowAnim = not IsHD()
  self._wtBtn = self:Wnd("DFButton_1", UIButton)
  self._wtBtn:Event("OnClicked", self._OnBtnClicked, self)
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._OnHovered, self._OnUnhovered)
  self.__wtCapacity = self:Wnd("DFTextBlock_2", UITextBlock)
  self._wtAbnormalTips = self:Wnd("Reminder_Icon", UIImage)
  self._wtAbnormalTips:Collapsed()
  self._callBackIns = nil
end

function AssemblyHDStorageButton:OnOpen()
  self:AddLuaEvent(Server.InventoryServer.Events.evtItemMove, self._OnItemMove, self)
  self:AddLuaEvent(Module.ArmedForce.Config.evtEquipAbnormalChanged, self.OnEquipAbnormalChanged, self)
end

function AssemblyHDStorageButton:OnClose()
  self:RemoveAllLuaEvent()
end

function AssemblyHDStorageButton:OnShowBegin()
  self:_UpdateInfo()
end

function AssemblyHDStorageButton:OnShow()
  local mousePos = UWidgetLayoutLibrary.GetMousePositionOnPlatform()
  local bInside = UIUtil.CheckAbsolutePointInsideWidget(self, mousePos)
  if bInside then
    self:ShowCommonHoverTipsHD(true)
  else
    self:ShowCommonHoverTipsHD(false)
  end
end

function AssemblyHDStorageButton:OnHideBegin()
  self:ShowCommonHoverTipsHD(false)
end

function AssemblyHDStorageButton:OnHide()
  Module.ArmedForce:RemoveAssembledTips(self)
end

function AssemblyHDStorageButton:OnInitExtraData()
end

function AssemblyHDStorageButton:GetTipsAnchor()
  return self._wtDFTipsAnchor
end

function AssemblyHDStorageButton:BindClickEvent(fCallBack, caller, ...)
  self._callBackIns = SafeCallBack(fCallBack, caller, ...)
end

function AssemblyHDStorageButton:Event(delegateName, fCallback, ...)
  if delegateName == "OnClicked" then
    self:BindClickEvent(fCallback, ...)
  end
end

function AssemblyHDStorageButton:OnEquipAbnormalChanged()
  self._abnormalStr = nil
  local bShowAbnormal = false
  if IsHD() then
    local checkEquipAbnormalList = Module.ArmedForce.Field:GetCheckEquipAbnormalList()
    if next(checkEquipAbnormalList) then
      local findAbnormaData = table.find(checkEquipAbnormalList, function(v, k)
        return v.abnormalType == self.Bp_AbnormalType
      end)
      if findAbnormaData then
        self._abnormalStr = findAbnormaData.loc
        bShowAbnormal = true
      end
      if bShowAbnormal then
        self._wtAbnormalTips:SelfHitTestInvisible()
      else
        self._wtAbnormalTips:Collapsed()
      end
    else
      self._wtAbnormalTips:Collapsed()
    end
  end
end

function AssemblyHDStorageButton:_OnBtnClicked()
  if self._callBackIns then
    self._callBackIns()
  end
end

function AssemblyHDStorageButton:_UpdateInfo()
  self:_RefreshCapacityContainer()
end

function AssemblyHDStorageButton:_RefreshCapacityContainer()
  local targetContainerSlot = Server.InventoryServer:GetSlot(self.Bp_SlotType)
  local totalCapacity = targetContainerSlot:GetTotalCapacity()
  local usedCapacity = targetContainerSlot:GetUsedCapacity()
  self.__wtCapacity:SetText(string.format("%d/%d", usedCapacity, totalCapacity))
  if 0 < totalCapacity then
    self:SetCppValue("Type", 1)
  else
    self:SetCppValue("Type", 0)
  end
  self:SetStyle()
end

function AssemblyHDStorageButton:_OnItemMove(moveItemInfo)
  self:_UpdateInfo()
end

function AssemblyHDStorageButton:_OnHovered()
  self:ShowCommonHoverTipsHD(true)
end

function AssemblyHDStorageButton:_OnUnhovered()
  self:ShowCommonHoverTipsHD(false)
end

function AssemblyHDStorageButton:ShowCommonHoverTipsHD(bHovered)
  if bHovered and (self:IsInHideBeginState() or self:IsInHideState() or self:IsInShowBeginState()) then
    return
  end
  if IsHD() then
    if bHovered then
      if self._abnormalStr then
        Module.ArmedForce:ShowAssembledTips({
          {
            id = UIName2ID.Assembled_CommonMessageTips_V2,
            data = {
              textContent = self._abnormalStr,
              styleRowId = "C001"
            }
          }
        }, self)
      end
    else
      Module.ArmedForce:RemoveAssembledTips(self)
    end
  end
end

function AssemblyHDStorageButton:ReleaseTimer()
  if self._timerHandel then
    Timer.CancelDelay(self._timerHandel)
    self._timerHandel = nil
  end
end

return AssemblyHDStorageButton
