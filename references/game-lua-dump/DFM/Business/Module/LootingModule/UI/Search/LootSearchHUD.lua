-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.UI.Search.LootSearchHud
-- Debug sources: @LootSearchHUD.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootSearchHud = {}

-- Original source @LootSearchHUD.lua, lines 54-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchHud][string:PlayLastLoadingAudio_CallByBP].<upvalue:log>
LootSearchHud.PlayLastLoadingAudio_CallByBP = function(...)
  loginfo("[LootSearchHUD]", ...)
end

-- Original source @LootSearchHUD.lua, lines 59-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchHud][string:Ctor]
LootSearchHud.Ctor = function(self)
  self._curAnimSpeed = 1
  self._curInteractor = nil
  self._viewportClient = GetWorld():GetGameViewport()
  self._viewportScale = UWidgetLayoutLibrary.GetViewportScale(self._viewportClient)
  self._interactorWarningDistance = DFMGlobalConst.GetGlobalConstNumber("LootInteractorWarningDistance", 0)
  self._interactorMaxDistance = DFMGlobalConst.GetGlobalConstNumber("LootInteractorMaxDistance", 200)
  if self._interactorWarningDistance == 0 then
    self._interactorWarningDistance = self._interactorMaxDistance
  end
  self._wtRoot = self:Wnd("wtRoot", UIWidgetBase)
  self._wtMovableRoot = self:Wnd("wtMovableRoot", UIWidgetBase)
  self._wtColorFX2 = self:Wnd("wtColorFX2", UIImage)
  self._wtColorFX2Material = self._wtColorFX2:GetDynamicMaterial()
  self._wtColorFX3 = self:Wnd("Image_FX_03", UIImage)
  self._wtColorFX3Material = self._wtColorFX2:GetDynamicMaterial()
  self.wtCommonLine.OnGetStartPosition:Bind(self._GetLineStartPos, self)
  self.wtCommonLine.OnGetStopPosition:Bind(self._GetLineStopPos, self)
  self:AddStateToVisibleGameHudState(GameHUDSate.GHS_RealLootSearching)
  self:AddStateToAlwaysShowGameHudState(GameHUDSate.GHS_RealLootSearching)
end

-- Original source @LootSearchHUD.lua, lines 96-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchHud][string:OnShow]
LootSearchHud.OnShow = function(self)
  log("OnShow")
  LuaTickController:Get():RegisterTick(self)
  LootingAudioLogic.Play_LootBoxSearchStart()
end

-- Original source @LootSearchHUD.lua, lines 109-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchHud][string:OnHide]
LootSearchHud.OnHide = function(self)
  log("OnHide")
  LuaTickController:Get():RemoveTick(self)
end

-- Original source @LootSearchHUD.lua, lines 120-123.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchHud][string:Update]
LootSearchHud.Update = function(self, delta)
  self:_UpdatePos()
end

-- Original source @LootSearchHUD.lua, lines 132-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchHud][string:Init]
LootSearchHud.Init = function(self, box, pickupType)
  self._curInteractor = box
  local hud = ABaseHUD.GetHUD(GetWorld(), 0)
  local interactorViews = hud:GetPanel("MobileHUD_Interactor")
  self._interactorView = interactorViews[1]
  local anim = self.WBP_TipsPro_Loot_in
  local sourceAnimTime = anim:GetEndTime() - anim:GetStartTime()
  local targetAnimTime = box.BaseBoxSearchTime
  local animSpeed = sourceAnimTime / targetAnimTime
  self._curAnimSpeed = animSpeed
  self:PlayWidgetAnim(anim, 1, EUMGSequencePlayMode.Forward, animSpeed)
  self.wtWhiteDot:PlayAnimation(self.wtWhiteDot.Anima_MediumToTiny, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
end

-- Original source @LootSearchHUD.lua, lines 149-151.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchHud][string:InitColorFX_CallByBP]
LootSearchHud.InitColorFX_CallByBP = function(self)
end

