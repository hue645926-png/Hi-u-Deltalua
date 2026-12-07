-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI
-- Debug sources: @BackgroundUI.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BackgroundUI = {}

-- Original source @BackgroundUI.lua, lines 14-16.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:FreshCurrentBG].<upvalue:log>
BackgroundUI.FreshCurrentBG = function(...)
  loginfo("[ StackBg 栈UI同步刷新背景 ]  ", ...)
end

-- Original source @BackgroundUI.lua, lines 18-20.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:UpdateBgInfo].<upvalue:logw>
BackgroundUI.UpdateBgInfo = function(...)
  logwarning("[ StackBg 栈UI同步刷新背景 ]  ", ...)
end

-- Original source @BackgroundUI.lua, lines 34-59.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:Ctor]
BackgroundUI.Ctor = function(self)
  log("BackgroundUI 复用 Ctor")
  self._wtFrameBGSafeZone = self:Wnd("SafeZone_BG", UIWidgetBase)
  self._wtFrameBGBlur = self:Wnd("WBP_BackgroundCompBlur", UIWidgetBase)
  self._wtFrameBGBlur:SetVisibility(ESlateVisibility.Hidden)
  self._wtBgContainerS1 = self:Wnd("WBP_BgContainerScaleS1", UIWidgetBase)
  self._wtBgContainerS2 = self:Wnd("WBP_BgContainerUnScaleS2", UIWidgetBase)
  self._wtCanvasS1 = self:Wnd("DFCanvasPanel_S1", UIWidgetBase)
  self._wtCanvasS2 = self:Wnd("DFCanvasPanel_S2", UIWidgetBase)
  self._wtPlatformScaleBox_Container = self._wtBgContainerS1:Wnd("PlatformScaleBox_Container", UIWidgetBase)
  self._wtDFBackgroundBox_Container = self._wtBgContainerS1:Wnd("DFBackgroundBox_Container", UIWidgetBase)
  self._wtFrameBGMask = self:Wnd("WBP_BackgroundMask", UIWidgetBase)
  self._mapUINavID2DynamicInfo = {}
  self._curBgContentUI = nil
  self.curBgType = EBackgroundType.None
  self._bUpdating = false
  self._cacheEnableWorldRendering = true
  self:SetIsIgnoreWorldForceGc(true)
  self:SetCppValue("bInterceptPreviewMouse", false)
  logw("BackgroundUI 新建 Ctor", self)
end

-- Original source @BackgroundUI.lua, lines 61-64.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:_OnNotifyResolutionResized]
BackgroundUI.OnNotifyResolutionResized = function(self, newSizeX, newSizeY)
  logw("BackgroundUI ** RootUpdate - OnViewportResized **", newSizeX, newSizeY)
  self._wtFrameBGSafeZone:SetSidesToPad(false, false, false, false)
end

-- Original source @BackgroundUI.lua, lines 66-69.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:_OnLuaSafeZoneChanged]
BackgroundUI.OnLuaSafeZoneChanged = function(self)
  logw("BackgroundUI ** RootUpdate - OnLuaSafeZoneChanged **")
  self._wtFrameBGSafeZone:SetSidesToPad(false, false, false, false)
end

-- Original source @BackgroundUI.lua, lines 71-74.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:_OnNotifyFoldStatusChanged]
BackgroundUI.OnNotifyFoldStatusChanged = function(self, foldState, expandScreenCount)
  logw("BackgroundUI ** RootUpdate - OnFoldStatusChanged **", foldState, expandScreenCount)
  self._wtFrameBGSafeZone:SetSidesToPad(false, false, false, false)
end

-- Original source @BackgroundUI.lua, lines 75-76.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:OnInitExtraData]
BackgroundUI.OnInitExtraData = function(self)
end

