-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI
-- Debug sources: @GuideHDPopWindowUI.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideHDPopWindowUI = {}

-- Original source @GuideHDPopWindowUI.lua, lines 22-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_UpdateShow].<upvalue:log>
GuideHDPopWindowUI.UpdateShow = function(...)
  loginfo("[GuideHDPopWindowUI]", ...)
end

-- Original source @GuideHDPopWindowUI.lua, lines 23-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_PreloadResources].<upvalue:warn>
GuideHDPopWindowUI.PreloadResources = function(...)
  logwarning("[GuideHDPopWindowUI]", ...)
end

-- Original source @GuideHDPopWindowUI.lua, lines 24-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_UpdateShow].<upvalue:err>
GuideHDPopWindowUI.UpdateShow__L24_24 = function(...)
  logerror("[GuideHDPopWindowUI]", ...)
end

-- Original source @GuideHDPopWindowUI.lua, lines 26-48.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:Ctor]
GuideHDPopWindowUI.Ctor = function(self)
  self._wtRootCanvas = self:Wnd("DFCanvasPanel_141", UIWidgetBase)
  self._wtTitle = self:Wnd("wtTitle", UITextBlock)
  self._wtContentImg = self:Wnd("wtContentImg", UIImage)
  self._wtMediaImage = self:Wnd("wtMediaImage", UIMediaImage)
  self._wtDesc = self:Wnd("wtDesc", UITextBlock)
  self._wtTabSummary = self:Wnd("WBP_TopBarHD_InputSummary", InputSummaryItemHD)
  self._wtTabSummary:EnableAutoSetVisibility(false)
  self._wtNamedSlot = self:Wnd("wtNamedSlot", UIWidgetBase)
  self._wtBtnPre = self:Wnd("wtBtnPre", UIButton)
  self._wtBtnPre:Event("OnClicked", self._OnBtnPreClick, self)
  self._wtBtnNext = self:Wnd("wtBtnNext", UIButton)
  self._wtBtnNext:Event("OnClicked", self._OnBtnNextClick, self)
  self._wtDotBox = self:Wnd("wtDotWrap", UILightWidget)
  self._DotIns = {}
  self._wtGamepadSwitchIcon = self:Wnd("WBP_CommonKeyIconBox", UIWidgetBase)
  self:Reset()
end

-- Original source @GuideHDPopWindowUI.lua, lines 52-64.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:Reset]
GuideHDPopWindowUI.Reset = function(self)
  self._showData = nil
  if self._hActionGuideSkip then
    self:RemoveInputActionBinding(self._hActionGuideSkip)
    self._hActionGuideSkip = nil
  end
  self._bSelfActive = false
  self._videoName = nil
  self._callbackOnEnd = nil
  self._curIdx = 1
  self._bWaitImgLoad = false
  self._bEnableSelfInput = true
end

-- Original source @GuideHDPopWindowUI.lua, lines 66-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:RecycleSelf]
GuideHDPopWindowUI.RecycleSelf = function(self)
  self:Hide()
  if self._bSelfActive then
    Module.Guide.Field:ReturnCacheSubUI(UIName2ID.GuideHDPopWindowUI, self)
    self._bSelfActive = false
  end
end

-- Original source @GuideHDPopWindowUI.lua, lines 74-75.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:OnOpen]
GuideHDPopWindowUI.OnOpen = function(self)
end

-- Original source @GuideHDPopWindowUI.lua, lines 77-88.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:OnClose]
GuideHDPopWindowUI.OnClose = function(self)
  self._bClose = true
  self:_StopMedia()
  if self._hActionGuideSkip then
    self:RemoveInputActionBinding(self._hActionGuideSkip)
    self._hActionGuideSkip = nil
    Module.Guide:SetGuideInputGate("GuideHDPopWindowUI", false)
  end
end

