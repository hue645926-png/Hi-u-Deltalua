-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RoleInfoModule.UI.RoleComponent.CommonSocialTitleItem_Big
-- Debug sources: @CommonSocialTitleItem_Big.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonSocialTitleItem_Big = {}

-- Original source @CommonSocialTitleItem_Big.lua, lines 18-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.CommonSocialTitleItem_Big][string:Ctor]
CommonSocialTitleItem_Big.Ctor = function(self)
  self._wtCanvasPanel = self:Wnd("wtCanvasPanel", UIWidgetBase)
  self._wtTitleImage = self:Wnd("wtTitleImage", UIImage)
  self._wtTitleIcon = self:Wnd("wtTitleIcon", UIImage)
  self._wtPlayerName = self:Wnd("wtPlayerName", UITextBlock)
  self._wtTitleName = self:Wnd("wtTitleName", UITextBlock)
  self._wtTitleIconRichText = self:Wnd("wtTitleIconRichText", UITextBlock)
  self._wtDFButton = self:Wnd("DFButton_16", UIButton)
  self._wtDFButton:HitTestInvisible()
  if IsConsole() then
    self._wtPlatformIcon = self:Wnd("wtPlatformIcon", UIImage)
    local parentVerticalBox = self:Wnd("DFVerticalBox_204", UIWidgetBase)
    if parentVerticalBox then
      local canvasSlot = WidgetLayoutLib.SlotAsCanvasSlot(parentVerticalBox)
      if canvasSlot then
        canvasSlot:SetZOrder(10)
      end
    end
  end
end

-- Original source @CommonSocialTitleItem_Big.lua, lines 49-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.CommonSocialTitleItem_Big][string:UpdateInfo]
CommonSocialTitleItem_Big.UpdateInfo = function(self, playerName, titleId, adCode, ranking, battlePassLevel)
  self._wtTitleIcon:Hidden()
  self._wtTitleIconRichText:Hidden()
  loginfo("CommonSocialTitleItem_Big:UpdateInfo", playerName, titleId, adCode, ranking, battlePassLevel)
  if playerName then
    self._wtPlayerName:SetText(playerName)
  end
  local avatarInfo = SocialAvatarDataTable[titleId]
  if avatarInfo == nil then
    self:SetNoTitle(true)
    return
  end
  self:SetNoTitle(false)
  local numOptResource = #avatarInfo.OptionalResourceNames
  logerror("CommonSocialTitleItem_Big numOptResource:", numOptResource)
  if numOptResource == 3 then
    local bigIcon = avatarInfo.ResourceName
    local bigBg = avatarInfo.OptionalResourceNames[1]
    loginfo("CommonSocialTitleItem_Big:UpdateInfo", bigIcon, bigBg)
    self._wtTitleIcon:Visible()
    self:_TrySetImage(self._wtTitleImage, bigBg, true)
    self:_TrySetImage(self._wtTitleIcon, bigIcon, true)
    _UniquePositionZ = _UniquePositionZ + 1
    _UniquePositionZ = _UniquePositionZ % 50
    self._wtTitleIcon:SetPositionZ(_UniquePositionZ)
    loginfo("Set unique position Z:", _UniquePositionZ)
  else
    self._wtTitleIcon:Hidden()
    local uniqueBg = avatarInfo.OptionalResourceNames[1]
    self:_TrySetImage(self._wtTitleImage, uniqueBg, true)
  end
  local titleName = RoleInfoLogic.TranslateTitleName(avatarInfo.AvatarName, adCode, ranking)
  self._wtTitleName:SetText(titleName)
  if ranking and ranking ~= 0 then
    self._wtTitleIconRichText:HitTestInvisible()
    self:SetIconText(false)
    self._wtTitleIconRichText:SetText(string.format(Module.RoleInfo.Config.TitleRankingText, ranking))
  end
  if battlePassLevel and 0 < battlePassLevel then
    self._wtTitleIconRichText:HitTestInvisible()
    self:SetIconText(true)
    if IsHD() then
      self._wtTitleIconRichText:SetText(string.format(Module.RoleInfo.Config.RoleInfoTitleBigBattlePass, battlePassLevel))
    else
      self._wtTitleIconRichText:SetText(string.format(Module.RoleInfo.Config.RoleInfoTitleBigBattlePassMobile, battlePassLevel))
    end
  end
end

-- Original source @CommonSocialTitleItem_Big.lua, lines 126-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.CommonSocialTitleItem_Big][string:UpdateShowState]
CommonSocialTitleItem_Big.UpdateShowState = function(self, bShow)
  if bShow then
    self._wtCanvasPanel:SelfHitTestInvisible()
  else
    self._wtCanvasPanel:Collapsed()
  end
end