-- Original source @BackgroundUI.lua, lines 78-101.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:OnOpen]
BackgroundUI.OnOpen = function(self)
  local gameFlowType = Facade.GameFlowManager:GetCurrentGameFlow()
  log("BackgroundUI 复用 OnOpen", self, self._bInLayer, __DebugOnly_GameFlowName(gameFlowType))
  if ULuaSubsystem then
    local luaSubsystem = ULuaSubsystem.Get()
    if luaSubsystem and not self._luaResolutionResizedHandle then
      self._luaResolutionResizedHandle = luaSubsystem.OnNotifyLuaResolutionResized:Add(self._OnNotifyResolutionResized, self)
    end
    if luaSubsystem and not self._luaSafeZoneChangedHandle then
      self._luaSafeZoneChangedHandle = luaSubsystem.OnLuaSafeZoneChanged:Add(self._OnLuaSafeZoneChanged, self)
    end
  end
  if UDFMGameNotch then
    local DFMGameNotch = UDFMGameNotch.Get(GetGameInstance())
    if DFMGameNotch and not self.statusHandle then
      self.statusHandle = DFMGameNotch.OnFoldStatusChanged:Add(CreateCPlusCallBack(self._OnNotifyFoldStatusChanged, self))
    end
  end
  self.bIsFocusable = false
  self:FreshCurrentBG()
end

-- Original source @BackgroundUI.lua, lines 103-116.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:FreshCurrentBG]
BackgroundUI.FreshCurrentBG__L103_116 = function(self)
  local controller = Facade.UIManager:GetLayerControllerByType(EUILayer.Stack)
  local topStackViewId = controller:GetCurrentViewId()
  if topStackViewId then
    log("BackgroundUI 复用 OnOpen FreshCurrentBG", self, "topStackViewId:", topStackViewId)
    self:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    self.bViewInitialHide = false
    self:UpdateBgInfo(topStackViewId)
  else
    log("BackgroundUI 复用 OnOpen FreshCurrentBG", self, "topStackViewId is nil, self.bViewInitialHide = true")
    self:SetVisibility(ESlateVisibility.Collapsed)
    self.bViewInitialHide = true
  end
end

-- Original source @BackgroundUI.lua, lines 118-127.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:ForceInvalidateLayoutAndVolatility]
BackgroundUI.ForceInvalidateLayoutAndVolatility = function(self)
  if self._wtPlatformScaleBox_Container ~= nil and self._wtPlatformScaleBox_Container.InvalidateLayoutAndVolatility then
    log("BackgroundUI InvalidateLayoutAndVolatility self._wtPlatformScaleBox_Container", self._wtPlatformScaleBox_Container)
    self._wtPlatformScaleBox_Container:InvalidateLayoutAndVolatility()
  end
  if self._wtDFBackgroundBox_Container ~= nil and self._wtDFBackgroundBox_Container.InvalidateLayoutAndVolatility then
    log("BackgroundUI InvalidateLayoutAndVolatility self._wtDFBackgroundBox_Container", self._wtDFBackgroundBox_Container)
    self._wtDFBackgroundBox_Container:InvalidateLayoutAndVolatility()
  end
end

-- Original source @BackgroundUI.lua, lines 129-132.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:OnShowBegin]
BackgroundUI.OnShowBegin = function(self)
  log("BackgroundUI 复用 OnShowBegin", self)
  self:ForceInvalidateLayoutAndVolatility()
end

-- Original source @BackgroundUI.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:OnHideBegin]
BackgroundUI.OnHideBegin = function(self)
  log("BackgroundUI 复用 OnHideBegin", self)
end

-- Original source @BackgroundUI.lua, lines 138-177.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:OnClose]
BackgroundUI.OnClose = function(self)
  local gameFlowType = Facade.GameFlowManager:GetCurrentGameFlow()
  log("BackgroundUI 复用 OnClose", self, self._bInLayer, __DebugOnly_GameFlowName(gameFlowType))
  if ULuaSubsystem then
    if self._luaResolutionResizedHandle then
      local luaSubsystem = ULuaSubsystem.Get()
      if isvalid(luaSubsystem) then
        luaSubsystem.OnNotifyLuaResolutionResized:Remove(self._OnNotifyResolutionResized, self)
      end
      self._luaResolutionResizedHandle = nil
    end
    if self._luaSafeZoneChangedHandle then
      local luaSubsystem = ULuaSubsystem.Get()
      if isvalid(luaSubsystem) then
        luaSubsystem.OnLuaSafeZoneChanged:Remove(self._OnLuaSafeZoneChanged, self)
      end
      self._luaSafeZoneChangedHandle = nil
    end
  end
  if UDFMGameNotch then
    local DFMGameNotch = UDFMGameNotch.Get(GetGameInstance())
    if DFMGameNotch and self.statusHandle then
      DFMGameNotch.OnFoldStatusChanged:Remove(self._OnNotifyFoldStatusChanged, self)
      self.statusHandle = nil
    end
  end
  self:ClearStaticContainer()
  self.curStackUINavId = nil
  local UDFMIrisEnterSubsystem = import("DFMIrisEnterSubsystem")
  local IsInSeamlessEnter = UDFMIrisEnterSubsystem:Get(GetWorld()):IsInSeamlessEnter()
  if IsInSeamlessEnter then
  else
    Facade.UIManager:SetEnableWorldRendering(true)
  end