-- Original source @GuideHDPopWindowUI.lua, lines 90-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:SetData]
GuideHDPopWindowUI.SetData = function(self, showData)
  if not showData then
    return
  end
  self._showData = showData
  self._callbackOnEnd = showData.callbackOnEnd
end

-- Original source @GuideHDPopWindowUI.lua, lines 97-130.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:OnShowBegin]
GuideHDPopWindowUI.OnShowBegin = function(self)
  self:_StopMedia()
  self._bSelfActive = true
  self:_InitDots()
  self:_UpdateShow()
  self:_PreloadResources(1, #self._showData.descInfo)
  self._hActionGuideSkip = self:AddInputActionBinding("GuideSkip", EInputEvent.IE_Pressed, self._OnSkipBtnClick, self, EDisplayInputActionPriority.UI_Guide)
  self:_EnableGamepadFeature()
  Module.Guide:SetGuideInputGate("GuideHDPopWindowUI", true)
  Module.Guide:WantInputMode_UIOnly(GetGameInstance(), "GuideHDPopWindowUI", true, false)
  if IsHD() then
    WidgetUtil.SetFreeAnalogCursorIsBlocked(self, true)
  end
  Facade.SoundManager:PlayUIAudioEvent(DFMAudioRes.UI_Tutorial_Popup_Large)
  self:SetRenderOpacity(Module.Guide:GetGuideUIState(UIName2ID.GuideHDPopWindowUI) and 1 or 0)
  self:_PlayAudio()
end

-- Original source @GuideHDPopWindowUI.lua, lines 133-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_EnableGamepadFeature]
GuideHDPopWindowUI.EnableGamepadFeature = function(self)
  if not self._OnNotifyInputTypeChangedHandle then
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
    local curInputType = WidgetUtil.GetCurrentInputType()
    self:_OnInputTypeChanged(curInputType)
  end
  if not self._ThumbStickRight then
    self._ThumbStickRight = self:AddInputActionBinding("GuideHDPopWindow_Right_Gamepad", EInputEvent.IE_Pressed, self._OnBtnNextClick, self, EDisplayInputActionPriority.UI_Guide)
  end
  if not self._ThumbStickLeft then
    self._ThumbStickLeft = self:AddInputActionBinding("GuideHDPopWindow_Left_Gamepad", EInputEvent.IE_Pressed, self._OnBtnPreClick, self, EDisplayInputActionPriority.UI_Guide)
  end
  WidgetUtil.EnableDynamicNavConfig(WidgetUtil.EUINavDynamicType.NoDpad_NoA, self)
end

-- Original source @GuideHDPopWindowUI.lua, lines 156-196.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_DisableGamepadFeature]
GuideHDPopWindowUI.DisableGamepadFeature = function(self)
  if not IsHD() then
    return
  end
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
  if self._ThumbStickRight then
    self:RemoveInputActionBinding(self._ThumbStickRight)
    self._ThumbStickRight = nil
  end
  if self._ThumbStickLeft then
    self:RemoveInputActionBinding(self._ThumbStickLeft)
    self._ThumbStickLeft = nil
  end
  if self._wtNavGroup then
    WidgetUtil.RemoveNavigationGroup(self)
    self._wtNavGroup = nil
  end
  WidgetUtil.DisableDynamicNavConfigsbyWidget(self)
end

-- Original source @GuideHDPopWindowUI.lua, lines 198-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_OnInputTypeChanged]
GuideHDPopWindowUI.OnInputTypeChanged = function(self, inputType)
  if IsHD() then
    self:_RefreshShowData()
    self:_UpdateShow()
  end
end