-- Original source @CommonSocialTitleItem_Big.lua, lines 143-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.CommonSocialTitleItem_Big][string:SetEachShowState]
CommonSocialTitleItem_Big.SetEachShowState = function(self, params)
  if not params then
    return
  end

  local function toVisibility(b)
    return b == true and ESlateVisibility.HitTestInvisible or ESlateVisibility.Hidden
  end

  if params.bShowTitleIcon ~= nil then
    self._wtTitleIcon:SetVisibility(toVisibility(params.bShowTitleIcon))
  end
  if params.bShowPlayerName ~= nil then
    self._wtPlayerName:SetVisibility(toVisibility(params.bShowPlayerName))
  end
  if params.bShowTitleName ~= nil then
    self._wtTitleName:SetVisibility(toVisibility(params.bShowTitleName))
  end
  if params.bShowTitleIconRichText ~= nil then
    self._wtTitleIconRichText:SetVisibility(toVisibility(params.bShowTitleIconRichText))
  end
end

-- Original source @CommonSocialTitleItem_Big.lua, lines 171-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.CommonSocialTitleItem_Big][string:_TrySetImage]
CommonSocialTitleItem_Big.TrySetImage = function(self, imageWidget, texturePath, IsAutoSize)
  if not texturePath or texturePath == nil or texturePath == "" then
    self:UpdateShowState(false)
    return
  end
  local OnImageLoadFinished = SafeCallBack(function(auto_this, imageWidget, imageAsset, bAutoResize)
    logerror("finish load img imageAsset:", imageAsset, " bAutoResize:", bAutoResize)
    if imageAsset then
      auto_this:UpdateShowState(true)
      local classname = LAI.GetObjectClassName(imageAsset)
      if classname == "PaperSprite" then
        imageWidget:SetBrushFromAtlasInterface(imageAsset, bAutoResize)
        if bAutoResize then
          imageWidget:SetBrushSize(imageAsset.BakedSourceDimension)
        end
      elseif imageWidget.SetBrushFromTexture then
        imageWidget:SetBrushFromTexture(imageAsset, bAutoResize)
      end
    else
      logerror("loaded imageAsset is nil", texturePath)
      auto_this:UpdateShowState(false)
    end
  end, self, imageWidget)
  ResImageUtil.StaticAsyncLoadImgObjByPath(texturePath, IsAutoSize, OnImageLoadFinished)
end

-- Original source @CommonSocialTitleItem_Big.lua, lines 203-208.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.CommonSocialTitleItem_Big][string:SetPlayerName]
CommonSocialTitleItem_Big.SetPlayerName = function(self, playerName)
  loginfo("CommonSocialTitleItem_Big:SetPlayerName, name: " .. playerName)
  if playerName then
    self._wtPlayerName:SetText(playerName)
  end
end

-- Original source @CommonSocialTitleItem_Big.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.CommonSocialTitleItem_Big][string:SetPlayerNameTextColor]
CommonSocialTitleItem_Big.SetPlayerNameTextColor = function(self, color)
  TextStyleBlueprintLib.Blueprint_SetTextStyle(self._wtPlayerName, color)
end

-- Original source @CommonSocialTitleItem_Big.lua, lines 217-224.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.CommonSocialTitleItem_Big][string:ResetCard]
CommonSocialTitleItem_Big.ResetCard = function(self)
  self:SetNoTitle(true)
end

-- Original source @CommonSocialTitleItem_Big.lua, lines 228-246.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.CommonSocialTitleItem_Big][string:SetPlatformIDType]
CommonSocialTitleItem_Big.SetPlatformIDType = function(self, platID, bIsAI)
  if IsConsole() and self._wtPlatformIcon then
    local platIconPath = Module.Friend:GetPlatformIconPath(platID)
    if bIsAI and not platIconPath then
      if Server.MatchServer:GetClientGroup() == 1 then
        platIconPath = Module.Friend:GetPlatformIconPath(PlatIDType.Plat_PC)
      else
        platIconPath = Module.Friend:GetGamepadIconPath()
      end
    end
    if platIconPath then
      self._wtPlatformIcon:AsyncSetImagePath(platIconPath, false)
      self._wtPlatformIcon:SelfHitTestInvisible()
    else
      self._wtPlatformIcon:Collapsed()
    end
  end
end

-- Original source @CommonSocialTitleItem_Big.lua, lines 248-258.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.CommonSocialTitleItem_Big][string:SetGamepadIcon]
CommonSocialTitleItem_Big.SetGamepadIcon = function(self)
  if IsConsole() and self._wtPlatformIcon then
    local platIconPath = Module.Friend:GetGamepadIconPath()
    if platIconPath then
      self._wtPlatformIcon:AsyncSetImagePath(platIconPath, false)
      self._wtPlatformIcon:SelfHitTestInvisible()
    else
      self._wtPlatformIcon:Collapsed()
    end
  end
end

-- Original source @CommonSocialTitleItem_Big.lua, lines 260-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.RoleComponent.CommonSocialTitleItem_Big][string:SetButtonFocusable]
CommonSocialTitleItem_Big.SetButtonFocusable = function(self, bFoucusable)
  if self._wtDFButton ~= nil then
    self._wtDFButton:SetIsFocusable(bFoucusable)
  end
end

return CommonSocialTitleItem_Big