end

-- Original source @BackgroundUI.lua, lines 179-181.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:OnActivate]
BackgroundUI.OnActivate = function(self)
  log("BackgroundUI 复用 OnActivate", self)
end

-- Original source @BackgroundUI.lua, lines 183-199.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:OnDeactivate]
BackgroundUI.OnDeactivate = function(self)
  local gameFlowType = Facade.GameFlowManager:GetCurrentGameFlow()
  log("BackgroundUI 复用 OnDeactivate", self, self._bInLayer, __DebugOnly_GameFlowName(gameFlowType))
  self:ClearStaticContainer()
  self.curStackUINavId = nil
  self._cacheEnableWorldRendering = true
  local UDFMIrisEnterSubsystem = import("DFMIrisEnterSubsystem")
  local IsInSeamlessEnter = UDFMIrisEnterSubsystem:Get(GetWorld()):IsInSeamlessEnter()
  if IsInSeamlessEnter then
  else
    Facade.UIManager:SetEnableWorldRendering(true)
  end
end

-- Original source @BackgroundUI.lua, lines 201-203.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:Destroy]
BackgroundUI.Destroy = function(self)
  logw("BackgroundUI 销毁 Destroy", self)
end

-- Original source @BackgroundUI.lua, lines 205-210.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:ClearStaticContainer]
BackgroundUI.ClearStaticContainer = function(self)
  if self._curBgContentUI then
    Facade.UIManager:CloseUI(self._curBgContentUI)
  end
  self._curBgContentUI = nil
end

-- Original source @BackgroundUI.lua, lines 212-226.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:AddToStaticContainer]
BackgroundUI.AddToStaticContainer = function(self, curBgContentUI, targetCanvas, bAutoSize)
  bAutoSize = setdefault(bAutoSize, false)
  if self._curBgContentUI and self._curBgContentUI ~= curBgContentUI then
    Facade.UIManager:CloseUI(self._curBgContentUI)
  end
  self._curBgContentUI = nil
  UIUtil.AddWidgetToParent_Full(curBgContentUI, targetCanvas)
  if bAutoSize then
    local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(curBgContentUI)
    if canvasSlot then
      canvasSlot:SetAutoSize(true)
    end
  end
  self._curBgContentUI = curBgContentUI
end

-- Original source @BackgroundUI.lua, lines 229-233.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:UpdateBgInfo].<upvalue:AdjustEdgeFadeEffect>
BackgroundUI.UpdateBgInfo__L229_233 = function(layerUI, ScaleType)
  if layerUI.BP_SetFadeEffectEnabled then
    layerUI:BP_SetFadeEffectEnabled(ScaleType == EBackgroundScaleType.UnScale)
  end
end