-- Original source @GuideHDPopWindowUI.lua, lines 206-234.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_RefreshShowData]
GuideHDPopWindowUI.RefreshShowData = function(self)
  if not self._showData or not self._showData.popWindowId then
    return
  end
  local guidePopWindowConfig = GuideConfig.TableGuidePopWindowConfig[self._showData.popWindowId]
  if not guidePopWindowConfig then
    return
  end
  local cfgDescInfoList = GuideLogic.GetRealPopWindowDesc(guidePopWindowConfig)
  local newDescInfo = {}
  for _, cfgDescInfo in ipairs(cfgDescInfoList) do
    local descInfo = {}
    descInfo.title = cfgDescInfo.Title
    descInfo.descText = cfgDescInfo.DescText
    descInfo.exContentType = cfgDescInfo.ExContentType
    descInfo.exContentParams = {}
    for _, param in ipairs(cfgDescInfo.ExContentParams) do
      table.insert(descInfo.exContentParams, param)
    end
    descInfo.Image = cfgDescInfo.Image
    table.insert(newDescInfo, descInfo)
  end
  self._showData.descInfo = newDescInfo
  if self._curIdx > #newDescInfo then
    self._curIdx = #newDescInfo
  end
  if self._curIdx < 1 then
    self._curIdx = 1
  end
end

-- Original source @GuideHDPopWindowUI.lua, lines 239-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:OnHide]
GuideHDPopWindowUI.OnHide = function(self)
  self:_StopMedia()
  GuideUILogic.GetPopWindowStub():ClearAllResRefs()
  self:RemoveAllLuaEvent()
  if self._hActionGuideSkip then
    self:RemoveInputActionBinding(self._hActionGuideSkip)
    self._hActionGuideSkip = nil
    Module.Guide:SetGuideInputGate("GuideHDPopWindowUI", false)
  end
  Module.Guide:WantInputMode_UIOnly(GetGameInstance(), "GuideHDPopWindowUI", false, false)
  if IsHD() then
    WidgetUtil.SetFreeAnalogCursorIsBlocked(self, false)
  end
  self:_DisableGamepadFeature()
end

-- Original source @GuideHDPopWindowUI.lua, lines 259-261.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:OnInitExtraData]
GuideHDPopWindowUI.OnInitExtraData = function(self, showData)
  self:SetData(showData)
end

