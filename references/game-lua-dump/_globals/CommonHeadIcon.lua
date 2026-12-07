-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @CommonHeadIcon.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonHeadIcon = {}

-- Original source @CommonHeadIcon.lua, lines 18-26.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:Ctor]
CommonHeadIcon.CommonHeadIcon_Ctor = function(self)
  loginfo("CommonHeadIcon:Ctor")
  self._wtBtn = self:Wnd("DFMButton_6", UIButton)
  self._wtLevel = self:Wnd("TextBlock_65", UITextBlock)
  self._wtLevelBord = self:Wnd("TextBlock_LvBord", UITextBlock)
  self._playerImage = self:Wnd("Image_532", UIImage)
  self._canClick = false
  self._playerInfo = {}
end

-- Original source @CommonHeadIcon.lua, lines 28-30.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:SetFocusable]
CommonHeadIcon.CommonHeadIcon_SetFocusable = function(self, focusable)
  self._wtBtn:SetCppValue("IsFocusable", focusable)
end

-- Original source @CommonHeadIcon.lua, lines 40-73.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:InitPortrait]
CommonHeadIcon.CommonHeadIcon_InitPortrait = function(self, info, iconType, btnTbl, friendSource, teamSource, btn, reportStr)
  self._reportStr = setdefault(reportStr, "")
  if self.handle and self._playerInfo.player_id ~= info.player_id then
    Facade.UIManager:CloseUIByHandle(self.handle)
  end
  self._btnTbl = btnTbl
  self._playerInfo = info
  self._iconType = iconType
  self._friendSource = friendSource
  self._teamSource = teamSource
  if self._iconType == HeadIconType.HeadNore then
  end
  self:_RefreshIconImage(info.pic_url)
  self:_RefreshIconLevel(info.level)
  local clickBtn = btn or self._wtBtn
  clickBtn:RemoveEvent("OnClicked")
  clickBtn:Event("OnClicked", self._ButtonOnClick, self)
  self:RemoveAllLuaEvent()
  if self._playerInfo.player_id == 0 or self._playerInfo.player_id == Server.AccountServer:GetPlayerId() then
    self:AddLuaEvent(Server.AccountServer.Events.evtPlayerHeadIconChange, self._OnPlayerHeadIconChange, self)
    local isSol = Facade.GameFlowManager:CheckMainFlowSOL(Facade.GameFlowManager:GetCurrentGameFlow())
    if isSol then
      self:AddLuaEvent(Server.RoleInfoServer.Events.evtSeasonLevelUpdate, self._RefreshIconLevel, self)
    else
      self:AddLuaEvent(Server.RoleInfoServer.Events.evtAccountLevelUpdate, self._RefreshIconLevel, self)
    end
  end
end

-- Original source @CommonHeadIcon.lua, lines 75-94.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:_RefreshIconLevel]
CommonHeadIcon.CommonHeadIcon_RefreshIconLevel = function(self, level, preLevel)
  if level and not self.hideAllLevel then
    if self._wtLevel then
      self._wtLevel:SetText(level)
    end
    if self._wtLevelBord then
      self._wtLevelBord:SetText(level)
    end
    if self.Type == 0 then
      if self._wtLevel then
        self._wtLevel:Visible()
      end
      if self._wtLevelBord then
        self._wtLevelBord:Collapsed()
      end
    else
      if self._wtLevelBord then
        self._wtLevelBord:Visible()
      end
      if self._wtLevel then
        self._wtLevel:Collapsed()
      end
    end
  else
    if self._wtLevel then
      self._wtLevel:Collapsed()
    end
    if self._wtLevelBord then
      self._wtLevelBord:Collapsed()
    end
  end
end

-- Original source @CommonHeadIcon.lua, lines 96-98.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:CollapsedLevel]
CommonHeadIcon.CommonHeadIcon_CollapsedLevel = function(self)
  self:CollapsedAllLevel()
end

-- Original source @CommonHeadIcon.lua, lines 100-108.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:CollapsedAllLevel]
CommonHeadIcon.CommonHeadIcon_CollapsedAllLevel = function(self)
  self.hideAllLevel = true
  if self._wtLevel then
    self._wtLevel:Collapsed()
  end
  if self._wtLevelBord then
    self._wtLevelBord:Collapsed()
  end
end

