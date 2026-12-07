-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @ProfileHelper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ProfileHelper = {}

-- Original source @ProfileHelper.lua, lines 10-12.
-- First live path: PRIMARY._G[string:ProfileHelper][string:_OnProfileLoaded].<upvalue:log>
ProfileHelper.ProfileHelper_OnProfileLoaded = function(...)
  print("", "[ProfileHelper]", ...)
end

-- Original source @ProfileHelper.lua, lines 14-16.
-- First live path: PRIMARY._G[string:ProfileHelper][string:Ctor]
ProfileHelper.ProfileHelper_Ctor = function(self)
  self:InitHttpLoader()
end

-- Original source @ProfileHelper.lua, lines 18-28.
-- First live path: PRIMARY._G[string:ProfileHelper][string:Destroy]
ProfileHelper.ProfileHelper_Destroy = function(self)
  self:RemoveListeners()
  self._profileLoader.evtOnBatchComplete:Release()
  self._thumbnailLoader.evtOnBatchComplete:Release()
  self._profileLoader:Release()
  self._thumbnailLoader:Release()
  self._profilePool = {}
  self._ThumbnailPool = {}
  self._urlImagePool = {}
  self._urlTexPool = {}
end

-- Original source @ProfileHelper.lua, lines 30-33.
-- First live path: PRIMARY._G[string:ProfileHelper][string:RemoveListeners]
ProfileHelper.ProfileHelper_RemoveListeners = function(self)
  self._profileLoader.evtOnBatchComplete:Unbind(self._OnProfileLoaded, self)
  self._thumbnailLoader.evtOnBatchComplete:Unbind(self._OnThumbnailLoaded, self)
end

-- Original source @ProfileHelper.lua, lines 35-44.
-- First live path: PRIMARY._G[string:ProfileHelper][string:InitHttpLoader]
ProfileHelper.ProfileHelper_InitHttpLoader = function(self)
  self._profileLoader = HttpLoader:NewIns("ProfileHelper.ProfileLoader")
  self._profileLoader.evtOnBatchComplete:Bind(self._OnProfileLoaded, self)
  self._profilePool = {}
  self._thumbnailLoader = HttpLoader:NewIns("ProfileHelper.ThumbnailLoader")
  self._thumbnailLoader.evtOnBatchComplete:Bind(self._OnThumbnailLoaded, self)
  self._ThumbnailPool = {}
  self._urlImagePool = {}
  self._urlTexPool = {}
end

-- Original source @ProfileHelper.lua, lines 46-59.
-- First live path: PRIMARY._G[string:ProfileHelper][string:_OnProfileLoaded]
ProfileHelper.ProfileHelper_OnProfileLoaded__L46_59 = function(self, batchID, bytesFromUrl)
  log("ProfileHelper:_OnProfileLoaded")
  local profile = self._profilePool[batchID]
  if not profile or hasdestroy(profile) then
    return
  end
  log("_OnProfileLoaded : ", batchID, profile.profileUrl)
  logtable(bytesFromUrl, true)
  local profileBytes = bytesFromUrl[profile.profileUrl or ""]
  if not profileBytes then
    return
  end
  self:_ProcessProfileDataCallback(batchID, profile, profileBytes)
end

-- Original source @ProfileHelper.lua, lines 61-93.
-- First live path: PRIMARY._G[string:ProfileHelper][string:_ProcessProfileDataCallback]
ProfileHelper.ProfileHelper_ProcessProfileDataCallback = function(self, batchID, profile, profileBytes)
  if profile.bConvertTex then
    local profileTex = ResConvertUtil.ConvertTextureFromBin(profileBytes)
    log("ProfileHelper ResConvertUtil.ConvertTextureFromBin ", profileTex)
    if not ResConvertUtil.IsEmptyTexture(profileTex) then
      if profile.bCachaData then
        self._urlTexPool[profile.profileUrl] = profileTex
      end
      profile.fProfileCallback(profileTex, profile.profileUrl)
    else
      self._profilePool[batchID] = nil
      if profile.isEmptyReturn then
        profile.fProfileCallback(nil, profile.profileUrl)
      end
    end
  else
    local profileImg = ResConvertUtil.ConvertImageFromBin(profileBytes)
    log("ProfileHelper ResConvertUtil.ConvertImageFromBin ", profileImg)
    if not ResConvertUtil.IsEmptyImage(profileImg) then
      if profile.bCachaData then
        self._urlImagePool[profile.profileUrl] = profileImg
      end
      profile.fProfileCallback(profileImg, profile.profileUrl)
    else
      self._profilePool[batchID] = nil
      if profile.isEmptyReturn then
        profile.fProfileCallback(nil, profile.profileUrl)
      end
    end
  end
end

-- Original source @ProfileHelper.lua, lines 95-96.
-- First live path: PRIMARY._G[string:ProfileHelper][string:_OnThumbnailLoaded]
ProfileHelper.ProfileHelper_OnThumbnailLoaded = function(self, batchID, bytesFromUrl)
end

-- Original source @ProfileHelper.lua, lines 98-100.
-- First live path: PRIMARY._G[string:ProfileHelper][string:_CheckProfileUrl]
ProfileHelper.ProfileHelper_CheckProfileUrl = function(self, profileUrl)
  return profileUrl and profileUrl ~= ""
end

-- Original source @ProfileHelper.lua, lines 102-104.
-- First live path: PRIMARY._G[string:ProfileHelper][string:_CheckProfileCallback]
ProfileHelper.ProfileHelper_CheckProfileCallback = function(self, fProfileCallback)
  return fProfileCallback and type(fProfileCallback) == "function"
end

-- Original source @ProfileHelper.lua, lines 106-139.
-- First live path: PRIMARY._G[string:ProfileHelper][string:FetchAndSetProfile]
ProfileHelper.ProfileHelper_FetchAndSetProfile = function(self, profileUrl, fProfileCallback, bCachaData, isEmptyReturn, bConvertTex)
  bCachaData = setdefault(bCachaData, false)
  isEmptyReturn = setdefault(isEmptyReturn, false)
  bConvertTex = setdefault(bConvertTex, false)
  if not self:_CheckProfileUrl(profileUrl) or not self:_CheckProfileCallback(fProfileCallback) then
    return
  end
  loginfo("Fetch profile from Url : ", profileUrl)
  if bConvertTex then
    if self._urlTexPool[profileUrl] then
      fProfileCallback(self._urlTexPool[profileUrl], profileUrl)
      return
    end
  elseif self._urlImagePool[profileUrl] then
    fProfileCallback(self._urlImagePool[profileUrl], profileUrl)
    return
  end
  local batchID = self._profileLoader:RequestUrl(profileUrl)
  if not batchID then
    return
  end
  self._profilePool[batchID] = {
    profileUrl = profileUrl,
    fProfileCallback = fProfileCallback,
    bCachaData = bCachaData,
    isEmptyReturn = isEmptyReturn,
    bConvertTex = bConvertTex
  }
end

-- Original source @ProfileHelper.lua, lines 141-142.
-- First live path: PRIMARY._G[string:ProfileHelper][string:_TryToFetchThumbnail]
ProfileHelper.ProfileHelper_TryToFetchThumbnail = function(self, profileUrl, fProfileCallback)
end

return ProfileHelper
