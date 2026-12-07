-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakGraphDetailTeamSe<truncated>
-- Debug sources: @SettlementPeakGraphDetailTeamSelect.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SettlementPeakGraphDetailTeamSe_truncated = {}

-- Original source @SettlementPeakGraphDetailTeamSelect.lua, lines 39-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakGraphDetailTeamSe<truncated>][string:Ctor]
SettlementPeakGraphDetailTeamSe_truncated.Ctor = function(self)
  loginfo("SettlementPeakGraphDetailTeamSelect:Ctor")
  self._wtRankIcon = self:Wnd("WBP_SettlementPeak_Rank", UIWidgetBase)
  self._wtTeamNameAndSize = self:Wnd("DFTextBlock_76", UITextBlock)
  self._wtScore = self:Wnd("DFTextBlock", UITextBlock)
  self._wtBorder1 = self:Wnd("DFImage_52", UIImage)
  self._wtBorder2 = self:Wnd("DFImage_150", UIImage)
  self._wtBackground = self:Wnd("DFImage_56", UIImage)
  if IsHD() then
    self._wtKeyIcon = self:Wnd("WBP_CommonKeyIconBox_C_1", HDKeyIconBox)
    self:Event("OnFocusReceivedEvent", self._OnFocusReceived, self)
    self:Event("OnFocusLostEvent", self._OnFocusLost, self)
    self._wtKeyIcon:SetOnlyDisplayOnGamepad(true)
    self._wtKeyIcon:InitByDisplayInputActionName("Common_ButtonLeft_GamePad", true, 0, false)
    self._wtKeyIcon:Collapsed()
    self._inputMgr = InputBindingAgent.New(self)
    self._inputMgr:AddBinding("Select", {
      actionName = "Common_ButtonLeft_GamePad",
      callback = self.OnClicked,
      caller = self
    }, true)
  end
  self._teamRank = 1
  self._color = FLinearColor(1, 1, 1, 1)
  self._teamName = "Team"
  self._score = 1234567
  self._teamSize = 3
  self._isMyTeam = false
  self._displayState = nil
  self._heightMode = SettlementPeakGraphDetailTeamSelect.EHeightMode.HeightForTotal6Teams
  self._fClicked = nil
end

-- Original source @SettlementPeakGraphDetailTeamSelect.lua, lines 83-87.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakGraphDetailTeamSe<truncated>][string:_OnFocusReceived]
SettlementPeakGraphDetailTeamSe_truncated.OnFocusReceived = function(self)
  if not IsHD() then
    return
  end
  self._wtKeyIcon:SelfHitTestInvisible()
  self._inputMgr:Activate("Select")
end

-- Original source @SettlementPeakGraphDetailTeamSelect.lua, lines 89-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakGraphDetailTeamSe<truncated>][string:_OnFocusLost]
SettlementPeakGraphDetailTeamSe_truncated.OnFocusLost = function(self)
  if not IsHD() then
    return
  end
  self._wtKeyIcon:Collapsed()
  self._inputMgr:Deactivate("Select")
end

-- Original source @SettlementPeakGraphDetailTeamSelect.lua, lines 95-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakGraphDetailTeamSe<truncated>][string:OnClose]
SettlementPeakGraphDetailTeamSe_truncated.OnClose = function(self)
  if IsHD() then
    self._inputMgr:DeactivateAll()
  end
end

-- Original source @SettlementPeakGraphDetailTeamSelect.lua, lines 102-107.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakGraphDetailTeamSe<truncated>][string:OnClicked]
SettlementPeakGraphDetailTeamSe_truncated.OnClicked = function(self)
  loginfo("SettlementPeakGraphDetailTeamSelect.OnClicked teamName=", tostring(self._teamName), "displayState=", tostring(self._displayState))
  if self._fClicked then
    self._fClicked(self)
  end
end

-- Original source @SettlementPeakGraphDetailTeamSelect.lua, lines 109-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakGraphDetailTeamSe<truncated>][string:GetHeightModeForTeamCount]
SettlementPeakGraphDetailTeamSe_truncated.GetHeightModeForTeamCount = function(totalTeams)
  if totalTeams <= 6 then
    return SettlementPeakGraphDetailTeamSelect.EHeightMode.HeightForTotal6Teams
  elseif totalTeams == 7 then
    return SettlementPeakGraphDetailTeamSelect.EHeightMode.HeightForTotal7Teams
  else
    return SettlementPeakGraphDetailTeamSelect.EHeightMode.HeightForTotal8Teams
  end