-- Original source @BackgroundUI.lua, lines 235-387.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:UpdateBgInfo]
BackgroundUI.UpdateBgInfo__L235_387 = function(self, curStackUINavId)
  local curBgInfoRow
  local bResult = true
  self._bUpdating = true
  if self.curStackUINavId ~= curStackUINavId then
    if curStackUINavId ~= nil then
      local uiSettings = UITable[curStackUINavId]
      if uiSettings and uiSettings.UILayer == EUILayer.Stack then
        local bpKey = uiSettings.BPKey
        if bpKey and StackBgCfgTable and StackBgCfgTable[bpKey] then
          curBgInfoRow = StackBgCfgTable[bpKey]
          self:BP_SwitchContainerType(curBgInfoRow.BackgroundScaleType, false)
          local targetCanvas, targetContainer
          if curBgInfoRow.BackgroundScaleType == EBackgroundScaleType.Scale then
            targetCanvas = self._wtCanvasS1
            targetContainer = self._wtBgContainerS1
            UIUtil.AddWidgetToParent_Full(self._wtFrameBGBlur, self._wtCanvasS1)
          else
            targetCanvas = self._wtCanvasS2
            targetContainer = self._wtBgContainerS2
            UIUtil.AddWidgetToParent_Full(self._wtFrameBGBlur, self._wtCanvasS2)
          end
          if curBgInfoRow.BackgroundType == EBackgroundType.None or curBgInfoRow.BackgroundType == EBackgroundType.DirectOnStackBP then
            self:ClearStaticContainer()
          elseif curBgInfoRow.BackgroundType == EBackgroundType.Image then
            if curBgInfoRow.DisplayAssetPath then
              local imageAssetPathStr = curBgInfoRow.DisplayAssetPath.AssetPathName
              local imageCompUI = Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.BACKROOTLAYER_IMAGEUI, imageAssetPathStr)
              self:AddToStaticContainer(imageCompUI, targetCanvas, true)
              AdjustEdgeFadeEffect(imageCompUI, curBgInfoRow.BackgroundScaleType)
            else
              bResult = false
              logw("curBgInfoRow.DisplayAssetPath is nil", UIName2ID.GetBPPathByID(curStackUINavId))
            end
          elseif curBgInfoRow.BackgroundType == EBackgroundType.CDNImage then
            if curBgInfoRow.CDNUrl then
              local imageCompUI = Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.BACKROOTLAYER_CDNIMAGEUI, curBgInfoRow.CDNUrl, curBgInfoRow.bMatchSize, curBgInfoRow.CDNImageTag)
              self:AddToStaticContainer(imageCompUI, targetCanvas, true)
              AdjustEdgeFadeEffect(imageCompUI, curBgInfoRow.BackgroundScaleType)
            else
              bResult = false
              logw("curBgInfoRow.DisplayAssetPath is nil", UIName2ID.GetBPPathByID(curStackUINavId))
            end
          elseif curBgInfoRow.BackgroundType == EBackgroundType.Media then
            if curBgInfoRow.MediaName and curBgInfoRow.MediaName ~= "None" then
              local imageCompUI = Facade.UIManager:CreateSubUIBindOwner(self, UIName2ID.BACKROOTLAYER_MEDIAUI, curBgInfoRow.MediaName)
              self:AddToStaticContainer(imageCompUI, targetCanvas, true)
              AdjustEdgeFadeEffect(imageCompUI, curBgInfoRow.BackgroundScaleType)
            else
              bResult = false
              logw("curBgInfoRow.MediaName is nil", UIName2ID.GetBPPathByID(curStackUINavId))
            end
          elseif curBgInfoRow.BackgroundType == EBackgroundType.CustomBP then
            if curBgInfoRow.CustomUIName and UIName2ID[curBgInfoRow.CustomUIName] then
              local uiNavId = UIName2ID[curBgInfoRow.CustomUIName]
              if uiNavId then
                local uiSettings = UITable[uiNavId]
                assertlog(uiSettings, "curBgInfoRow.BackgroundType == EBackgroundType.CustomBP, UISettings is nil, Please check UITable, UINavID:" .. uiNavId, UIName2ID.GetNameByID(uiNavId))
                if uiSettings then
                  local fFinishCallback = CreateCallBack(function(self, uiIns)
                    self:AddToStaticContainer(uiIns, targetCanvas)
                  end, self)
                  Facade.UIManager:AsyncCreateSubUI(uiNavId, fFinishCallback, nil, curBgInfoRow.DisplayAssetPath)
                  logw("curBgInfoRow.CustomUIName Add:", curBgInfoRow.CustomUIName, "uiNavId:", uiNavId)
                else
                  bResult = false
                end
              else
                bResult = false
                log("curBgInfoRow.CustomUIName:", curBgInfoRow.CustomUIName, "uiNavId:", uiNavId)
              end
            else
              bResult = false
              log("curBgInfoRow.CustomUIName is nil")
            end
          else
            bResult = false
          end
          if curBgInfoRow.IsBlurVisible then
            self._wtFrameBGBlur:SetVisibility(ESlateVisibility.HitTestInvisible)
            if curBgInfoRow.BlurStrength and self._wtFrameBGBlur.SetBlurStrength then
              self._wtFrameBGBlur:SetBlurStrength(curBgInfoRow.BlurStrength)
              logw("curBgInfoRow.BlurStrength:", curBgInfoRow.BlurStrength)
            end
          else
            self._wtFrameBGBlur:SetVisibility(ESlateVisibility.Hidden)
          end
          log("curBgInfoRow IsBlurVisible:", curBgInfoRow.IsBlurVisible, UIName2ID.GetBPPathByID(curStackUINavId))
          if curBgInfoRow.IsMaskVisible then
            self._wtFrameBGMask:SetVisibility(ESlateVisibility.HitTestInvisible)
          else
            self._wtFrameBGMask:SetVisibility(ESlateVisibility.Hidden)
          end
          if curBgInfoRow.IsCustomPadding and curBgInfoRow.CustomPadding then
            local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(targetContainer)
            if canvasSlot then
              canvasSlot:SetOffsets(curBgInfoRow.CustomPadding)
            end
            logw("curBgInfoRow.CustomPadding update, Left|Top|Right|Bottom:", curBgInfoRow.CustomPadding.X, curBgInfoRow.CustomPadding.Y, curBgInfoRow.CustomPadding.Z, curBgInfoRow.CustomPadding.W, UIName2ID.GetBPPathByID(curStackUINavId))
          else
            local canvasSlot = UWidgetLayoutLibrary.SlotAsCanvasSlot(targetContainer)
            if canvasSlot then
              canvasSlot:SetOffsets(defaultPadding)
            end
            log("curBgInfoRow.CustomPadding is nil, reset", defaultPadding)
          end
          if curBgInfoRow.IsAutoAudio and curBgInfoRow.AudioEventName then
            Facade.SoundManager:PlayUIAudioEvent(curBgInfoRow.AudioEventName)
            log("curBgInfoRow.AudioEventName is Playing by Stack 若音效重复，则去除界面中代码手动播放的音效 @开发同学")
          end
          log("curBgInfoRow IsAutoAudio:", curBgInfoRow.IsAutoAudio, curBgInfoRow.AudioEventName, UIName2ID.GetBPPathByID(curStackUINavId))
        else
          self:ClearStaticContainer()
          self._wtFrameBGBlur:SetVisibility(ESlateVisibility.Hidden)
          self._wtFrameBGMask:SetVisibility(ESlateVisibility.Hidden)
          bResult = false
        end
      else
        bResult = false
        log("BackgroundUI:UpdateBgInfo(curStackUINavId) failed, the UILayer of uisettings must be EUILayer.Stack")
      end
      if curBgInfoRow then
        log("[Update Background BG] curStackUINavId is", curStackUINavId, ", StackBgAssetConfig", curBgInfoRow.BackgroundScaleType, curBgInfoRow.BackgroundType, curBgInfoRow.DisplayAssetPath, curBgInfoRow.IsBlurVisible, curBgInfoRow.CustomUIName, UIName2ID.GetBPPathByID(curStackUINavId))
        self:Show(true, true)
      else
        log("[Update Background BG] curStackUINavId is", curStackUINavId, ", StackBgAssetConfig 无配置", UIName2ID.GetBPPathByID(curStackUINavId))
        self:Hide(true, true)
      end
    else
      bResult = false
      self:Hide(true, true)
      log("[Update Background BG] curStackUINavId is nil, hide background ui")
    end
  else
    bResult = true
    log("[Update Background BG] UpdateBgInfo self.curStackUINavId == curStackUINavId neednt update")
  end
  self:PostUpdateBgInfo(curBgInfoRow, curStackUINavId, bResult)
  self._bUpdating = false