-- Original source @GuideHDPopWindowUI.lua, lines 263-331.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_UpdateShow]
GuideHDPopWindowUI.UpdateShow__L263_331 = function(self)
  self._wtMediaImage:SetVisibility(ESlateVisibility.Collapsed)
  self._wtContentImg:SetVisibility(ESlateVisibility.Collapsed)
  self._wtNamedSlot:SetVisibility(ESlateVisibility.Collapsed)
  self._wtNamedSlot:ClearChildren()
  self._bWaitImgLoad = false
  if not self._showData then
    return
  end
  if not self._showData.descInfo then
    return
  end
  log("GuidePopWindowUI:_UpdateShow()", self._curIdx, #self._showData.descInfo)
  if self._curIdx < 1 or self._curIdx > #self._showData.descInfo then
    return
  end
  self:_StopMedia()
  local descInfo = self._showData.descInfo[self._curIdx]
  self._wtTitle:SetText(descInfo.title)
  if descInfo.exContentType == GuideConfig.EGuidePopWindowItemExContentType.Image then
    self:_LoadImage(descInfo)
  elseif descInfo.exContentType == GuideConfig.EGuidePopWindowItemExContentType.Video then
    local videoName = descInfo.exContentParams[1]
    log("GuidePopWindowUI show video ", videoName)
    self._wtMediaImage:Visible()
    self._videoName = videoName
    self:_PlayMedia()
  elseif descInfo.exContentType == GuideConfig.EGuidePopWindowItemExContentType.SubWBP then
    local subWbpTable = GuideConfig.TableGuideWBPConfig[descInfo.exContentParams[1]]
    if subWbpTable then
      local wbpPath = subWbpTable.WBPPath
      wbpPath = REGION_OVERSEAS and GuideUILogic.GetGuideSubWBPPath(subWbpTable) or wbpPath
      loginfo("_UpdateShow SubWBP", wbpPath and wbpPath.AssetPathName)
      GuideUILogic.CreateUI(self, wbpPath, function(uiIns)
        if hasdestroy(uiIns) then
          err("_LoadSubBP in creation uiIns is destroyed")
          return
        end
        self._wtNamedSlot:SetVisibility(ESlateVisibility.Visible)
        self._wtNamedSlot:AddChild(uiIns)
      end)
    end
  else
    assert(false, "please contact developer for supportting...")
  end
  self._wtDesc:SetText(descInfo.descText)
  self:_UpdateDotsAndBtn()
end

-- Original source @GuideHDPopWindowUI.lua, lines 333-386.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_PreloadResources]
GuideHDPopWindowUI.PreloadResources__L333_386 = function(self, l, r)
  local assetPaths = {}

  local function insertSubWBP(subWbpTableIdx)
    local subWbpTable = GuideConfig.TableGuideWBPConfig[subWbpTableIdx]
    if subWbpTable then
      local path = subWbpTable.WBPPath.AssetPathName .. "_C"
      path = REGION_OVERSEAS and GuideUILogic.GetGuideSubWBPClassPath(subWbpTable) or path
      log("preload sub ui", path)
      table.insert(assetPaths, path)
    else
      err("could not find subWBP config", subWbpTableIdx)
    end
  end

  local function tryInsertImage(imagePath)
    if imagePath and imagePath ~= "" then
      table.insert(assetPaths, imagePath)
    else
      warn("GuidePopWindowUI:_PreloadShowResources imagePath is nil or empty")
    end
  end

  for idx = l, r do
    local descInfo = self._showData.descInfo[idx]
    if descInfo.exContentType == GuideConfig.EGuidePopWindowItemExContentType.Image then
      tryInsertImage(FLuaHelper.SoftObjectPtrToString(descInfo.Image))
    elseif descInfo.exContentType == GuideConfig.EGuidePopWindowItemExContentType.Video then
    elseif descInfo.exContentType == GuideConfig.EGuidePopWindowItemExContentType.SubWBP then
      insertSubWBP(descInfo.exContentParams[1])
    elseif descInfo.exContentType == GuideConfig.EGuidePopWindowItemExContentType.FullScreenVideo then
      tryInsertImage(FLuaHelper.SoftObjectPtrToString(descInfo.Image))
    end
  end
  Facade.ResourceManager:AsyncLoadResources(GuideUILogic.GetPopWindowStub(), assetPaths, function(mapPath2ResIns)
    for path, resIns in pairs(mapPath2ResIns) do
      if hasdestroy(resIns) then
        warn("PreloadResources failed, resource is invalid", path)
      else
        log("PreloadResources success", path)
      end
    end
  end)
end

-- Original source @GuideHDPopWindowUI.lua, lines 389-423.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_LoadImage]
GuideHDPopWindowUI.LoadImage = function(self, descInfo)
  self._bWaitImgLoad = true
  self._wtContentImg:SetVisibility(ESlateVisibility.Collapsed)
  local descImage = FLuaHelper.SoftObjectPtrToString(descInfo.Image)
  local bAutoResize = true

  local function OnImageLoadFinished(imageAsset)
    if not hasdestroy(imageAsset) then
      local classname = LAI.GetObjectClassName(imageAsset)
      if classname == "PaperSprite" then
        self._wtContentImg:SetBrushFromAtlasInterface(imageAsset, false)
        if bAutoResize then
          self._wtContentImg:SetBrushSize(imageAsset.BakedSourceDimension)
        end
      else
        self._wtContentImg:SetBrushFromTexture(imageAsset, false)
      end
      if self._bWaitImgLoad then
        self._wtContentImg:SetVisibility(ESlateVisibility.Visible)
      else
        logwarning("GuidePopWindowUI img finish load,but not show now", self._curIdx)
      end
    end
    self._bWaitImgLoad = false
  end

  Facade.ResourceManager:AsyncLoadResource(GuideUILogic.GetPopWindowStub(), descImage, function(mapPath2ResIns)
    local imageAsset = mapPath2ResIns[descImage]
    OnImageLoadFinished(imageAsset)
  end)