end

-- Original source @SettlementPeakGraphDetailTeamSelect.lua, lines 119-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakGraphDetailTeamSe<truncated>][string:Update]
SettlementPeakGraphDetailTeamSe_truncated.Update = function(self)
  self._wtRankIcon:SetType(self._teamRank)
  self._wtBorder1:SetColorAndOpacity(self._color)
  self._wtBorder2:SetColorAndOpacity(self._color)
  self._wtBackground:SetColorAndOpacity(self._color)
  self._wtScore:SetText(StringUtil.NumberWithThousandBit(self._score))
  self._wtTeamNameAndSize:SetText(StringUtil.FTextFormat(SettlementConfig.Loc.SOLPeakTeamNameAndSize, {
    name = self._teamName,
    num = self._teamSize
  }))
  local EDisplayType = SettlementPeakGraphDetailTeamSelect.EDisplayType
  local displayType
  if self._displayState == "selected" then
    displayType = self._isMyTeam and EDisplayType.MyTeamSelected or EDisplayType.Selected
  elseif self._displayState == "dimmed" then
    displayType = EDisplayType.Dimmed
  elseif self._isMyTeam then
    displayType = EDisplayType.MyTeamNormal
  else
    displayType = EDisplayType.Normal
  end
  self:SetType(displayType)
  self:SetTeam(self._heightMode)
end

-- Original source @SettlementPeakGraphDetailTeamSelect.lua, lines 144-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakGraphDetailTeamSe<truncated>][string:OnInitExtraData]
SettlementPeakGraphDetailTeamSe_truncated.OnInitExtraData = function(self, data)
  loginfo("SettlementPeakGraphDetailTeamSelect.OnInitExtraData teamName=", tostring(data and data.teamName), "teamRank=", tostring(data and data.teamRank))
  self:_CopyData(data)
end

-- Original source @SettlementPeakGraphDetailTeamSelect.lua, lines 150-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakGraphDetailTeamSe<truncated>][string:_CopyData]
SettlementPeakGraphDetailTeamSe_truncated.CopyData = function(self, data)
  self._teamRank = data.teamRank
  self._color = data.color
  self._teamName = data.teamName
  self._score = data.score
  self._teamSize = data.teamSize
  self._isMyTeam = data.isMyTeam or false
  self._heightMode = data.heightMode or SettlementPeakGraphDetailTeamSelect.EHeightMode.HeightForTotal6Teams
end

-- Original source @SettlementPeakGraphDetailTeamSelect.lua, lines 160-163.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakGraphDetailTeamSe<truncated>][string:OnShowBegin]
SettlementPeakGraphDetailTeamSe_truncated.OnShowBegin = function(self)
  loginfo("SettlementPeakGraphDetailTeamSelect.OnShowBegin teamName=", tostring(self._teamName))
  self:Update()
end

-- Original source @SettlementPeakGraphDetailTeamSelect.lua, lines 166-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakGraphDetailTeamSe<truncated>][string:SetData]
SettlementPeakGraphDetailTeamSe_truncated.SetData = function(self, data)
  self:_CopyData(data)
  self:Update()
end

-- Original source @SettlementPeakGraphDetailTeamSelect.lua, lines 172-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakGraphDetailTeamSe<truncated>][string:SetDisplayState]
SettlementPeakGraphDetailTeamSe_truncated.SetDisplayState = function(self, state)
  if self._displayState == state then
    return
  end
  loginfo("SettlementPeakGraphDetailTeamSelect.SetDisplayState teamName=", tostring(self._teamName), "state=", tostring(state))
  self._displayState = state
  self:Update()
end

-- Original source @SettlementPeakGraphDetailTeamSelect.lua, lines 180-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SettlementModule.UI.PeakRank.SettlementPeakGraphDetailTeamSe<truncated>][string:GetData]
SettlementPeakGraphDetailTeamSe_truncated.GetData = function(self)
  local data = {}
  data.teamRank = self._teamRank
  data.color = self._color
  data.teamName = self._teamName
  data.score = self._score
  data.teamSize = self._teamSize
  data.isMyTeam = self._isMyTeam
  data.heightMode = self._heightMode
  return data
end

return SettlementPeakGraphDetailTeamSe_truncated