-- Original source @CommonHeadIcon.lua, lines 110-115.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:_OnPlayerHeadIconChange]
CommonHeadIcon.CommonHeadIcon_OnPlayerHeadIconChange = function(self, url)
  logwarning("_OnPlayerHeadIconChange", "url", url, "playerId", self._playerInfo and self._playerInfo.player_id)
  if self._playerInfo and self._playerInfo.player_id == Server.AccountServer:GetPlayerId() then
    self:_RefreshIconImage(url)
  end
end

-- Original source @CommonHeadIcon.lua, lines 117-119.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:SetParentBtn]
CommonHeadIcon.CommonHeadIcon_SetParentBtn = function(self, btn)
  self._parentBtn = btn
end

-- Original source @CommonHeadIcon.lua, lines 121-122.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:OnOpen]
CommonHeadIcon.CommonHeadIcon_OnOpen = function(self)
end

-- Original source @CommonHeadIcon.lua, lines 124-128.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:OnHide]
CommonHeadIcon.CommonHeadIcon_OnHide = function(self)
  if self.handle then
    Facade.UIManager:CloseUIByHandle(self.handle)
  end
end

-- Original source @CommonHeadIcon.lua, lines 130-138.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:OnClose]
CommonHeadIcon.CommonHeadIcon_OnClose = function(self)
  self:RemoveAllLuaEvent()
  if self.handle then
    Facade.UIManager:CloseUIByHandle(self.handle)
  end
  if self._friendListHandle then
    Facade.UIManager:CloseUIByHandle(self._friendListHandle)
  end
end

-- Original source @CommonHeadIcon.lua, lines 146-177.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:_RefreshIconImage]
CommonHeadIcon.CommonHeadIcon_RefreshIconImage = function(self, url)
  if IsConsole() then
    if self._playerInfo.bIsPlatformOnlyFriend then
      self:SetHeadImageByPath(Module.Friend:GetPlatformIconPath(self._playerInfo.plat, false, true))
      if self._playerInfo.plat == PlatIDType.Plat_Playstation then
        self._playerImage.Slot:SetOffsets(FMargin(10, 10, 10, 10))
      end
      return
    else
      self._playerImage.usingImagePath = nil
    end
  end
  self._playerInfo.pic_url = url
  if url and url ~= "" and url ~= 0 then
    self._iconImage = headIconTbl[url]
    if self._iconImage then
      self:SetHeadImageByPath(self._iconImage.ResourceName)
    else
      local callback = CreateCallBack(self.SetHeadUrl, self)
      Module.Social:SetProfileFromUrl(url, callback, true, true)
    end
  else
    self:Set_Brush_NorePic()
  end
end

-- Original source @CommonHeadIcon.lua, lines 179-189.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:SetHeadUrl]
CommonHeadIcon.CommonHeadIcon_SetHeadUrl = function(self, profileImg, url)
  if profileImg == nil then
    self:Set_Brush_NorePic()
    return
  end
  if url ~= self._playerInfo.pic_url then
    return
  end
  self:SetHeadImageByProfile(profileImg)
end

-- Original source @CommonHeadIcon.lua, lines 192-196.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:SetHeadImageByPath]
CommonHeadIcon.CommonHeadIcon_SetHeadImageByPath = function(self, imagePath)
  self._playerImage:AsyncSetImagePath(imagePath, false)
end

-- Original source @CommonHeadIcon.lua, lines 198-205.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:SetHeadImageByUrl]
CommonHeadIcon.CommonHeadIcon_SetHeadImageByUrl = function(self, url)
  if url and url ~= "" then
    local callback = CreateCallBack(self.SetHeadImageByProfile, self)
    Module.Social:SetProfileFromUrl(url, callback, true)
  else
    self:Set_Brush_NorePic()
  end
end

-- Original source @CommonHeadIcon.lua, lines 207-213.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:SetHeadImageByProfile]
CommonHeadIcon.CommonHeadIcon_SetHeadImageByProfile = function(self, profileImg)
  if not ResConvertUtil.IsEmptyImage(profileImg) and self._playerImage and self._playerImage.SetBrush then
    self._playerImage:SetBrush(profileImg.Brush)
  end
end

-- Original source @CommonHeadIcon.lua, lines 216-218.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:ActiveClick]
CommonHeadIcon.CommonHeadIcon_ActiveClick = function(self)
  self:_ButtonOnClick()