end

-- Original source @GuideHDPopWindowUI.lua, lines 425-444.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_OnSkipBtnClick]
GuideHDPopWindowUI.OnSkipBtnClick = function(self)
  if not self._bEnableSelfInput then
    loginfo("GuideHDPopWindowUI:_OnSkipBtnClick, cur disable self input")
  end
  if self._showData and self._showData.descInfo and self._curIdx + 1 <= #self._showData.descInfo then
    self._curIdx = self._curIdx + 1
    self:_UpdateShow()
    self:PlayWidgetAnim(self.Amina_qiehuan)
    return
  end
  if self._callbackOnEnd then
    self._callbackOnEnd(GuideConfig.EPopWindowUICloseReason.CloseBtnClicked)
    return
  end
  self:RecycleSelf()
end

-- Original source @GuideHDPopWindowUI.lua, lines 446-449.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_OnMediaPlayEnd]
GuideHDPopWindowUI.OnMediaPlayEnd = function(self)
  self._wtMediaImage.OnMediaPlayEnd:Clear()
  self:_PlayMedia()
end

-- Original source @GuideHDPopWindowUI.lua, lines 451-454.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_PlayMedia]
GuideHDPopWindowUI.PlayMedia = function(self)
  if not self._videoName then
    return
  end
  self._wtMediaImage:Play(self._videoName)
end

-- Original source @GuideHDPopWindowUI.lua, lines 456-460.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_StopMedia]
GuideHDPopWindowUI.StopMedia = function(self)
  if not self._videoName then
    return
  end
  self._wtMediaImage:StopMedia(true)
  self._videoName = nil
end

-- Original source @GuideHDPopWindowUI.lua, lines 462-472.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_OnBtnNextClick]
GuideHDPopWindowUI.OnBtnNextClick = function(self)
  if self._showData and self._showData.descInfo then
    if self._curIdx >= #self._showData.descInfo then
      return
    end
    self._curIdx = self._curIdx + 1
    self:_UpdateShow()
    self:PlayWidgetAnim(self.Amina_qiehuan)
  end
end

-- Original source @GuideHDPopWindowUI.lua, lines 474-484.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_OnBtnPreClick]
GuideHDPopWindowUI.OnBtnPreClick = function(self)
  if self._showData and self._showData.descInfo then
    if self._curIdx < 2 then
      return
    end
    self._curIdx = self._curIdx - 1
    self:_UpdateShow()
    self:PlayWidgetAnim(self.Amina_qiehuan)
  end
end

-- Original source @GuideHDPopWindowUI.lua, lines 486-511.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_InitDots]
GuideHDPopWindowUI.InitDots = function(self)
  self._DotIns = {}
  self._wtDotBox:ClearChildren()
  Facade.UIManager:ClearSubUIByParent(self, self._wtDotBox)
  self._wtDotBox:SetVisibility(ESlateVisibility.Collapsed)
  self._wtBtnNext:SetVisibility(ESlateVisibility.Collapsed)
  self._wtBtnPre:SetVisibility(ESlateVisibility.Collapsed)
  if not (self._showData and self._showData.descInfo) or #self._showData.descInfo <= 1 then
    return
  end
  self._wtDotBox:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  local len = #self._showData.descInfo
  for i = 1, len do
    local weakUIIns = Facade.UIManager:AddSubUI(self, UIName2ID.DFButtonCarousel2, self._wtDotBox)
    local ins = getfromweak(weakUIIns)
    if ins then
      table.insert(self._DotIns, weakUIIns)
      if IsHD() then
        ins:Event("OnClicked", self._OnClickedDot, self, i)
      end
    end
  end
end