-- Original source @LootSearchHUD.lua, lines 153-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchHud][string:PlayLastLoadingAudio_CallByBP]
LootSearchHud.PlayLastLoadingAudio_CallByBP__L153_183 = function(self)
  log("PlayLastLoadingAudio_CallByBP")
  if self._curInteractor then
    local maxQuality = 1
    local subPickups = self._curInteractor:GetSubPickups({})
    for _, pickup in ipairs(subPickups) do
      local id = UItemIDUtil.ToUint64(pickup.ItemId)
      local config = ItemConfigTool.GetItemConfigById(id)
      if config then
        maxQuality = math.max(maxQuality, config.Quality)
      end
    end
    maxQuality = math.max(maxQuality, 1)
    maxQuality = math.min(maxQuality, 6)
    if self._curInteractor then
      self._curInteractor.CurQuality = maxQuality
    end
    local value = DFMGlobalConst.GetGlobalConstNumber("ShowFirstStageSearchColor", 1)
    if value ~= 0 then
      self:SetCppValue("BP_Type", maxQuality - 1)
      self:BP_SetType()
    end
    LootingAudioLogic.Play_LootItemOpen(maxQuality)
  end
end

-- Original source @LootSearchHUD.lua, lines 192-259.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchHud][string:_GetLineStartPos]
LootSearchHud.GetLineStartPos = function(self)
  local finalStartPos
  local ctr = Facade.GameFlowManager:GetPlayerController()
  self._interactorView:UpdateScreenPosition(ctr, self.wtWhiteDot, self._curInteractor, true)
  local whiteDotGeometry = self.wtWhiteDot:GetCachedGeometry()
  local whiteDotAbsPos = whiteDotGeometry:GetAbsolutePositionAtCoordinates(LuaGlobalConst.CENTER_CENTER_VECTOR)
  finalStartPos = whiteDotAbsPos
  return finalStartPos
end

-- Original source @LootSearchHUD.lua, lines 261-264.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchHud][string:_GetLineStopPos]
LootSearchHud.GetLineStopPos = function(self)
  local movableGeometry = self._wtMovableRoot:GetCachedGeometry()
  return movableGeometry:GetAbsolutePositionAtCoordinates(LuaGlobalConst.CENTER_CENTER_VECTOR)
end

-- Original source @LootSearchHUD.lua, lines 267-274.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchHud][string:_UpdatePos]
LootSearchHud.UpdatePos = function(self)
  if not isvalid(self._curInteractor) or not isvalid(self._interactorView) then
    return
  end
  self.wtCommonLine:UpdatePosition()
end

-- Original source @LootSearchHUD.lua, lines 278-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchHud][string:_GetColorByQuality]
LootSearchHud.GetColorByQuality = function(self, quality)
  local qualityColor = ItemConfigTool.GetItemQualityLinearColor(quality)
  qualityColor = qualityColor or LootSearchHUD.DEFAULT_QUALITY_COLOR
  return qualityColor
end

-- Original source @LootSearchHUD.lua, lines 288-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchHud][string:SetCancelWarning]
LootSearchHud.SetCancelWarning = function(self, bWarning)
  if bWarning then
    self:PlayWidgetAnim(self.Ani_SearchPrecancelHint, 0)
  else
    self:StopWidgetAnim(self.Ani_SearchPrecancelHint)
  end
end

-- Original source @LootSearchHUD.lua, lines 296-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchHud][string:_PlayInterruptAudio]
LootSearchHud.PlayInterruptAudio = function(self)
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UILootInterrupted)
end

-- Original source @LootSearchHUD.lua, lines 300-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.UI.Search.LootSearchHud][string:_PlayItemLevelAudio]
LootSearchHud.PlayItemLevelAudio = function(self, level)
  level = math.min(level, 6)
  level = math.max(level, 1)
  local eventName = "UI_Loot_Open_" .. tostring(level)
  Facade.SoundManager:PlayUIAudioEvent(eventName)
end

return LootSearchHud
