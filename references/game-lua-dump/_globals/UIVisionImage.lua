-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIVisionImage.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIVisionImage = {}

-- Original source @UIVisionImage.lua, lines 16-22.
-- First live path: PRIMARY._G[string:UIVisionImage][string:Ctor]
UIVisionImage.UIVisionImage_Ctor = function(self)
  loginfo("UIVisionImage:Ctor")
  self._mapPath2ResIns = {}
  self._meterial = nil
  self._mediaPlayer = nil
  self._options = FMediaPlayerOptions()
end

-- Original source @UIVisionImage.lua, lines 28-46.
-- First live path: PRIMARY._G[string:UIVisionImage][string:InitMedia]
UIVisionImage.UIVisionImage_InitMedia = function(self, meterialpath, playerpath)
  meterialpath = setdefault(meterialpath, DEFAULT_METERIAL_PATH)
  playerpath = setdefault(playerpath, DEFAULT_PLAYER_PATH)
  local paths = {meterialpath, playerpath}

  local function fOnLoadFinished(mapPath2ResIns)
    self._meterial = mapPath2ResIns[meterialpath]
    self._mediaPlayer = mapPath2ResIns[playerpath]
  end

  Facade.ResourceManager:AsyncLoadResources(nil, paths, fOnLoadFinished)
  local trackOptions = FMediaPlayerTrackOptions()
  trackOptions.Audio = -1
  self._options.Tracks = trackOptions
  self._options.PlayOnOpen = UE.EMediaPlayerOptionBooleanOverride.Enabled
  self._options.Loop = UE.EMediaPlayerOptionBooleanOverride.Enabled
end

-- Original source @UIVisionImage.lua, lines 49-61.
-- First live path: PRIMARY._G[string:UIVisionImage][string:SetImg]
UIVisionImage.UIVisionImage_SetImg = function(self, path)
  local function fOnImageLoadFinished(mapPath2ResIns)
    self._mapPath2ResIns[path] = mapPath2ResIns[path]
    
    self:_SetImg(mapPath2ResIns[path])
  end

  local resource = self._mapPath2ResIns[path]
  if resource then
    self:_SetImg(resource)
  else
    Facade.ResourceManager:AsyncLoadResource(nil, path, fOnImageLoadFinished)
  end
end

-- Original source @UIVisionImage.lua, lines 63-67.
-- First live path: PRIMARY._G[string:UIVisionImage][string:PlayMediaSource]
UIVisionImage.UIVisionImage_PlayMediaSource = function(self, mediaSource)
  if self._mediaPlayer then
    self._mediaPlayer:OpenSourceWithOptions(mediaSource, self._options)
  end
end

-- Original source @UIVisionImage.lua, lines 69-75.
-- First live path: PRIMARY._G[string:UIVisionImage][string:StopMedia]
UIVisionImage.UIVisionImage_StopMedia = function(self)
  logwarning("UIVisionImage:StopMedia()")
  if self._mediaPlayer then
    self._mediaPlayer:Close()
  end
  self:_Clear()
end

-- Original source @UIVisionImage.lua, lines 77-79.
-- First live path: PRIMARY._G[string:UIVisionImage][string:OnClose]
UIVisionImage.UIVisionImage_OnClose = function(self)
  self:StopMedia()
end

-- Original source @UIVisionImage.lua, lines 83-93.
-- First live path: PRIMARY._G[string:UIVisionImage][string:_SetImg]
UIVisionImage.UIVisionImage_SetImg__L83_93 = function(self, assert)
  local classname = LAI.GetObjectClassName(assert)
  if classname == "FileMediaSource" then
    self:SetBrushFromMaterial(self._meterial)
    self:PlayMediaSource(assert)
  elseif classname == "PaperSprite" then
    self:SetBrushFromAtlasInterface(assert, false)
  else
    self:SetBrushFromTexture(assert, false)
  end
end

-- Original source @UIVisionImage.lua, lines 95-100.
-- First live path: PRIMARY._G[string:UIVisionImage][string:_Clear]
UIVisionImage.UIVisionImage_Clear = function(self)
  self._mapPath2ResIns = {}
  self._meterial = nil
  self._mediaPlayer = nil
  self._options = FMediaPlayerOptions()
end

return UIVisionImage
