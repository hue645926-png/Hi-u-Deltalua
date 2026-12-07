-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyCardDisplay
-- Debug sources: @AssemblyCardDisplay.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblyCardDisplay = {}

-- Original source @AssemblyCardDisplay.lua, lines 13-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyCardDisplay][string:Ctor]
AssemblyCardDisplay.Ctor = function(self)
  loginfo("AssemblyCardDisplay:Ctor")
  self._wtCardDisplayBox = self:Wnd("DFHorizontalBox_0", UIWidgetBase)
  self._displayItemInstIdList = {}
  Module.CommonBar:RegStackUIHideBar(self)
end

-- Original source @AssemblyCardDisplay.lua, lines 21-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyCardDisplay][string:OnInitExtraData]
AssemblyCardDisplay.OnInitExtraData = function(self, cardInfos, IndextoFashionSuitTable, needWaitGameplayConfig)
  loginfo("AssemblyCardDisplay:OnInitExtraData", needWaitGameplayConfig)
  self._cardInfos = cardInfos
  self._needWaitGameplayConfig = needWaitGameplayConfig
  logtable(self._cardInfos, true)
  self._IndextoFashionSuitTable = IndextoFashionSuitTable
end

-- Original source @AssemblyCardDisplay.lua, lines 30-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyCardDisplay][string:OnShow]
AssemblyCardDisplay.OnShow = function(self)
  loginfo("AssemblyCardDisplay:OnShow()")
  Server.ArmedForceServer.Events.evtAssemblyCardDisplayOnShow:Invoke()
end

-- Original source @AssemblyCardDisplay.lua, lines 36-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyCardDisplay][string:OnOpen]
AssemblyCardDisplay.OnOpen = function(self)
  loginfo("AssemblyCardDisplay:OnOpen")
  local heroCardComps = {}
  Facade.UIManager:RemoveSubUIByParent(self, self._wtCardDisplayBox)
  self._displayItemInstIdList = {}
  for k, v in pairs(self._cardInfos or {}) do
    local weakInst, instId = Facade.UIManager:AddSubUI(self, UIName2ID.HeroBussinessCard, self._wtCardDisplayBox, k, false)
    local uiInst = getfromweak(weakInst)
    if uiInst then
      uiInst:SetCppValue("TypeSize", 0)
      uiInst:SetCppValue("Type", 0)
      uiInst:SetType(0)
      uiInst:Settypesize(0)
      table.insert(self._displayItemInstIdList, instId)
      uiInst:SetCardInfoByAccessories2(v.accessories, v.hero_id)
      uiInst:SetPlayerName(v.nick_name)
      if IsConsole() then
        uiInst:SetPlayerNameFocusable(false)
      end
      if IsPS5Family() then
        local playerNickName = v.nick_name
        if v.plat_id == PlatIDType.Plat_Playstation then
          local playerOnlineId = self:GetPS5OnlineIdByOpenId(v.player_id)
          if playerOnlineId ~= nil then
            playerNickName = playerOnlineId
          end
        end
        uiInst:SetPlayerName(playerNickName)
      end
      if IsConsole() and uiInst.SetPlayerPlatformIDType then
        logerror("AssemblyCardDisplay:OnOpen", v.is_bot, v.plat_id)
        uiInst:SetPlayerPlatformIDType(v.plat_id, v.is_bot)
        if not Server.AccountServer:IsCrossPlat() then
          logerror("[kaseili] wait,Why nil?", Server.RoleInfoServer:IsCrossPlayDisabled())
          uiInst:SetPlayerPlatformIDType(nil)
        end
      end
      uiInst:UpdateTitleInfo(nil, v.title, v.rank_title_adcode, v.rank_title_rank_no, v.roll_battle_pass_level)
      uiInst:SetHonorMark(v.honor_mark)
      table.insert(heroCardComps, uiInst)
    end
  end
  HeroCommonCardBase.DynamicBindBinkMediaPlayers(heroCardComps)
  if self._needWaitGameplayConfig then
    self:AddLuaEvent(Server.MatchServer.Events.evtGameplayConfigLoaded, self._OnGameplayConfigLoaded, self)
  else
    Facade.ProtoManager:AddNtfListener("CSPlayerJoinMatchNtf", self._OnPlayerJoinMatch, self)
  end
end

-- Original source @AssemblyCardDisplay.lua, lines 111-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyCardDisplay][string:OnClose]
AssemblyCardDisplay.OnClose = function(self)
  loginfo("AssemblyCardDisplay:OnClose")
  Facade.ProtoManager:RemoveAllNtfListenerByCaller(self)
  self:RemoveAllLuaEvent()
  Facade.UIManager:ClearSubUIByParent(self, self._wtCardDisplayBox)
  local matchModeInfo = Server.MatchServer:GetMatchModeInfo()
  local transitionTime = 0
  if matchModeInfo and matchModeInfo.game_mode == MatchGameMode.TDMGameMode then
    transitionTime = 5
  else
    transitionTime = 3
  end
  if Server.MatchServer:GetIsFromRoom() or matchModeInfo and matchModeInfo.game_mode == MatchGameMode.TDMGameMode or Server.MatchServer:IsSeamlessTravelEnabled() or IsHD() then
    Facade.UIManager:CommitTransition(true, 1, transitionTime, ETransitionChangeReason.ProtoWaiting)
    Facade.UIManager:SetIsJumpRollbackTransition(true)
  end
end

-- Original source @AssemblyCardDisplay.lua, lines 130-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyCardDisplay][string:_OnGameplayConfigLoaded]
AssemblyCardDisplay.OnGameplayConfigLoaded = function(self)
  loginfo("AssemblyCardDisplay:_OnGameplayConfigLoaded")
  self:_CloseSelf()
end

-- Original source @AssemblyCardDisplay.lua, lines 135-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyCardDisplay][string:_OnPlayerJoinMatch]
AssemblyCardDisplay.OnPlayerJoinMatch = function(self)
  loginfo("AssemblyCardDisplay:_OnPlayerJoinMatch")
  self:_CloseSelf()
end

-- Original source @AssemblyCardDisplay.lua, lines 140-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyCardDisplay][string:_CloseSelf]
AssemblyCardDisplay.CloseSelf = function(self)
  loginfo("AssemblyCardDisplay:_CloseSelf")
  Facade.UIManager:CloseUI(self)
end

-- Original source @AssemblyCardDisplay.lua, lines 146-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ArmedForceModule.UI.SquadPick.AssemblyCardDisplay][string:GetPS5OnlineIdByOpenId]
AssemblyCardDisplay.GetPS5OnlineIdByOpenId = function(self, openId)
  if IsPS5Family() then
    local UDFMOnlineIdentityManager = import("DFMOnlineIdentityManager")
    local DFMOnlineIdentityManager = UDFMOnlineIdentityManager.Get(GetGameInstance())
    if DFMOnlineIdentityManager then
      local PS5OnlineId = DFMOnlineIdentityManager:GetPlayerPlatformIdByOpenId(openId)
      if not string.isempty(PS5OnlineId) then
        return PS5OnlineId
      end
    end
  end
  return nil
end

return AssemblyCardDisplay