end

-- Original source @CommonHeadIcon.lua, lines 220-270.
-- First live path: PRIMARY.debug.registry[number:23447]
CommonHeadIcon.CommonHeadIcon = function(self)
  if IsConsole() then
    logerror("CommonHeadIcon:_ButtonOnClick", self._playerInfo.bIsPlatformOnlyFriend, self._playerInfo.plat, self._playerInfo.platformId, Server.AccountServer:IsSamePlatPlayer(self._playerInfo.platformId))
    logtable(self._playerInfo, true)
    if self._playerInfo.bIsPlatformOnlyFriend then
      if self._playerInfo.platformId ~= nil then
        UDFMPlatformUtils.ShowPlatformProfileUI(self._playerInfo.platformId)
      elseif Server.AccountServer:IsOpenFakePlat() then
        Module.CommonTips:ShowSimpleTip(Module.CommonTips.Config.Loc.CrossPlatError)
      end
      return
    end
  end
  if self._logButtonId then
    LogAnalysisTool.SignButtonClicked(self._logButtonId)
    logerror(string.format("[CommonBar] click headIcon:%d", self._logButtonId))
  end
  if self._iconType == HeadIconType.HeadPerInformat then
    Module.RoleInfo:ShowMainPanel(self._playerInfo.player_id)
  end
  if self._iconType == HeadIconType.HeadChange then
    Facade.UIManager:AsyncShowUI(UIName2ID.RoleInfoChangeAvtar, nil, nil, self._playerInfo)
  end
  if self._playerInfo.player_id == Server.AccountServer:GetPlayerId() then
    return
  end
  if self._iconType == HeadIconType.FriendHeadList then
    self._friendListHandle = Facade.UIManager:AsyncShowUI(UIName2ID.FriendAvatarPop, nil, nil, self._playerInfo, self)
  end
  if self._iconType == HeadIconType.HeadList then
    local function f()
      self._wtBtn:Visible()
      
      if self._parentBtn then
        self._parentBtn:Visible()
      end
    end
    
    local function fOnLoadFinCallback(uiIns)
      self._wtBtn:SetVisibility(ESlateVisibility.HitTestSelfOnly)
      if self._parentBtn then
        self._parentBtn:SetVisibility(ESlateVisibility.HitTestSelfOnly)
      end
      uiIns:SetCallback(f, self)
    end
    
    self.handle = Facade.UIManager:AsyncShowUI(UIName2ID.CommonTipsPlayer, fOnLoadFinCallback, nil, self._playerInfo, self, self._btnTbl, self._friendSource, self._teamSource, self._reportStr)
  end
end

-- Original source @CommonHeadIcon.lua, lines 272-274.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:SetLogClickId]
CommonHeadIcon.CommonHeadIcon_SetLogClickId = function(self, buttonId)
  self._logButtonId = buttonId
end

-- Original source @CommonHeadIcon.lua, lines 276-296.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:_OnClickedInBHD]
CommonHeadIcon.CommonHeadIcon_OnClickedInBHD = function(self)
  if self._iconType == HeadIconType.HeadList then
    local function f()
      self._wtBtn:Visible()
      
      if self._parentBtn then
        self._parentBtn:Visible()
      end
    end
    
    local function fOnLoadFinCallback(uiIns)
      self._wtBtn:SetVisibility(ESlateVisibility.HitTestSelfOnly)
      if self._parentBtn then
        self._parentBtn:SetVisibility(ESlateVisibility.HitTestSelfOnly)
      end
      uiIns:SetCallback(f, self)
    end
    
    self.handle = Facade.UIManager:AsyncShowUI(UIName2ID.CommonTipsPlayer, fOnLoadFinCallback, nil, self._playerInfo, self, self._btnTbl, self._friendSource, self._teamSource, self._reportStr)
  end
end

-- Original source @CommonHeadIcon.lua, lines 298-306.
-- First live path: PRIMARY._G[string:CommonHeadIcon][string:SetBtnClickable]
CommonHeadIcon.CommonHeadIcon_SetBtnClickable = function(self, clickable)
  if self._wtBtn then
    if clickable then
      self._wtBtn:Visible()
    else
      self._wtBtn:SelfHitTestInvisible()
    end
  end
end

return CommonHeadIcon
