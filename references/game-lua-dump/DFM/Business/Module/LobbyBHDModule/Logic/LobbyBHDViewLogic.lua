-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDViewLogic
-- Debug sources: @LobbyBHDViewLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LobbyBHDViewLogic = {}

-- Original source @LobbyBHDViewLogic.lua, lines 9-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDViewLogic][string:BatchShowMainAndTeamPanel]
LobbyBHDViewLogic.BatchShowMainAndTeamPanel = function()
  local curMainPanelHandle = Module.LobbyBHD.Field:GetMainPanelHandle()
  local curChapterTeamHandle = Module.LobbyBHD.Field:GetTeamPanelHandle()
  if curMainPanelHandle then
    LobbyBHDViewLogic.CloseMainPanelProcess()
  end
  if curChapterTeamHandle then
    LobbyBHDViewLogic.CloseTeamPanelProcess()
  end
  local UICacheList = {
    [1] = UIUtil.CreateCacheInfo(UIName2ID.LobbyBHDMainPanel),
    [2] = UIUtil.CreateCacheInfo(UIName2ID.LobbyBHDTeamPanel)
  }
  Facade.UIManager:BatchShowStackUI(UICacheList, true, function(uiInsList)
    for _, uiIns in pairs(uiInsList) do
      if uiIns.UINavID == UIName2ID.LobbyBHDMainPanel then
        Module.LobbyBHD.Field:SetMainPanelIns(uiIns)
      elseif uiIns.UINavID == UIName2ID.LobbyBHDTeamPanel then
        Module.LobbyBHD.Field:SetTeamPanelIns(uiIns)
      end
    end
  end)
  loginfo("LobbyBHDViewLogic.BatchShowMainAndTeamPanel")
end

-- Original source @LobbyBHDViewLogic.lua, lines 34-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDViewLogic][string:BatchShowMainAndChapterPanel]
LobbyBHDViewLogic.BatchShowMainAndChapterPanel = function()
  local curMainPanelHandle = Module.LobbyBHD.Field:GetMainPanelHandle()
  local curChapterChapterHandle = Module.LobbyBHD.Field:GetChapterPanelHandle()
  if curMainPanelHandle then
    LobbyBHDViewLogic.CloseMainPanelProcess()
  end
  if curChapterChapterHandle then
    LobbyBHDViewLogic.CloseChapterPanelProcess()
  end
  local UICacheList = {
    [1] = UIUtil.CreateCacheInfo(UIName2ID.LobbyBHDMainPanel),
    [2] = UIUtil.CreateCacheInfo(UIName2ID.LobbyBHDChapterPanel)
  }
  Facade.UIManager:BatchShowStackUI(UICacheList, true, function(uiInsList)
    for _, uiIns in pairs(uiInsList) do
      if uiIns.UINavID == UIName2ID.LobbyBHDMainPanel then
        Module.LobbyBHD.Field:SetMainPanelIns(uiIns)
      elseif uiIns.UINavID == UIName2ID.LobbyBHDChapterPanel then
        Module.LobbyBHD.Field:SetChapterPanelIns(uiIns)
      end
    end
  end)
  loginfo("LobbyBHDViewLogic.BatchShowMainAndTeamPanel")
end

-- Original source @LobbyBHDViewLogic.lua, lines 59-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDViewLogic][string:ShowTeamPanel]
LobbyBHDViewLogic.ShowTeamPanel = function()
  local teamPanelHandle = Facade.UIManager:AsyncShowUI(UIName2ID.LobbyBHDTeamPanel)
  Module.LobbyBHD.Field:SetTeamPanelHandle(teamPanelHandle)
  loginfo("LobbyBHDViewLogic.ShowTeamPanel")
end

-- Original source @LobbyBHDViewLogic.lua, lines 65-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDViewLogic][string:ShowChooseMapPanel]
LobbyBHDViewLogic.ShowChooseMapPanel = function(fCallback, ...)
  local curChapterPanelHandle = Module.LobbyBHD.Field:GetChapterPanelHandle()
  if curChapterPanelHandle then
    Module.LobbyBHD.Field:SetChapterPanelHandle(nil)
    Facade.UIManager:CloseUIByHandle(curChapterPanelHandle)
  end
  local chapterPanelHandle = Facade.UIManager:AsyncShowUI(UIName2ID.LobbyBHDChapterPanel, fCallback, nil, ...)
  Module.LobbyBHD.Field:SetChapterPanelHandle(chapterPanelHandle)
