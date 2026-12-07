-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>
-- Debug sources: @StrategicSelectionSOLActionFileDetail.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StrategicSelectionSOLActionFileDetai_truncated = {}

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 17-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:Ctor]
StrategicSelectionSOLActionFileDetai_truncated.Ctor = function(self)
  self._wtConfirmBtn = self:Wnd("WBP_CommonButtonV2S1", UIButton)
  self._wtConfirmBtn:Event("OnClicked", self.OnConfirmBtnClicked, self)
  self._wtDownloadRoot = self:Wnd("WBP_StrategicSelection_DownloadButton", UIWidgetBase)
  self._wtDownloadBtn = self._wtDownloadRoot:Wnd("Button_Download", UIButton)
  self._wtDownloadBtn:Event("OnClicked", self.OnDownloadBtnClick, self)
  self._wtDownloadProgressBar = self._wtDownloadRoot:Wnd("ProgressBar_Download", UIButton)
  self._wtDownloadInfo = self._wtDownloadRoot:Wnd("TextBlock_DownloadInfo", UITextBlock)
  self._wtUnlockTipPanel = self:Wnd("Panel_Lock", UIWidgetBase)
  self._wtUnlockTipText = self:Wnd("DFTextBlock_138", UITextBlock)
  self._bShowDetail = false
  self._wtSOLDifficulty = self:Wnd("WBP_StrategicSelection_SOL_ActionFile_DetailItem", StrategicSelectionSOLActionFileDetailItem)
  self._wtSOLDifficulty:SetTitle(Module.SandBoxMap.Config.Loc.DifficultyText .. ":")
  self._wtSOLValueLimit = self:Wnd("WBP_StrategicSelection_SOL_ActionFile_DetailItem_1", StrategicSelectionSOLActionFileDetailItem)
  self._wtSOLValueLimit:SetTitle(Module.SandBoxMap.Config.Loc.LoadoutValue .. ":")
  self._wtSOLLevelLimit = self:Wnd("WBP_StrategicSelection_SOL_ActionFile_DetailItem_2", StrategicSelectionSOLActionFileDetailItem)
  self._wtSOLLevelLimit:SetTitle(Module.SandBoxMap.Config.Loc.LevelLimitText .. ":")
  self._wtSOLExploreTime = self:Wnd("WBP_StrategicSelection_SOL_ActionFile_DetailItem_3", StrategicSelectionSOLActionFileDetailItem)
  self._wtSOLExploreTime:SetTitle(Module.SandBoxMap.Config.Loc.ExploreTimeTitle .. ":")
  self._wtTitleText = self:Wnd("DFTextBlock_7", UITextBlock)
  self._wtMutilPersonBtn = self:Wnd("DFButton_237", UIButton)
  self._wtMutilPersonBtn:Event("OnClicked", self._OnMutilPersonBtnClick, self)
  self._wtMutilPersonCheckBox = self:Wnd("DFCheckBox_91", UICheckBox)
  self._wtMutilPersonCheckBox:SetCallback(self._OnMutilPersonCheckStateChanged, self)
  self._wtMutilPersonImage = self:Wnd("DFImage_115", UIImage)
  self._wtJumpBrickBtn = self:Wnd("DFButton_173", UIButton)
  self._wtJumpBrickBtn:Event("OnClicked", self._OnJumpBrickBtnClick, self)
  self._wtMandelBrickText = self:Wnd("DFTextBlock_122", UITextBlock)
  if DFHD_LUA == 1 then
    self._wtMutilPersonBtnTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor", self._OnMutilPersonBtnHovered, self._OnMutilPersonBtnUnhover)
    self._wtMutilPersonCheckBoxTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_1", self._OnMutilPersonHovered, self._OnMutilPersonUnhovered)
  else
    self._wtMutilPersonBtnTipsAnchor = self:Wnd("DFTipsAnchor", UIWidgetBase)
    self._wtMutilPersonCheckBoxTipsAnchor = self:Wnd("DFTipsAnchor_1", UIWidgetBase)
  end
  self._wtCommonCheckInstruction = self:Wnd("wtCommonCheckInstruction", DFCheckBoxOnly)
  if DFHD_LUA == 1 then
    self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_114", self._OnHovered, self._OnUnhovered)
  else
    self._wtDFTipsAnchor = self:Wnd("DFTipsAnchor_114", UIWidgetBase)
    self._wtCommonCheckInstruction:SetCallback(self._OnCheckStateChanged, self)
  end
  self.bIsShow = false
  self.startPrintText = false
  self.bUpdateCountTime = false
  self._wtTipHandle = nil
  self._bShowTeamChangeTip = false
  self._bLocked = false
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 98-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:Init]
StrategicSelectionSOLActionFileDetai_truncated.Init = function(self)
  self:AddLuaEvent(Module.SandBoxMap.Config.evtUnlockLevelTip, self._CheckLockState, self)
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 103-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:UnInit]
StrategicSelectionSOLActionFileDetai_truncated.UnInit = function(self)
  self:RemoveLuaEvent(Module.SandBoxMap.Config.evtUnlockLevelTip)
  if self._wtTipHandle and self._wtDFTipsAnchor then
    self:RemoveCommonMessageWithAnchor(self._wtTipHandle, self._wtDFTipsAnchor)
    self._wtTipHandle = nil
  end
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 112-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:_OnCheckStateChanged]
StrategicSelectionSOLActionFileDetai_truncated.OnCheckStateChanged = function(self, bChecked)
  Module.SandBoxMap.Config.evtSOLModeTip:Invoke(bChecked)
  if bChecked then
    self._wtTipHandle = self:ShowCommonMessageWithAnchor(Module.SandBoxMap.Config.Loc.TipText, self._wtDFTipsAnchor)
  elseif self._wtTipHandle then
    self:RemoveCommonMessageWithAnchor(self._wtTipHandle, self._wtDFTipsAnchor)
    self._wtTipHandle = nil
  end
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 124-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:_OnMutilPersonBtnClick]
StrategicSelectionSOLActionFileDetai_truncated.OnMutilPersonBtnClick = function(self)
  if Server.TeamServer:IsMember() then
    Module.CommonTips:ShowSimpleTip(Module.Preparation.Config.Tips.OnlyCaptaionCanOperate)
  elseif Server.TeamServer:IsInTeamAndMultiPerson() then
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.InTeamText)
  else
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.TeamModeDisableText)
  end
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 134-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:_OnMutilPersonCheckStateChanged]
StrategicSelectionSOLActionFileDetai_truncated.OnMutilPersonCheckStateChanged = function(self, bChecked)
  if not self._bShowTeamChangeTip then
    self._bShowTeamChangeTip = true
  elseif bChecked then
    loginfo("click team")
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.MutilPersonText)
  else
    loginfo("click not team")
    Module.CommonTips:ShowSimpleTip(Module.SandBoxMap.Config.Loc.SinglePersonText)
  end
  Module.SandBoxMap.Field:SetMutilPerson(bChecked)
  self:_CheckLockState(self.worldEntranceCfg, self.subMode, bChecked and 3 or 1)
  Module.SandBoxMap.Config.evtChangeMultiPersonState:Invoke(bChecked and 3 or 1)
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 151-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:_OnJumpBrickBtnClick]
StrategicSelectionSOLActionFileDetai_truncated.OnJumpBrickBtnClick = function(self)
  loginfo("click jumpbrick")
  if self.brickItemId then
    SandBoxMapField.idleTime = 0
    Module.SandBoxMap.Config.evtConversationInsert:Invoke(5, 1)
    SandBoxMapField:ClickReward()
    LogAnalysisTool.SignButtonClicked(10040011)
    Module.Store:ShowStoreMandelOnlyPanle(self.brickItemId)
  end
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 162-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:ShowCommonMessageWithAnchor]
StrategicSelectionSOLActionFileDetai_truncated.ShowCommonMessageWithAnchor = function(self, content, tipsAnchor)
  return Module.CommonTips:ShowCommonMessageWithAnchor(content, tipsAnchor)
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 166-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:RemoveCommonMessageWithAnchor]
StrategicSelectionSOLActionFileDetai_truncated.RemoveCommonMessageWithAnchor = function(self, handle, tipsAnchor)
  Module.CommonTips:RemoveCommonMessageWithAnchor(handle, tipsAnchor)
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 170-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:_OnHovered]
StrategicSelectionSOLActionFileDetai_truncated.OnHovered = function(self)
  self._wtTipHandle = self:ShowCommonMessageWithAnchor(Module.SandBoxMap.Config.Loc.TipText, self._wtDFTipsAnchor)
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 175-178.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:_OnUnhovered]
StrategicSelectionSOLActionFileDetai_truncated.OnUnhovered = function(self)
  self:RemoveCommonMessageWithAnchor(self._wtTipHandle, self._wtDFTipsAnchor)
  self._wtTipHandle = nil
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 180-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:_OnMutilPersonHovered]
StrategicSelectionSOLActionFileDetai_truncated.OnMutilPersonHovered = function(self)
  self._wtMutilPersonCheckBoxTipHandle = self:ShowCommonMessageWithAnchor(Module.SandBoxMap.Config.Loc.TeamModeHoverText, self._wtMutilPersonCheckBoxTipsAnchor)
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 185-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:_OnMutilPersonUnhovered]
StrategicSelectionSOLActionFileDetai_truncated.OnMutilPersonUnhovered = function(self)
  self:RemoveCommonMessageWithAnchor(self._wtMutilPersonCheckBoxTipHandle, self._wtMutilPersonCheckBoxTipsAnchor)
  self._wtMutilPersonCheckBoxTipHandle = nil
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 190-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:_OnMutilPersonBtnHovered]
StrategicSelectionSOLActionFileDetai_truncated.OnMutilPersonBtnHovered = function(self)
  self._wtMutilPersonTipHandle = self:ShowCommonMessageWithAnchor(Module.SandBoxMap.Config.Loc.TeamModeHoverText, self._wtMutilPersonBtnTipsAnchor)
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 195-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:_OnMutilPersonBtnUnhover]
StrategicSelectionSOLActionFileDetai_truncated.OnMutilPersonBtnUnhover = function(self)
  self:RemoveCommonMessageWithAnchor(self._wtMutilPersonTipHandle, self._wtMutilPersonBtnTipsAnchor)
  self._wtMutilPersonTipHandle = nil
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 200-202.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:GetModeInstruction]
StrategicSelectionSOLActionFileDetai_truncated.GetModeInstruction = function(self)
  return self._wtCommonCheckInstruction
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 204-210.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:GetTipPanel]
StrategicSelectionSOLActionFileDetai_truncated.GetTipPanel = function(self)
  if self._wtTipHandle then
    return self._wtTipHandle:GetUIIns()
  else
    return nil
  end
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:SetModeTipChecked]
StrategicSelectionSOLActionFileDetai_truncated.SetModeTipChecked = function(self, bChecked)
  self._wtCommonCheckInstruction:SetIsChecked(bChecked)
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 216-225.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:SetHighValueType]
StrategicSelectionSOLActionFileDetai_truncated.SetHighValueType = function(self, isHighValue)
  self._isHighValue = isHighValue
  if isHighValue == true then
  else
  end
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 227-250.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:SetMapName]
StrategicSelectionSOLActionFileDetai_truncated.SetMapName = function(self, mapName, subTitle, diffculty, actionLevel, bIsConfig)
  if bIsConfig then
    self._wtTitleText:SetText(mapName)
    if self._isHighValue == true then
      self._wtSOLDifficulty:SetValue(diffculty)
    else
      self._wtSOLDifficulty:SetValue(diffculty)
    end
    return
  end
  if self._isHighValue == true then
    self._wtTitleText:SetText(string.format(Module.SandBoxMap.Config.Loc.SOLHighValueTitle, mapName))
    self._wtSOLDifficulty:SetValue(Module.SandBoxMap.Config.Loc.HardText)
  else
    self._wtTitleText:SetText(string.format(Module.SandBoxMap.Config.Loc.SOLLowValueTitle, mapName))
    self._wtSOLDifficulty:SetValue(Module.SandBoxMap.Config.Loc.NormalText)
  end
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 252-295.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:OnConfirmBtnClicked]
StrategicSelectionSOLActionFileDetai_truncated.OnConfirmBtnClicked = function(self)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_SandBox_StartGame)
  SandBoxMapField.idleTime = 0
  if Module.SandBoxMap.Field:CheckIsStartGame() then
    return
  end
  if Server.AccountServer:IsInTeam() and Server.TeamServer:IsCaptial() == false then
    logwarning("myId", Server.AccountServer:GetPlayerId())
    logwarning("captainId", Server.TeamServer:GetCapitalID())
    for k, v in pairs(Server.TeamServer:GetMembers()) do
      logwarning("allMemberId", v.PlayerID)
    end
    LuaGlobalEvents.evtServerShowTip:Invoke(Module.GameMode.Config.Loc.OnlyTeamLeaderCanChoseMode)
    return
  elseif Server.MatchServer:GetIsMatching() then
    LuaGlobalEvents.evtServerShowTip:Invoke(NSLOCTEXT("SandBoxMapModule", "Lua_SandBoxMapView_CantSwitch", "匹配中，不能选择地图"))
    return
  end
  if Module.SandBoxMap.Field.flagInGuideOnlyUnlockOneMap then
    local specGuideItemInfo = Module.Guide:GetNewPlayerGuideItemInfo(Module.Guide.Config.NewPlayerGuideSpecItem.canSelectMap)
    if specGuideItemInfo then
      local bCanSelect = false
      local targetMatchMode = Module.SandBoxMap.Field:GetSelectedMatchMode()
      local mapId = targetMatchMode.map_id
      for _, matchModeId in ipairs(specGuideItemInfo) do
        if tonumber(matchModeId) == mapId then
          bCanSelect = true
          break
        end
      end
      if not bCanSelect then
        Module.CommonTips:ShowSimpleTip(Module.Guide.Config.Loc.onlyCanSelectOneMap)
        return
      end
    end
  end
  self:OnConfirmConversation()
  Module.SandBoxMap.Field:SyncMultiTypeToServer()
  Module.SandBoxMap.Config.evtSOLConfirmBtnClicked:Invoke()
  self:PlayOutAnim()
  Module.SandBoxMap.Field:SetStartGame(true)
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 297-305.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:PlayEnterAnim]
StrategicSelectionSOLActionFileDetai_truncated.PlayEnterAnim = function(self)
  self:StopAnimation(self.WBP_StrategicSelection_SOL_ActionFile_Detail_out)
  self:Show()
  self:PlayAnimation(self.WBP_StrategicSelection_SOL_ActionFile_Detail_in, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self:ShowDetailText()
  self.bIsShow = true
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_SandBox_ShowActionDetail)
  LuaTickController:Get():RegisterTick(self)
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 307-314.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:PlayOutAnim]
StrategicSelectionSOLActionFileDetai_truncated.PlayOutAnim = function(self)
  if Module.SandBoxMap.Field:CheckIsStartGame() then
    return
  end
  self:PlayAnimation(self.WBP_StrategicSelection_SOL_ActionFile_Detail_out, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  self.bIsShow = false
  LuaTickController:Get():RemoveTick(self)
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 316-318.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:PlayChangeAnim]
StrategicSelectionSOLActionFileDetai_truncated.PlayChangeAnim = function(self)
  self:PlayAnimation(self.WBP_StrategicSelection_SOL_ActionFile_Detail_ChangeIn, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 320-328.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:OnAnimFinished]