-- Original source @GuideHDPopWindowUI.lua, lines 513-542.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_UpdateDotsAndBtn]
GuideHDPopWindowUI.UpdateDotsAndBtn = function(self)
  self._wtGamepadSwitchIcon:Hidden()
  if self._showData and self._showData.descInfo then
    local totalNum = #self._showData.descInfo
    self._wtTabSummary:SetData(totalNum <= self._curIdx and "GuideSkip" or "GuideNext")
    if WidgetUtil.IsGamepad() and 1 < totalNum then
      self._wtGamepadSwitchIcon:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      self._wtGamepadSwitchIcon:InitByDisplayInputActionName("GuideHDPopWindow_RightStick_Gamepad", true, 0, false)
    else
      self._wtGamepadSwitchIcon:Hidden()
    end
    for idx, dotWeakIns in ipairs(self._DotIns) do
      local dotIns = getfromweak(dotWeakIns)
      if idx == self._curIdx then
        dotIns:SetStyle(1)
      else
        dotIns:SetStyle(0)
      end
    end
    self._wtBtnNext:SetVisibility(totalNum <= self._curIdx and ESlateVisibility.Collapsed or ESlateVisibility.Visible)
    self._wtBtnPre:SetVisibility(self._curIdx < 2 and ESlateVisibility.Collapsed or ESlateVisibility.Visible)
  end
end

-- Original source @GuideHDPopWindowUI.lua, lines 544-554.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_OnClickedDot]
GuideHDPopWindowUI.OnClickedDot = function(self, idx)
  if self._showData and self._showData.descInfo then
    if idx > #self._showData.descInfo or idx < 1 then
      return
    end
    self._curIdx = idx
    self:_UpdateShow()
    self:PlayWidgetAnim(self.Amina_qiehuan)
  end
end

-- Original source @GuideHDPopWindowUI.lua, lines 556-562.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_PlayAudio]
GuideHDPopWindowUI.PlayAudio = function(self)
  if not self._showData then
    return
  end
  local audioEvent = self._showData.audio
  if audioEvent then
    Facade.SoundManager:PlayGuideAudio(audioEvent)
  end
end

-- Original source @GuideHDPopWindowUI.lua, lines 564-566.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_OnGuideDataPause]
GuideHDPopWindowUI.OnGuideDataPause = function(self)
  self._wtRootCanvas:Collapsed()
end

-- Original source @GuideHDPopWindowUI.lua, lines 568-570.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_OnGuideDataRestart]
GuideHDPopWindowUI.OnGuideDataRestart = function(self)
  self._wtRootCanvas:SelfHitTestInvisible()
end

-- Original source @GuideHDPopWindowUI.lua, lines 572-587.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:SetInputState]
GuideHDPopWindowUI.SetInputState = function(self, bEnableSelfInput)
  loginfo("GuideHDPopWindowUI:SetInputState", bEnableSelfInput, self._bSelfActive, self._bEnableSelfInput)
  if self._bSelfActive then
    self._bEnableSelfInput = bEnableSelfInput
    Module.Guide:SetGuideInputGate("GuideHDPopWindowUI", bEnableSelfInput)
    if bEnableSelfInput then
      self:_RemoveInputBinding()
      self._hActionGuideSkip = self:AddInputActionBinding("GuideSkip", EInputEvent.IE_Pressed, self._OnSkipBtnClick, self, EDisplayInputActionPriority.UI_Guide)
    else
      self:_RemoveInputBinding()
    end
  end
end

-- Original source @GuideHDPopWindowUI.lua, lines 589-594.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDPopWindowUI][string:_RemoveInputBinding]
GuideHDPopWindowUI.RemoveInputBinding = function(self)
  if self._hActionGuideSkip then
    self:RemoveInputActionBinding(self._hActionGuideSkip)
    self._hActionGuideSkip = nil
  end
end

return GuideHDPopWindowUI