end

-- Original source @LobbyBHDViewLogic.lua, lines 75-83.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDViewLogic][string:ShowChatPanel]
LobbyBHDViewLogic.ShowChatPanel = function(fCallback, ...)
  local curPanelHandle = Module.LobbyBHD.Field:GetChatPanelHandle()
  if curPanelHandle then
    Module.LobbyBHD.Field:SetChatPanelHandle(nil)
    Facade.UIManager:CloseUIByHandle(curPanelHandle)
  end
  local chatPanelHandle = Facade.UIManager:AsyncShowUI(UIName2ID.LobbyBHDChatPanel, fCallback, nil, ...)
  Module.LobbyBHD.Field:SetChatPanelHandle(chatPanelHandle)
end

-- Original source @LobbyBHDViewLogic.lua, lines 85-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDViewLogic][string:JumpToMainPanel]
LobbyBHDViewLogic.JumpToMainPanel = function()
  if Facade.UIManager:GetStackUICount() > 1 then
    Facade.UIManager:PopAllUI(false, false, MapPopAllUIReason2Str.BackActionToBHDHUD)
  end
end

-- Original source @LobbyBHDViewLogic.lua, lines 91-99.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDViewLogic][string:ShowMainPanelProcess]
LobbyBHDViewLogic.ShowMainPanelProcess = function(fCallback)
  local curMainPanelHandle = Module.LobbyBHD.Field:GetMainPanelHandle()
  if curMainPanelHandle then
    Module.LobbyBHD.Field:SetMainPanelHandle(nil)
    Facade.UIManager:CloseUIByHandle(curMainPanelHandle)
  end
  local mainPanelHandle = Facade.UIManager:AsyncShowUI(UIName2ID.LobbyBHDMainPanel, fCallback)
  Module.LobbyBHD.Field:SetMainPanelHandle(mainPanelHandle)
end

-- Original source @LobbyBHDViewLogic.lua, lines 102-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDViewLogic][string:ShowLobbyBHDJoinTip]
LobbyBHDViewLogic.ShowLobbyBHDJoinTip = function(fLoadedCallback)
  LobbyBHDViewLogic.CloseLobbyBHDJoinTip()
  local handle = Facade.UIManager:AsyncShowUI(UIName2ID.LobbyBHDJoinTipsHD, fLoadedCallback)
  Module.LobbyBHD.Field:SetBHDJoinTipHandle(handle)
end

-- Original source @LobbyBHDViewLogic.lua, lines 109-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDViewLogic][string:ShowLobbyBHDMatchTip]
LobbyBHDViewLogic.ShowLobbyBHDMatchTip = function(fLoadedCallback)
  loginfo("[BHDGameController - 开始Match动画] LobbyBHDViewLogic.ShowLobbyBHDMatchTip")
  local curMainPanelHandle = Module.LobbyBHD.Field:GetBHDMatchTipHandle()
  if curMainPanelHandle then
    local curUIIns = curMainPanelHandle:GetUIIns()
    if not hasdestroy(curUIIns) then
      if not curUIIns:IsInShowState() then
        loginfo("[BHDGameController - 开始Match动画] 动画未显示，显示动画")
        curUIIns:Show()
      else
        loginfo("[BHDGameController - 开始Match动画] 动画已显示")
      end
      if fLoadedCallback then
        fLoadedCallback(curUIIns)
      end
      return
    end
  end
  local handle = Facade.UIManager:AsyncShowUI(UIName2ID.LobbyBHDMatchTipsHD, fLoadedCallback)
  Module.LobbyBHD.Field:SetBHDMatchTipHandle(handle)
end

-- Original source @LobbyBHDViewLogic.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDViewLogic][string:ShowRewardPanel]
LobbyBHDViewLogic.ShowRewardPanel = function(fLoadedCallback)
  Facade.UIManager:AsyncShowUI(UIName2ID.LobbyBHDRewardPopWindow, fLoadedCallback)
end

