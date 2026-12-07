-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonIcon.CommonHeadIconCircle
-- Debug sources: @CommonHeadIconCircle.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonHeadIconCircle = {}

-- Original source @CommonHeadIconCircle.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonIcon.CommonHeadIconCircle][string:Ctor]
CommonHeadIconCircle.Ctor = function(self)
  loginfo("CommonHeadIconCircle:Ctor")
end

-- Original source @CommonHeadIconCircle.lua, lines 18-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonIcon.CommonHeadIconCircle][string:OnInitExtraData]
CommonHeadIconCircle.OnInitExtraData = function(self)
end

-- Original source @CommonHeadIconCircle.lua, lines 26-59.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonIcon.CommonHeadIconCircle][string:InitPortrait]
CommonHeadIconCircle.InitPortrait = function(self, info, iconType, btnTbl, friendSource, teamSource, btn, reportStr)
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
  if self._playerInfo.player_id == 0 or self._playerInfo.player_id == Server.AccountServer:GetPlayerId() then
    self:AddLuaEvent(Server.AccountServer.Events.evtPlayerHeadIconChange, self._OnPlayerHeadIconChange, self)
    self:AddLuaEvent(Server.RoleInfoServer.Events.evtSeasonLevelUpdate, self._OnSeasonLevelUpdate, self)
    self:AddLuaEvent(Server.RoleInfoServer.Events.evtAccountLevelUpdate, self._OnAccountLevelUpdate, self)
  end
end

-- Original source @CommonHeadIconCircle.lua, lines 61-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonIcon.CommonHeadIconCircle][string:_OnSeasonLevelUpdate]
CommonHeadIconCircle.OnSeasonLevelUpdate = function(self, level, preLevel)
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow) then
    self:_RefreshIconLevel(level)
  end
end

-- Original source @CommonHeadIconCircle.lua, lines 68-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonIcon.CommonHeadIconCircle][string:_OnAccountLevelUpdate]
CommonHeadIconCircle.OnAccountLevelUpdate = function(self, level, preLevel)
  local curGameFlow = Facade.GameFlowManager:GetCurrentGameFlow()
  if not Facade.GameFlowManager:CheckMainFlowSOL(curGameFlow) then
    self:_RefreshIconLevel(level)
  end
end

-- Original source @CommonHeadIconCircle.lua, lines 75-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonIcon.CommonHeadIconCircle][string:SetHeadImageByUrl]
CommonHeadIconCircle.SetHeadImageByUrl = function(self, url)
  if url and url ~= "" then
    local callback = CreateCallBack(self.SetHeadImageByProfile, self)
    Module.Social:SetProfileFromUrl(url, callback, true, false, true)
  else
    self:Set_Brush_NorePic()
  end
end

-- Original source @CommonHeadIconCircle.lua, lines 84-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonIcon.CommonHeadIconCircle][string:SetHeadImageByPath]
CommonHeadIconCircle.SetHeadImageByPath = function(self, imagePath)
  local circleMaterial = self._playerImage:GetDynamicMaterial()
  if circleMaterial then
    local function fOnLoadFinishedCallback(self, imageAsset)
      if circleMaterial and circleMaterial.SetTextureParameterValue then
        circleMaterial:SetTextureParameterValue("Tex01", imageAsset)
      end
    end
    
    ResImageUtil.AsyncLoadImgObjByPath(imagePath, true, fOnLoadFinishedCallback, self)
  else
    self._playerImage:AsyncSetImagePath(imagePath, true)
  end
end

-- Original source @CommonHeadIconCircle.lua, lines 98-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonIcon.CommonHeadIconCircle][string:_RefreshIconImage]
CommonHeadIconCircle.RefreshIconImage = function(self, url)
  self._playerInfo.pic_url = url
  if url and url ~= "" then
    self._iconImage = headIconTbl[url]
    if self._iconImage then
      self:SetHeadImageByPath(self._iconImage.ResourceName)
    else
      local callback = CreateCallBack(self.SetHeadUrl, self)
      Module.Social:SetProfileFromUrl(url, callback, true, false, true)
    end
  else
    self:Set_Brush_NorePic()
  end
end

-- Original source @CommonHeadIconCircle.lua, lines 113-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonIcon.CommonHeadIconCircle][string:SetHeadImageByProfile]
CommonHeadIconCircle.SetHeadImageByProfile = function(self, profileTex)
  if not ResConvertUtil.IsEmptyTexture(profileTex) then
    local circleMaterial = self._playerImage:GetDynamicMaterial()
    if circleMaterial and circleMaterial.SetTextureParameterValue then
      circleMaterial:SetTextureParameterValue("Tex01", profileTex)
    elseif self._playerImage and self._playerImage.SetBrushFromTexture then
      self._playerImage:SetBrushFromTexture(profileTex)
    end
  end
end

-- Original source @CommonHeadIconCircle.lua, lines 127-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonIcon.CommonHeadIconCircle][string:SetHeadUrl]
CommonHeadIconCircle.SetHeadUrl = function(self, profileTex, url)
  if profileTex == nil then
    self:Set_Brush_NorePic()
    return
  end
  if url ~= self._playerInfo.pic_url then
    return
  end
  self:SetHeadImageByProfile(profileTex)
end

return CommonHeadIconCircle
