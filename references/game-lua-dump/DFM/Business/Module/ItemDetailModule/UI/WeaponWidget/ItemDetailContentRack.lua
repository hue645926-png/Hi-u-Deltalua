-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.WeaponWidget.ItemDetailContentRack
-- Debug sources: @ItemDetailContentRack.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemDetailContentRack = {}

-- Original source @ItemDetailContentRack.lua, lines 15-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.WeaponWidget.ItemDetailContentRack][string:Ctor]
ItemDetailContentRack.Ctor = function(self)
  self._wtRackTitleText = self:Wnd("wtRackTitle", UITextBlock)
  self._wtRackTitleText:SelfHitTestInvisible()
  self._wtKillNameText = self:Wnd("wtKillName", UITextBlock)
  self._wtKillNameText:SelfHitTestInvisible()
  self._wtKillNameText:SetAutoWrapText(false)
  self._wtKillNumText = self:Wnd("wtKillNum", UITextBlock)
  self._wtEvacuateNameText = self:Wnd("wtEvacuateName", UITextBlock)
  self._wtEvacuateNumText = self:Wnd("wtEvacuateNum", UITextBlock)
  self._wtTipsCheckbox = self:Wnd("wtCommonCheckInstruction", UIWidgetBase):Wnd("DFCheckBox_Icon", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtTipsCheckbox:Event("OnCheckedHovered", self.OnBtnTipsHoverd, self)
    self._wtTipsCheckbox:Event("OnCheckedUnhovered", self.OnBtnTipsUnhoverd, self)
    self._wtTipsCheckbox:Event("OnUncheckedHovered", self.OnBtnTipsHoverd, self)
    self._wtTipsCheckbox:Event("OnUncheckedUnhovered", self.OnBtnTipsUnhoverd, self)
  else
    self._wtTipsCheckbox:Event("OnCheckStateChanged", self.OnBtnTipsClicked, self)
  end
end

-- Original source @ItemDetailContentRack.lua, lines 39-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.WeaponWidget.ItemDetailContentRack][string:OnBtnTipsHoverd]
ItemDetailContentRack.OnBtnTipsHoverd = function(self, bChecked)
  self:OnBtnTipsUnhoverd()
  self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(ETipsType.WeaponRack, self._wtTipsCheckbox, self, true, nil, nil, 40)
end

-- Original source @ItemDetailContentRack.lua, lines 44-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.WeaponWidget.ItemDetailContentRack][string:OnBtnTipsUnhoverd]
ItemDetailContentRack.OnBtnTipsUnhoverd = function(self, bChecked)
  if self._handle then
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
    self._handle = nil
  end
end

-- Original source @ItemDetailContentRack.lua, lines 51-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.WeaponWidget.ItemDetailContentRack][string:OnBtnTipsClicked]
ItemDetailContentRack.OnBtnTipsClicked = function(self, bChecked)
  if bChecked then
    self._handle = Module.ItemDetail:OpenItemCommonMiniTipsByTipsType(ETipsType.WeaponRack, self._wtTipsCheckbox, self, true, nil, nil, 40)
  else
    Module.ItemDetail:CloseItemTipsByHandle(self._handle)
  end
end

-- Original source @ItemDetailContentRack.lua, lines 60-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.WeaponWidget.ItemDetailContentRack][string:SetItem]
ItemDetailContentRack.SetItem = function(self, item)
  self._itemInfo = item
  self:_SetDetail()
end

-- Original source @ItemDetailContentRack.lua, lines 65-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.WeaponWidget.ItemDetailContentRack][string:_SetDetail]
ItemDetailContentRack.SetDetail = function(self)
  local nickName, killNumArray, evacuateNum = self:GetWeaponRackData()
  self:_InternalUpdateTitleUI(nickName)
  self:_InternalUpdateRackUI(killNumArray, evacuateNum)
end

