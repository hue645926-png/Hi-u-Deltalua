-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingReportVoiceConf<truncated>
-- Debug sources: @SystemSettingReportVoiceConfirm.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SystemSettingReportVoiceConf_truncated = {}

-- Original source @SystemSettingReportVoiceConfirm.lua, lines 12-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingReportVoiceConf<truncated>][string:Ctor]
SystemSettingReportVoiceConf_truncated.Ctor = function(self)
  local members = Module.SystemSetting.Field:GetCachedTeamMembers()
  local playerList = {}
  self._playerIds = {}
  for i = 1, #members do
    table.insert(playerList, members[i].PlayerName)
    table.insert(self._playerIds, members[i].PlayerID)
  end
  self._curActiveIndex = 0
  self._wtPlayerListDropDownBox = UIUtil.WndDropDownBox(self, "WBP_DFCommonDropDownBox", self._OnDroDownItemIdxChanged, playerList, {}, self._curActiveIndex)
  self._wtPlayerListDropDownBox:BP_SetMainTabText(playerList[1])
  self._wtPopWindow = self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows)
  local fCallbackIns = CreateCallBack(self._ClosePopWindow, self)
  self._wtPopWindow:BindCloseCallBack(fCallbackIns)
  self._wtPopWindow:SetConfirmBtnType(CommonPopWindows.EConfirmBtnType.CenterConfirm, {
    {
      fClickCallback = self._OnConfirmBtnClicked,
      caller = self
    }
  }, false)
  self._wtPopWindow._wtBgImage:RemoveEvent("OnMouseButtonDownEvent")
end

-- Original source @SystemSettingReportVoiceConfirm.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingReportVoiceConf<truncated>][string:_OnDroDownItemIdxChanged]
SystemSettingReportVoiceConf_truncated.OnDroDownItemIdxChanged = function(self, curActiveIndex, lastActiveIndex)
  self._curActiveIndex = curActiveIndex
end

-- Original source @SystemSettingReportVoiceConfirm.lua, lines 41-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingReportVoiceConf<truncated>][string:_ClosePopWindow]
SystemSettingReportVoiceConf_truncated.ClosePopWindow = function(self)
  Facade.UIManager:CloseUI(self)
end

-- Original source @SystemSettingReportVoiceConfirm.lua, lines 45-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingReportVoiceConf<truncated>][string:_OnConfirmBtnClicked]
SystemSettingReportVoiceConf_truncated.OnConfirmBtnClicked = function(self)
  local memberId = self._playerIds[self._curActiveIndex + 1]
  if memberId then
    print("SystemSettingReportVoiceConfirm report playerid=" .. memberId)
    Module.GVoice:ReportPlayer({memberId}, "")
  end
end

-- Original source @SystemSettingReportVoiceConfirm.lua, lines 58-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SystemSettingModule.UI.DFHD.Pop.SystemSettingReportVoiceConf<truncated>][string:OnNavBack]
SystemSettingReportVoiceConf_truncated.OnNavBack = function(self)
  self:_ClosePopWindow()
  return true
end

return SystemSettingReportVoiceConf_truncated