end

-- Original source @BackgroundUI.lua, lines 389-440.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:PostUpdateBgInfo]
BackgroundUI.PostUpdateBgInfo = function(self, curBgInfoRow, curStackUINavId, bResult)
  local bEnableWorldRendering = true
  if curBgInfoRow then
    if curBgInfoRow.backgroundType == EBackgroundType.None then
      bEnableWorldRendering = true
    elseif curBgInfoRow.BackgroundType == EBackgroundType.DirectOnStackBP then
      bEnableWorldRendering = false
    elseif curBgInfoRow.backgroundType == EBackgroundType.Image then
      bEnableWorldRendering = curBgInfoRow.IsForceRenderingWorld or false
    elseif curBgInfoRow.backgroundType == EBackgroundType.CDNImage then
      bEnableWorldRendering = curBgInfoRow.IsForceRenderingWorld or false
    elseif curBgInfoRow.backgroundType == EBackgroundType.Media then
      bEnableWorldRendering = true
    elseif curBgInfoRow.backgroundType == EBackgroundType.CustomBP then
      bEnableWorldRendering = curBgInfoRow.IsForceRenderingWorld
    end
    self.curBgType = curBgInfoRow.backgroundType
  else
    bEnableWorldRendering = true
    self.curBgType = EBackgroundType.None
  end
  local UIConfig = UITable[curStackUINavId]
  if UIConfig and UIConfig.bEnableWorldRendering ~= nil then
    bEnableWorldRendering = UIConfig.bEnableWorldRendering
  end
  Facade.UIManager:SetEnableWorldRendering(bEnableWorldRendering)
  if not VersionUtil.IsShipping() then
    logw("[bEnableWorldRendering Debug] BackgroundUI:PostUpdateBgInfo curStackUINavId ", curStackUINavId, ", bEnableWorldRendering", bEnableWorldRendering)
  end
  self._cacheEnableWorldRendering = bEnableWorldRendering
  if not bResult then
    self:ClearStaticContainer()
    self.curStackUINavId = nil
  else
    self.curStackUINavId = curStackUINavId
  end
  local dynamicInfo = self._mapUINavID2DynamicInfo[curStackUINavId]
  if dynamicInfo then
    if dynamicInfo.params and dynamicInfo.params.n > 0 then
      self:UpdateBgDynamicInfo(unpack(dynamicInfo.params, 1, dynamicInfo.params.n))
    else
      self._mapUINavID2DynamicInfo[curStackUINavId] = nil
    end
  end