-- Original source @LobbyBHDViewLogic.lua, lines 135-142.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDViewLogic][string:CloseLobbyBHDMatchTip]
LobbyBHDViewLogic.CloseLobbyBHDMatchTip = function()
  local curMainPanelHandle = Module.LobbyBHD.Field:GetBHDMatchTipHandle()
  if curMainPanelHandle then
    loginfo("[BHDGameController - 结束Match动画] LobbyBHDViewLogic.CloseLobbyBHDMatchTip")
    Module.LobbyBHD.Field:SetBHDMatchTipHandle(nil)
    Facade.UIManager:CloseUIByHandle(curMainPanelHandle)
  end
end

-- Original source @LobbyBHDViewLogic.lua, lines 144-162.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDViewLogic][string:CloseLobbyBHDJoinTip]
LobbyBHDViewLogic.CloseLobbyBHDJoinTip = function()
  local curMainPanelHandle = Module.LobbyBHD.Field:GetBHDJoinTipHandle()
  if curMainPanelHandle then
    Module.LobbyBHD.Field:SetBHDJoinTipHandle(nil)
    Facade.UIManager:CloseUIByHandle(curMainPanelHandle)
    if IsHD() then
      local bhdMainPanelHandle = Module.LobbyBHD.Field:GetMainPanelHandle()
      if bhdMainPanelHandle then
        local bhdMainPanelIns = bhdMainPanelHandle:GetUIIns()
        if bhdMainPanelIns and bhdMainPanelIns.RestoreNavigationFocus then
          bhdMainPanelIns:RestoreNavigationFocus()
        end
      end
    end
  end
end

-- Original source @LobbyBHDViewLogic.lua, lines 164-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDViewLogic][string:CloseMainPanelProcess]
LobbyBHDViewLogic.CloseMainPanelProcess = function()
  local curMainPanelHandle = Module.LobbyBHD.Field:GetMainPanelHandle()
  if curMainPanelHandle then
    Module.LobbyBHD.Field:SetMainPanelHandle(nil)
    Facade.UIManager:CloseUIByHandle(curMainPanelHandle)
  end
  local mainPanelIns = Module.LobbyBHD.Field:GetMainPanelIns()
  if mainPanelIns then
    Module.LobbyBHD.Field:SetMainPanelIns(nil)
    Facade.UIManager:CloseUI(mainPanelIns)
  end
end

-- Original source @LobbyBHDViewLogic.lua, lines 178-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDViewLogic][string:CloseTeamPanelProcess]
LobbyBHDViewLogic.CloseTeamPanelProcess = function()
  local curTeamPanelHandle = Module.LobbyBHD.Field:GetTeamPanelHandle()
  if curTeamPanelHandle then
    Module.LobbyBHD.Field:SetTeamPanelHandle(nil)
    Facade.UIManager:CloseUIByHandle(curTeamPanelHandle)
  end
  local teamPanelIns = Module.LobbyBHD.Field:GetTeamPanelIns()
  if teamPanelIns then
    Module.LobbyBHD.Field:SetTeamPanelIns(nil)
    Facade.UIManager:CloseUI(teamPanelIns)
  end
end

-- Original source @LobbyBHDViewLogic.lua, lines 192-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDViewLogic][string:CloseChatPanel]
LobbyBHDViewLogic.CloseChatPanel = function()
  local curPanelHandle = Module.LobbyBHD.Field:GetChatPanelHandle()
  if curPanelHandle then
    Module.LobbyBHD.Field:SetChatPanelHandle(nil)
    Facade.UIManager:CloseUIByHandle(curPanelHandle)
  end
end

-- Original source @LobbyBHDViewLogic.lua, lines 200-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LobbyBHDModule.Logic.LobbyBHDViewLogic][string:CloseChapterPanelProcess]
LobbyBHDViewLogic.CloseChapterPanelProcess = function()
  local curChapterPanelHandle = Module.LobbyBHD.Field:GetChapterPanelHandle()
  if curChapterPanelHandle then
    Module.LobbyBHD.Field:SetChapterPanelHandle(nil)
    Facade.UIManager:CloseUIByHandle(curChapterPanelHandle)
  end
  local chapterPanelIns = Module.LobbyBHD.Field:GetChapterPanelInst()
  if chapterPanelIns then
    Module.LobbyBHD.Field:SetChapterPanelIns(nil)
    Facade.UIManager:CloseUI(chapterPanelIns)
  end
end

return LobbyBHDViewLogic