-- Original source @ItemDetailContentRack.lua, lines 71-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.WeaponWidget.ItemDetailContentRack][string:_InternalUpdateTitleUI]
ItemDetailContentRack.InternalUpdateTitleUI = function(self, nickName)
  local bIsTeammateBind = isvalid(self._itemInfo) and self._itemInfo.CheckIsTeammateBind and self._itemInfo:CheckIsTeammateBind()
  if bIsTeammateBind and not string.isempty(nickName) then
    local playerName = nickName or ""
    local titleStr = StringUtil.Key2StrFormat(Module.ItemDetail.Config.Loc.ItemDetailContentRackOtherPlayerTitleText, {playerName = playerName})
    self._wtRackTitleText:SetText(titleStr)
    local propInfo = isvalid(self._itemInfo) and self._itemInfo.GetRawPropInfo and self._itemInfo:GetRawPropInfo()
    if isvalid(propInfo) then
      do
        local bindPlayerId = WeaponAssemblyTool.GetBindPlayerByPropInfo(propInfo) or 0
        if bindPlayerId ~= 0 then
          Server.AccountServer:ReqGetPlayerProfile(bindPlayerId, function(res)
            if not isvalid(self) or not isvalid(self._wtRackTitleText) then
              return
            end
            local realName = res and res.nick_name or playerName
            local newTitleStr = StringUtil.Key2StrFormat(Module.ItemDetail.Config.Loc.ItemDetailContentRackOtherPlayerTitleText, {playerName = realName})
            self._wtRackTitleText:SetText(newTitleStr)
          end)
        end
      end
    end
  else
    self._wtRackTitleText:SetText(Module.ItemDetail.Config.Loc.ItemDetailContentRackTitleText)
  end
end

-- Original source @ItemDetailContentRack.lua, lines 100-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.WeaponWidget.ItemDetailContentRack][string:_InternalUpdateRackUI]
ItemDetailContentRack.InternalUpdateRackUI = function(self, killNumArray, evacuateNum)
  local lowMissionkillNum = 0
  local middleMissionkillNum = 0
  local highMissionkillNum = 0
  local bIsEmpty = table.isempty(killNumArray)
  if not bIsEmpty then
    lowMissionkillNum = killNumArray[1] or 0
    middleMissionkillNum = killNumArray[2] or 0
    highMissionkillNum = killNumArray[3] or 0
  end
  local killNumStr = string.format(Module.ItemDetail.Config.Loc.ItemDetailContentRackKillNumText, lowMissionkillNum, middleMissionkillNum, highMissionkillNum)
  self._wtKillNameText:SetText(Module.ItemDetail.Config.Loc.ItemDetailContentRackKillNameText)
  self._wtKillNumText:SetText(killNumStr)
  evacuateNum = evacuateNum or 0
  self._wtEvacuateNameText:SetText(Module.ItemDetail.Config.Loc.ItemDetailContentRackEvacuateNameText)
  self._wtEvacuateNumText:SetText(evacuateNum)
end

-- Original source @ItemDetailContentRack.lua, lines 119-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.WeaponWidget.ItemDetailContentRack][string:_InternalIsSelf]
ItemDetailContentRack.InternalIsSelf = function(self)
  local bIsValid = isvalid(self._itemInfo) and self._itemInfo.GetRawPropInfo
  if not bIsValid then
    return true
  end
  local propInfo = self._itemInfo:GetRawPropInfo()
  bIsValid = isvalid(propInfo)
  if not bIsValid then
    return true
  end
  local weaponSelfPlayerID = WeaponAssemblyTool.GetBindPlayerByPropInfo(propInfo) or 0
  return weaponSelfPlayerID == Server.AccountServer:GetPlayerId()
end

-- Original source @ItemDetailContentRack.lua, lines 133-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.WeaponWidget.ItemDetailContentRack][string:GetWeaponRackData]
ItemDetailContentRack.GetWeaponRackData = function(self)
  local bIsValid = isvalid(self._itemInfo) and self._itemInfo.GetWeaponRackData
  if not bIsValid then
    return nil
  end
  return self._itemInfo:GetWeaponRackData()
end

return ItemDetailContentRack