end

-- Original source @BackgroundUI.lua, lines 442-454.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:ManuelRefreshBgComp]
BackgroundUI.ManuelRefreshBgComp = function(self, uiNavId, ...)
  local dynamicInfo = {
    params = {
      ...
    }
  }
  self._mapUINavID2DynamicInfo[uiNavId] = dynamicInfo
  dynamicInfo.params.n = select("#", ...)
  if not self._bUpdating then
    self:UpdateBgDynamicInfo(...)
    log("[Update Background BG] 手动更新背景信息")
  else
    log("[Update Background BG] 正在栈UI刷新中，仅仅注册")
  end
end

-- Original source @BackgroundUI.lua, lines 456-484.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:UpdateBgDynamicInfo]
BackgroundUI.UpdateBgDynamicInfo = function(self, ...)
  if not hasdestroy(self._curBgContentUI) and self.curBgType then
    if self.curBgType == EBackgroundType.None or self.curBgType == EBackgroundType.DirectOnStackBP then
    elseif self.curBgType == EBackgroundType.Image then
      if self._curBgContentUI.RefreshComp then
        self._curBgContentUI:RefreshComp(...)
        log("ManuelRefreshBgComp EBackgroundType.Image")
      end
    elseif self.curBgType == EBackgroundType.CDNImage then
      if self._curBgContentUI.RefreshComp then
        self._curBgContentUI:RefreshComp(...)
        log("ManuelRefreshBgComp EBackgroundType.CDNImage")
      end
    elseif self.curBgType == EBackgroundType.Media then
      if self._curBgContentUI.RefreshComp then
        self._curBgContentUI:RefreshComp(...)
        log("ManuelRefreshBgComp EBackgroundType.Media")
      end
    elseif self.curBgType == EBackgroundType.CustomBP and self._curBgContentUI.RefreshComp then
      self._curBgContentUI:RefreshComp(...)
      log("ManuelRefreshBgComp EBackgroundType.CustomBP")
    end
  else
    logw("self._curBgContentUI is nil")
  end
end

-- Original source @BackgroundUI.lua, lines 486-491.
-- First live path: PRIMARY.package.loaded[string:DFM.YxFramework.Managers.UI.Layer.BackRoot.BackgroundUI][string:RecoverStackWorldRendering]
BackgroundUI.RecoverStackWorldRendering = function(self)
  if self._cacheEnableWorldRendering ~= nil then
    logframe("RecoverStackWorldRendering", self._cacheEnableWorldRendering)
    Facade.UIManager:SetEnableWorldRendering(self._cacheEnableWorldRendering)
  end
end

return BackgroundUI