StrategicSelectionSOLActionFileDetai_truncated.OnAnimFinished = function(self, anim)
  if anim == self.WBP_StrategicSelection_SOL_ActionFile_Detail_in then
    Module.SandBoxMap.Config.evtDetailInAniFinished:Invoke()
  elseif anim == self.WBP_StrategicSelection_SOL_ActionFile_Detail_out then
    self:Hide()
  end
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 330-374.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:GetCaosText]
StrategicSelectionSOLActionFileDetai_truncated.GetCaosText = function(self, text)
  local length = #tostring(text)
  local maxNum = math.min(5, math.floor(length / 30) + 1)
  local minNum = 1
  local index = math.random(minNum, maxNum)
  local list = {}
  local startIndex = 3
  local endIndex = startIndex + 18
  if length < endIndex then
    endIndex = length
  end

  local function existFunc(target)
    for key, value in pairs(list) do
      if value == target then
        return true
      end
    end
    return false
  end

  for i = 1, index do
    local count = 0
    repeat
      count = math.floor(math.random(startIndex, endIndex) / 3) * 3
    until existFunc(count) == false
    table.insert(list, count)
    startIndex = startIndex + 30
    endIndex = startIndex + 18
    if length <= startIndex or endIndex >= length - 9 then
      break
    end
  end
  local num
  local replacestr = "<dfmrichtext type=\"img\" id=\"BoldLine\"/>"
  local strLength = #replacestr
  local j = 0
  for key, value in pairs(list) do
    num = math.random(3)
    text = self:ReplaceStr(text, value + j * strLength, replacestr, num)
    j = j + 2 * num
  end
  return text
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 376-384.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:ReplaceStr]
StrategicSelectionSOLActionFileDetai_truncated.ReplaceStr = function(self, originStr, pos, replaceStr, num)
  local first = originStr:sub(1, pos)
  local second = originStr:sub(pos + 4)
  local str = ""
  for i = 1, num do
    str = str .. replaceStr .. replaceStr
  end
  return first .. str .. second
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 386-399.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:StartPrintText]
StrategicSelectionSOLActionFileDetai_truncated.StartPrintText = function(self, bLocked, text)
  bLocked = true
  if bLocked then
    self.targetPrintText = text
  else
    self.targetPrintText = text
    self.printTextLength = #tostring(text)
    self.printIndex = 0
    self.printSpeed = 5
    self.updateCount = 0
    self.startPrintText = true
  end
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 401-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:CalculatePrintIndex]
StrategicSelectionSOLActionFileDetai_truncated.CalculatePrintIndex = function(self)
  for i = 1, self.printSpeed do
    local curByte = string.byte(self.targetPrintText, self.printIndex + 1)
    if curByte == nil then
      self.printIndex = self.printTextLength
      return
    end
    local byteCount = 1
    if 0 <= curByte and curByte <= 127 then
      byteCount = 1
    elseif 192 <= curByte and curByte <= 223 then
      byteCount = 2
    elseif 224 <= curByte and curByte <= 239 then
      byteCount = 3
    elseif 240 <= curByte and curByte <= 247 then
      byteCount = 4
    end
    self.printIndex = self.printIndex + byteCount
  end
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 423-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:Update]
StrategicSelectionSOLActionFileDetai_truncated.Update = function(self, dt)
  self:UpdateDownloadInfo(dt)
  if self.bUpdateCountTime then
    local delta = 0
    if self.bUpdateOpenTime then
      self:SetUnlockTimeText(self.multiType)
    elseif self.bUpdateCloseTime then
      delta = Server.GameModeServer:GetCloseTimeInfo(self.worldEntranceCfg.entranceIdx, self.subMode)
      if 0 < delta then
        local day, hour, min, sec = TimeUtil.GetSecondsFormatDDHHMMSS(delta)
        if 0 < day then
          self:SetUnlockTime(Module.SandBoxMap.Config.Loc.CloseTimeText .. string.format(Module.SandBoxMap.Config.Loc.UnlockTimeDayText, day, hour))
        elseif 0 < hour then
          self:SetUnlockTime(Module.SandBoxMap.Config.Loc.CloseTimeText .. string.format(Module.SandBoxMap.Config.Loc.UnlockTimeHourText, hour, min))
        elseif 0 < min then
          self:SetUnlockTime(Module.SandBoxMap.Config.Loc.CloseTimeText .. string.format(Module.SandBoxMap.Config.Loc.UnlockTimeMinuteText, min, sec))
        elseif 0 < sec then
          self:SetUnlockTime(Module.SandBoxMap.Config.Loc.CloseTimeText .. string.format(Module.SandBoxMap.Config.Loc.UnlockTimeSecondText, sec))
        else
          self:_CheckLockState(self.worldEntranceCfg, self.subMode, self.multiType)
        end
      elseif delta == 0 then
        self:_CheckLockState(self.worldEntranceCfg, self.subMode, self.multiType)
      end
    end
  end
  if self.startPrintText == false then
    return
  end
  self.updateCount = self.updateCount + 1
  if self.updateCount % 3 ~= 0 then
    return
  end
  self:CalculatePrintIndex()
  if self.printIndex >= self.printTextLength then
    self.startPrintText = false
  else
    local text = string.sub(self.targetPrintText, 1, self.printIndex) .. "<dfmrichtext type=\"img\" orgsize=\"true\" id=\"BoldLine\"/>"
  end
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 476-510.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:SetRewardInfo]
StrategicSelectionSOLActionFileDetai_truncated.SetRewardInfo = function(self, bLocked, detail, itemList)
  self._bLocked = bLocked
  self._wtSOLDifficulty:SetLocked(bLocked)
  self._wtSOLValueLimit:SetLocked(bLocked)
  self._wtSOLLevelLimit:SetLocked(bLocked)
  self._wtSOLExploreTime:SetLocked(bLocked)
  if detail then
    self.detail = detail
  else
    self.detail = nil
  end
  local itemId
  if itemList and itemList ~= "" then
    local items = string.split(itemList, ",")
    itemId = tonumber(items[1])
  end
  if itemId then
    self.brickItemId = itemId
    self._wtJumpBrickBtn:Visible()
  else
    self._wtJumpBrickBtn:Collapsed()
  end
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 512-523.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:ShowDetailText]
StrategicSelectionSOLActionFileDetai_truncated.ShowDetailText = function(self)
  if self.detail then
    self:StartPrintText(self._bLocked, self.detail)
  else
  end
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 525-553.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:Refresh]
StrategicSelectionSOLActionFileDetai_truncated.Refresh = function(self, bSOLHighValue, equipPrice, exploreTime, needLevel, addMemberType, brickRateStr)
  if equipPrice == 0 then
    self._wtSOLValueLimit:SetValue(Module.SandBoxMap.Config.Loc.NoLimitText)
  elseif bSOLHighValue then
    self._wtSOLValueLimit:SetValue("<dfmrichtext type=\"img\" id=\"bindBankNote\"/>" .. tostring(equipPrice))
  else
    self._wtSOLValueLimit:SetValue("<dfmrichtext type=\"img\" id=\"bindBankNote\"/>" .. tostring(equipPrice))
  end
  if exploreTime == "" then
    self._wtSOLExploreTime:SetValue(Module.SandBoxMap.Config.Loc.NoLimitText)
  else
    self._wtSOLExploreTime:SetValue(exploreTime)
  end
  if needLevel and 0 < needLevel then
    self._wtSOLLevelLimit:SetValue(StringUtil.SequentialFormat(Module.SandBoxMap.Config.Loc.UnlockLevelText, needLevel))
  else
    self._wtSOLLevelLimit:SetValue(Module.SandBoxMap.Config.Loc.NoLimitText)
  end
  self._wtMandelBrickText:SetText(brickRateStr)
  self:RefreshMultiPersonWidget()
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 555-591.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:RefreshMultiPersonWidget]
StrategicSelectionSOLActionFileDetai_truncated.RefreshMultiPersonWidget = function(self)
  self._bShowTeamChangeTip = false
  if Server.TeamServer:IsInTeamAndMultiPerson() then
    self._wtMutilPersonCheckBox:SetIsChecked(true, false)
    self:SetMutilPersonCanClick(false)
    return
  end
  local multiPerson = Module.SandBoxMap.Field:GetSelectModeMultiPerson()
  self._MultiPersonState = multiPerson
  if multiPerson == 3 then
    self._wtMutilPersonCheckBox:SetIsChecked(true, false)
    self:SetMutilPersonCanClick(false)
  elseif multiPerson == 1 then
    self._wtMutilPersonCheckBox:SetIsChecked(false, false)
    self:SetMutilPersonCanClick(false)
  else
    local selectMultiPerson = Module.SandBoxMap.Field:GetCachedMultiType()
    if selectMultiPerson == 0 then
      if Module.SandBoxMap.Field:GetMutilPerson() then
        self._wtMutilPersonCheckBox:SetIsChecked(true, false)
        Module.SandBoxMap.Field:SetMutilPerson(true)
      else
        self._wtMutilPersonCheckBox:SetIsChecked(false, false)
        Module.SandBoxMap.Field:SetMutilPerson(false)
      end
    elseif selectMultiPerson == 1 then
      self._wtMutilPersonCheckBox:SetIsChecked(false, false)
      Module.SandBoxMap.Field:SetMutilPerson(false)
    else
      self._wtMutilPersonCheckBox:SetIsChecked(true, false)
      Module.SandBoxMap.Field:SetMutilPerson(true)
    end
    self:SetMutilPersonCanClick(true)
  end
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 593-613.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:SetMutilPersonCanClick]
StrategicSelectionSOLActionFileDetai_truncated.SetMutilPersonCanClick = function(self, bCanClick)
  if bCanClick then
    self._wtMutilPersonCheckBox:Visible()
    self._wtMutilPersonBtn:Collapsed()
  else
    local matchMode = Module.SandBoxMap.Field:GetSelectedMatchMode()
    if self._MultiPersonState == 0 or Server.GameModeServer:CheckShowMultiPersonBtn(matchMode and matchMode.match_mode_id or 0) then
      self._wtMutilPersonCheckBox:Collapsed()
      self._wtMutilPersonBtn:Visible()
    else
      self._wtMutilPersonCheckBox:Collapsed()
      self._wtMutilPersonBtn:Collapsed()
    end
    if self._wtMutilPersonCheckBox:GetIsChecked() then
      self._wtMutilPersonImage:AsyncSetImagePath(Module.SandBoxMap.Config.MutilPersonIcon.Mutil)
    else
      self._wtMutilPersonImage:AsyncSetImagePath(Module.SandBoxMap.Config.MutilPersonIcon.Single)
    end
  end
  Module.SandBoxMap.Field:SetMutilPersonCanChange(bCanClick)
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 615-616.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:RefreshLockState]
StrategicSelectionSOLActionFileDetai_truncated.RefreshLockState = function(self, bLocked)
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 618-683.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:_CheckLockState]
StrategicSelectionSOLActionFileDetai_truncated.CheckLockState = function(self, worldEntranceCfg, subMode, multiType)
  local state = Server.GameModeServer:GetTargetSubModeMultiPersonState(worldEntranceCfg.EntranceIdx, subMode)
  if state == 0 then
    if Module.SandBoxMap.Field:GetCachedMultiType() == 1 then
      multiType = 1
    else
      multiType = 3
    end
  else
    multiType = Server.GameModeServer:SetDefaultMultiPersonState(worldEntranceCfg.EntranceIdx, subMode, multiType)
  end
  self.multiType = multiType
  self.worldEntranceCfg = worldEntranceCfg
  self.subMode = subMode
  self.bUpdateCountTime = false
  self.bUpdateOpenTime = false
  self.bUpdateCloseTime = false
  local bLocked = SandBoxMapUtil.CheckTargetModeIsLocked(worldEntranceCfg, subMode, multiType)
  self._bLocked = bLocked
  if bLocked then
    self._wtConfirmBtn:Collapsed()
    self._wtUnlockTipPanel:Visible()
    self._wtDownloadRoot:Collapsed()
    local level = SandBoxMapUtil.GetTargetPointUnlockLevel(worldEntranceCfg, subMode, multiType)
    local lockReason = SandBoxMapUtil.GetTargetPointLockReason(worldEntranceCfg, subMode, multiType)
    if lockReason == MapBoardLockReason.MapLockByLevel then
      self._wtUnlockTipText:SetText(string.format(Module.SandBoxMap.Config.Loc.UnlockLevelTip, level))
    elseif lockReason == MapBoardLockReason.MapLockByOpenTime then
      self._wtUnlockTipText:SetText(Module.SandBoxMap.Config.Loc.MapNotInOpenTime)
      self:SetUnlockTimeText(multiType)
      self.bUpdateOpenTime = true
    else
      self._wtUnlockTipText:SetText(Module.SandBoxMap.Config.Loc.MapNotOpen)
    end
  else
    self:SetMutilPersonCanClick(Module.SandBoxMap.Field:GetMutilPersonCanChange())
    self:RefreshMultiPersonWidget()
    if Server.GameModeServer:CheckNeedUpdateCloseTime(self.worldEntranceCfg.EntranceIdx, self.subMode, multiType) then
      self.bUpdateCloseTime = true
    end
    self:_CheckShowDownloadInfo()
    if self.needDownlaod == true or worldEntranceCfg.GameRuleType == MatchGameRule.SafehouseGameRule then
      self._wtUnlockTipPanel:Collapsed()
      self._wtConfirmBtn:Collapsed()
    else
      self._wtConfirmBtn:Visible()
      self._wtUnlockTipPanel:Collapsed()
    end
  end
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 685-687.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:SetUnlockTime]
StrategicSelectionSOLActionFileDetai_truncated.SetUnlockTime = function(self, time)
  self._wtUnlockTipText:SetText(time)
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 689-692.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:SetLockState]
StrategicSelectionSOLActionFileDetai_truncated.SetLockState = function(self, bLocked)
  self:SetCPPValue("IsLock", bLocked)
  self:SetType()
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 694-731.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:_CheckShowDownloadInfo]
StrategicSelectionSOLActionFileDetai_truncated.CheckShowDownloadInfo = function(self)
  self.needDownlaod = false
  local matchMod = Module.SandBoxMap.Field:GetSelectedMatchMode()
  if Module.ExpansionPackCoordinator:IsSupportLitePackage() and matchMod ~= nil then
    local mapid = matchMod.map_id
    local moduleName = Module.ExpansionPackCoordinator:GetModuleNameByMapId(tostring(mapid))
    local bDownloaded = Module.ExpansionPackCoordinator:GetModuleStateByModuleName(moduleName) == 1
    if bDownloaded == false then
      self.needDownlaod = true
      self.ModuleKey = moduleName
      self.bNeedUpdateDownload = true
      self:RefreshDownloadState()
    else
      self.ModuleKey = nil
      self.bNeedUpdateDownload = false
      Module.SandBoxMap.Config.evtMapDownloadState:Invoke(Module.SandBoxMap.Config.EDownloadState.Finished)
    end
  end
  if self.needDownlaod == true then
    self._wtDownloadRoot:Visible()
  else
    self._wtDownloadRoot:Collapsed()
  end
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 733-753.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:OnDownloadBtnClick]
StrategicSelectionSOLActionFileDetai_truncated.OnDownloadBtnClick = function(self)
  local bDownloaded = Module.ExpansionPackCoordinator:GetModuleStateByModuleName(self.ModuleKey) == 1
  if bDownloaded == true then
    self.bNeedUpdateDownload = false
    self._wtDownloadRoot:Collapsed()
    return
  end
  local isDownloading = Module.ExpansionPackCoordinator:IsDownloadingByModuleName(self.ModuleKey)
  if isDownloading == true then
    Module.ExpansionPackCoordinator:PauseByModuleName(self.ModuleKey)
    LogAnalysisTool.DoSendLiteDownloadEventPC(self.ModuleKey, 2, 2)
  else
    Module.ExpansionPackCoordinator:DownloadByModuleName(self.ModuleKey)
    LogAnalysisTool.DoSendLiteDownloadEventPC(self.ModuleKey, 1, 2)
  end
  self:RefreshDownloadState()
  Module.SandBoxMap.Config.evtMapDownloadStateMaybeChanged:Invoke()
  Module.SandBoxMap.Config.evtMapDownloadState:Invoke(Module.SandBoxMap.Config.EDownloadState.Start)
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 755-761.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:UpdateDownloadInfo]
StrategicSelectionSOLActionFileDetai_truncated.UpdateDownloadInfo = function(self, dt)
  if self.bNeedUpdateDownload == false then
    return
  end
  self:RefreshDownloadState()
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 763-798.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:RefreshDownloadState]
StrategicSelectionSOLActionFileDetai_truncated.RefreshDownloadState = function(self)
  if self.ModuleKey == nil then
    self.bNeedUpdateDownload = false
    Module.SandBoxMap.Config.evtMapDownloadState:Invoke(Module.SandBoxMap.Config.EDownloadState.Finished)
    return
  end
  local bDownloaded = Module.ExpansionPackCoordinator:GetModuleStateByModuleName(self.ModuleKey) == 1
  if bDownloaded == true then
    self.bNeedUpdateDownload = false
    self._wtDownloadRoot:Collapsed()
    self:_CheckLockState(self.worldEntranceCfg, self.subMode, self.multiType)
    Module.SandBoxMap.Config.evtMapDownloadState:Invoke(Module.SandBoxMap.Config.EDownloadState.Finished)
    return
  end
  local isDownloading = Module.ExpansionPackCoordinator:IsDownloadingByModuleName(self.ModuleKey)
  local isWaiting = Module.ExpansionPackCoordinator:IsWaitingByModuleName(self.ModuleKey)
  if isDownloading then
    self._wtDownloadRoot:SetCppValue("Type", 1)
    self._wtDownloadRoot:Set_Type()
    Module.SandBoxMap.Config.evtMapDownloadState:Invoke(Module.SandBoxMap.Config.EDownloadState.Downloading)
  elseif isWaiting then
    self._wtDownloadRoot:SetCppValue("Type", 2)
    self._wtDownloadRoot:Set_Type()
    Module.SandBoxMap.Config.evtMapDownloadState:Invoke(Module.SandBoxMap.Config.EDownloadState.Waiting)
  else
    self._wtDownloadRoot:SetCppValue("Type", 0)
    self._wtDownloadRoot:Set_Type()
    Module.SandBoxMap.Config.evtMapDownloadState:Invoke(Module.SandBoxMap.Config.EDownloadState.None)
  end
  local downloadInfo = Module.ExpansionPackCoordinator:GetDownloadProgressInfoByModuleName(self.ModuleKey)
  self._wtDownloadProgressBar:SetPercent(downloadInfo.PercentValue / 100)
  self._wtDownloadInfo:SetText(downloadInfo.FormatTotal2SubSize)
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 800-844.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:OnConfirmConversation]
StrategicSelectionSOLActionFileDetai_truncated.OnConfirmConversation = function(self)
  local _data = Server.SettlementServer:GetSOLData()
  local _solTimestamp = _data and _data:Timestamp()
  if Server.SettlementServer:GetSettlementMatchInfo() == nil or _solTimestamp == nil or os.time() - _solTimestamp > 300 then
    if self._isHighValue == true then
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(6, 6)
    else
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(6, 5)
    end
    return
  end
  local mapId = SandBoxMapField:GetSelectedMatchMode().map_id
  local prevMapId = Server.SettlementServer:GetSettlementMatchInfo().map_id
  local timePassed = os.time() - _solTimestamp
  if timePassed < 300 and mapId == prevMapId then
    Module.SandBoxMap.Config.evtConversationInsert:Invoke(6, 1)
  elseif timePassed < 300 then
    if string.sub(tostring(mapId), 1, 2) == string.sub(tostring(prevMapId), 1, 2) then
      if string.sub(tostring(mapId), 3, 4) > string.sub(tostring(prevMapId), 3, 4) then
        Module.SandBoxMap.Config.evtConversationInsert:Invoke(6, 2)
      else
        Module.SandBoxMap.Config.evtConversationInsert:Invoke(6, 3)
      end
    else
      Module.SandBoxMap.Config.evtConversationInsert:Invoke(6, 4)
    end
  end
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 846-866.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:SetUnlockTimeText]
StrategicSelectionSOLActionFileDetai_truncated.SetUnlockTimeText = function(self, multiType)
  local delta = Server.GameModeServer:GetUnlockTimeInfo(self.worldEntranceCfg.entranceIdx, self.subMode, multiType)
  if 0 < delta then
    local day, hour, min, sec = TimeUtil.GetSecondsFormatDDHHMMSS(delta)
    if 0 < day then
      self:SetUnlockTime(string.format(Module.SandBoxMap.Config.Loc.UnlockTimeDayText, day, hour))
    elseif 0 < hour then
      self:SetUnlockTime(string.format(Module.SandBoxMap.Config.Loc.UnlockTimeHourText, hour))
    elseif 0 < min then
      self:SetUnlockTime(string.format(Module.SandBoxMap.Config.Loc.UnlockTimeMinuteText, min))
    elseif 0 < sec then
      self:SetUnlockTime(string.format(Module.SandBoxMap.Config.Loc.UnlockTimeSecondText, sec))
      self.bUpdateCountTime = true
      self.bUpdateOpenTime = true
    else
      self:_CheckLockState(self.worldEntranceCfg, self.subMode)
    end
  elseif delta == 0 then
    self:_CheckLockState(self.worldEntranceCfg, self.subMode)
  end
end

-- Original source @StrategicSelectionSOLActionFileDetail.lua, lines 868-872.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SandBoxMapModule.UI.SOL.StrategicSelectionSOLActionFileDetai<truncated>][string:OnMapBoardInfoUpdated]
StrategicSelectionSOLActionFileDetai_truncated.OnMapBoardInfoUpdated = function(self)
  loginfo("StrategicSelectionSOLActionFileDetail:OnMapBoardInfoUpdated()")
  self:_CheckLockState(self.worldEntranceCfg, self.subMode, self.multiType)
end

return StrategicSelectionSOLActionFileDetai_truncated
