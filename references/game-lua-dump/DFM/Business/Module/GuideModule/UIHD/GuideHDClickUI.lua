-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI
-- Debug sources: @GuideHDClickUI.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideHDClickUI = {}

-- Original source @GuideHDClickUI.lua, lines 26-28.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:_RemoveTickTimer].<upvalue:log>
GuideHDClickUI.RemoveTickTimer = function(...)
  loginfo("[GuideHDClickUI]", ...)
end

-- Original source @GuideHDClickUI.lua, lines 30-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:Ctor]
GuideHDClickUI.Ctor = function(self)
  self._wtNoSwallowArea = self:Wnd("_wtNoSwallowArea", UIWidgetBase)
  self._wtRoot = self:Wnd("CanvasPanel_0", UIWidgetBase)
  self._wtClickItem = self:Wnd("WBP_Guide_Tips_PC", UIWidgetBase)
  self._wtClickItem1 = self:Wnd("WBP_Guide_Tips_PC_1", UIWidgetBase)
  self._wtClickItem2 = self:Wnd("WBP_Guide_Tips_PC_2", UIWidgetBase)
  self._btnList = {}
  self._btnList[1] = self._wtClickItem
  self._btnList[2] = self._wtClickItem1
  self._btnList[3] = self._wtClickItem2
  self:Reset()
end

-- Original source @GuideHDClickUI.lua, lines 47-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:Reset]
GuideHDClickUI.Reset = function(self)
  self._showData = nil
  self._bSelfActive = false
  self._callbackOnEnd = nil
  self._bMaskLoadFinished = false
  self._bHaveBg = false
  self._bNoMask = false
  local idx = 0
  while idx < MASK_SLOT_TOTAL do
    self._wtNoSwallowArea:SetMaskPosSizeXYZW(idx, 0, 0, 0, 0)
    self._wtNoSwallowArea:EnableMaskClickClip(idx, false)
    idx = idx + 1
  end
  self._wtClickItem:SetRenderOpacity(0)
  self._wtClickItem1:SetRenderOpacity(0)
  self._wtNoSwallowArea:SetRenderOpacity(0)
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
  self._wtRoot:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
end

-- Original source @GuideHDClickUI.lua, lines 71-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:RecycleSelf]
GuideHDClickUI.RecycleSelf = function(self)
  self:Hide()
  if self._bSelfActive then
    Module.Guide.Field:ReturnCacheSubUI(UIName2ID.GuideHDClickUI, self)
    self._bSelfActive = false
  end
end

-- Original source @GuideHDClickUI.lua, lines 79-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:OnOpen]
GuideHDClickUI.OnOpen = function(self)
end

-- Original source @GuideHDClickUI.lua, lines 82-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:_OnPopUIChanged]
GuideHDClickUI.OnPopUIChanged = function(self, lastPopUIIdx, bModal)
  log("GuideHDClickUI:OnPopUIChanged", lastPopUIIdx, bModal, self._showData and self._showData.bAutoHideOnPopUIChange)
  if 0 < lastPopUIIdx and bModal then
    if self._showData and self._showData.bAutoHideOnPopUIChange then
      self._wtRoot:SetVisibility(ESlateVisibility.Collapsed)
    else
      self._wtRoot:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
    end
  else
    self._wtRoot:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  end
end

-- Original source @GuideHDClickUI.lua, lines 100-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:OnClose]
GuideHDClickUI.OnClose = function(self)
  self._bClose = true
  self:_RemoveTickTimer()
  Module.Guide:SetGuideInputGate("GuideHDClickUI", false)
  Module.Guide:WantInputMode_UIOnly(GetGameInstance(), "GuideHDClickUI", false, false)
end

-- Original source @GuideHDClickUI.lua, lines 109-113.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:SetData]
GuideHDClickUI.SetData = function(self, showData)
  if not showData then
    return
  end
  self._showData = showData
  self._callbackOnEnd = showData.callbackOnEnd
end

-- Original source @GuideHDClickUI.lua, lines 115-167.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:OnShowBegin]
GuideHDClickUI.OnShowBegin = function(self)
  self:AddLuaEvent(Module.Guide.Config.EGuideEvent.evtPopUIChanged, self._OnPopUIChanged, self)
  self._wtRoot:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  local popCtrl = Facade.UIManager:GetLayerControllerByType(EUILayer.Pop)
  log("GuideHDClickUI:OnShowBegin", self._showData, self._showData and self._showData.bAutoHideOnPopUIChange, popCtrl)
  if popCtrl:GetModalState() == true and popCtrl:IsPopUIExist() and self._showData and self._showData.bAutoHideOnPopUIChange then
    log("GuideHDClickUI:OnShowBegin pop ui exist -> hide self")
    self._wtRoot:SetVisibility(ESlateVisibility.Collapsed)
  end
  self._bSelfActive = true
  local clickDataNum = #self._showData.clipDataList
  for idx, btn in pairs(self._btnList) do
    if idx > clickDataNum then
      btn:SetVisibility(ESlateVisibility.Collapsed)
    else
      btn:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
      btn:SetRenderOpacity(0)
    end
  end
  self:_UpdateShow()
  self:_AddTickTimer()
  Module.Guide:SetGuideInputGate("GuideHDClickUI", true)
  Module.Guide:WantInputMode_UIOnly(GetGameInstance(), "GuideHDClickUI", true, false)
  self:_PlayAudio()
  self._bNoMask = self._showData.options & GuideConfig.EGuideClickConfigOption.NoMask ~= 0
  if IsHD() then
    if not self._OnNotifyInputTypeChangedHandle then
      self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._handleInputTypeChanged, self))
    end
    self:_handleInputTypeChanged(WidgetUtil.GetCurrentInputType())
  end
end

-- Original source @GuideHDClickUI.lua, lines 169-213.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:_handleInputTypeChanged]
GuideHDClickUI.handleInputTypeChanged = function(self, inputType)
  if not IsHD() then
    return
  end
  if self._showData then
    local clickCfg = Module.Guide.Config.TableGuideClickConfig[self._showData.clickID]
    if clickCfg then
      self._showData.tipsText = GuideLogic.GetRealClickTipsText(clickCfg)
    end
  end
  self:_UpdateShow()
  if WidgetUtil.IsGamepad() then
    Module.Guide:SetGuideInputGate("GuideHDClickUI", false)
    if not self._bNoMask then
      local navBtns = {}
      if self._showData and self._showData.clipDataList then
        local clickDataNum = #self._showData.clipDataList
        for idx = 1, math.min(clickDataNum, #self._btnList) do
          local btn = self._btnList[idx]
          if btn and not hasdestroy(btn) and btn._wtButton then
            table.insert(navBtns, btn._wtButton)
          end
        end
      end
      if 0 < #navBtns then
        Module.Guide.Config.EGuideEvent.evtGuideNavChanged:Invoke("add", "GuideHDClickUI", navBtns)
      end
    end
  else
    Module.Guide.Config.EGuideEvent.evtGuideNavChanged:Invoke("remove", "GuideHDClickUI")
    if self._bNoMask then
      Module.Guide:SetGuideInputGate("GuideHDClickUI", false)
    else
      Module.Guide:SetGuideInputGate("GuideHDClickUI", true)
    end
  end
end

-- Original source @GuideHDClickUI.lua, lines 215-222.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:OnHideBegin]
GuideHDClickUI.OnHideBegin = function(self)
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
  WidgetUtil.SetFreeAnalogCursorIsBlocked(self, false)
end

-- Original source @GuideHDClickUI.lua, lines 224-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:OnHide]
GuideHDClickUI.OnHide = function(self)
  self:_PauseTickTimer()
  self:RemoveAllLuaEvent()
  Module.Guide:SetGuideInputGate("GuideHDClickUI", false)
  Module.Guide:WantInputMode_UIOnly(GetGameInstance(), "GuideHDClickUI", false, false)
end

-- Original source @GuideHDClickUI.lua, lines 234-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:OnInitExtraData]
GuideHDClickUI.OnInitExtraData = function(self, showData)
  self:SetData(showData)
end

-- Original source @GuideHDClickUI.lua, lines 238-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:_UpdateShow]
GuideHDClickUI.UpdateShow = function(self)
  if not self._showData then
    return
  end
  local bShowClickText = self._showData.tipsText and self._showData.tipsText ~= ""
  log("GuideHDClickUI:_UpdateShow", self._bNoMask)
  if WidgetUtil.IsGamepad() or self._bNoMask then
    self._wtNoSwallowArea:SetVisibility(ESlateVisibility.Collapsed)
  else
    self._wtNoSwallowArea:SetVisibility(ESlateVisibility.Visible)
  end
  self._wtClickItem:TextVisible(bShowClickText)
  self._wtClickItem:SetTipsText(self._showData.tipsText)
  local bHDNoDefaultIcon = self._showData.options & GuideConfig.EGuideClickConfigOption.HDNoDefaultIcon ~= 0
  if bHDNoDefaultIcon or WidgetUtil.IsGamepad() then
    self._wtClickItem:IconVisible(ESlateVisibility.Collapsed)
  else
    self._wtClickItem:IconVisible(ESlateVisibility.HitTestInvisible)
  end
  self._wtClickItem1:TextVisible(false)
  self._wtClickItem2:TextVisible(false)
  self._wtClickItem1:IconVisible(ESlateVisibility.Collapsed)
  self._wtClickItem2:IconVisible(ESlateVisibility.Collapsed)
  local maskBg
  if self._showData.maskBg and self._showData.maskBg ~= "" then
    maskBg = self._showData.maskBg
    self._bHaveBg = true
  else
    maskBg = GuideConfig.DefaultMaskTexturePath
    self._bHaveBg = false
  end

  local function _afterLoadTexture(imageAsset)
    self._wtNoSwallowArea:SetBgImage(imageAsset, true)
    self:_InitClickItemPosAndSize()
  end

  GuideLogic.StaticAsyncSetImagePath(maskBg, _afterLoadTexture)
end

-- Original source @GuideHDClickUI.lua, lines 292-294.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:_UpdateTipsPosType]
GuideHDClickUI.UpdateTipsPosType = function(self, btn)
  btn:SetCppValue("TipsPosType", self._showData.tipsPosType >= 10 and self._showData.tipsPosType - 10 + 1 or 0)
end

-- Original source @GuideHDClickUI.lua, lines 296-442.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:_InitClickItemPosAndSize]
GuideHDClickUI.InitClickItemPosAndSize = function(self)
  if not self._showData then
    return
  end
  local clipDataList = self._showData.clipDataList
  local clipCount = 0
  local maxBtnCount = #self._btnList
  for idx, data in ipairs(clipDataList) do
    if idx > maxBtnCount or idx > CONTENT_SLOT_COUNT then
      break
    end
    local curBtn = self._btnList[idx]
    local slotIdx = TOPBAR_SLOT_COUNT + idx - 1
    
    local function _afterLoadTexture(imageAsset)
      if not self._bSelfActive then
        return
      end
      self._bMaskLoadFinished = true
      local offsetLeft, offsetRight, offsetTop, offsetBottom = 0, 0, 0, 0
      if data.uiOffset then
        offsetTop = data.uiOffset[1] or 0
        offsetBottom = data.uiOffset[2] or 0
        offsetLeft = data.uiOffset[3] or 0
        offsetRight = data.uiOffset[4] or 0
      end
      local triangleOffsetX, triangleOffsetY = 0, 0
      if data.triangleUIOffset then
        triangleOffsetX = data.triangleUIOffset[1] or 0
        triangleOffsetY = data.triangleUIOffset[2] or 0
      end
      local globalPos, globalSize = GuideLogic.GetGlobalPosAndSizeByWidget(data.targetWidget)
      local localPos, _ = GuideLogic.GetLocalPosAndSize(curBtn:GetParent(), globalPos, globalSize)
      local _, localSize = GuideLogic.GetLocalPosAndSize(curBtn:GetRealSetSizeWidget(), globalPos, globalSize)
      if localSize.X ~= localSize.X or localSize.Y ~= localSize.Y then
        _, localSize = GuideLogic.GetLocalPosAndSize(curBtn:GetParent(), globalPos, globalSize)
      end
      local percentL, percentR, percentT, percentB = 0, 0, 0, 0
      if localSize.X ~= 0 and localSize.Y ~= 0 then
        percentL, percentR, percentT, percentB = offsetLeft / localSize.X, offsetRight / localSize.X, offsetTop / localSize.Y, offsetBottom / localSize.Y
      end
      localPos.X = localPos.X - offsetLeft + triangleOffsetX
      localPos.Y = localPos.Y - offsetTop + triangleOffsetY
      localSize.X = localSize.X + offsetLeft + offsetRight
      localSize.Y = localSize.Y + offsetTop + offsetBottom
      if data.uiOffsetForDisplay then
        localPos.X = localPos.X - (data.uiOffsetForDisplay[3] or 0)
        localPos.Y = localPos.Y - (data.uiOffsetForDisplay[1] or 0)
        localSize.X = localSize.X + (data.uiOffsetForDisplay[3] or 0) + (data.uiOffsetForDisplay[4] or 0)
        localSize.Y = localSize.Y + (data.uiOffsetForDisplay[1] or 0) + (data.uiOffsetForDisplay[2] or 0)
      end
      curBtn:SetPos(localPos + FVector2D(localSize.X * 0.5, localSize.Y * 0.5))
      curBtn:SetSize(localSize)
      curBtn:SetScale(data.triangleScale)
      curBtn:SetUIType(data.uiType)
      self:_UpdateTipsPosType(curBtn)
      curBtn:Set_Multiple()
      local localPos, localSize = GuideLogic.GetLocalPosAndSize(self._wtNoSwallowArea:GetParent(), globalPos, globalSize)
      localPos.X = localPos.X - localSize.X * percentL
      localPos.Y = localPos.Y - localSize.Y * percentT
      localSize.X = localSize.X * (1 + percentL + percentR)
      localSize.Y = localSize.Y * (1 + percentT + percentB)
      self._wtNoSwallowArea:SetMaskImage(slotIdx, imageAsset)
      self._wtNoSwallowArea:SetMaskPosSizeXYZW(slotIdx, localPos.X, localPos.Y, localSize.X, localSize.Y)
      self._wtNoSwallowArea:EnableMaskClickClip(slotIdx, true)
      curBtn:SetRenderOpacity(1)
      curBtn:PlayInAnim(self._showData.exLoopAnimType)
      self._wtNoSwallowArea:SetRenderOpacity(self._bHaveBg and 1 or 0)
    end
    
    GuideLogic.StaticAsyncSetImagePath(data.maskImg, _afterLoadTexture)
    clipCount = clipCount + 1
  end
  local displaySlotStart = TOPBAR_SLOT_COUNT + clipCount
  for idx, data in ipairs(self._showData.clipDataListOnlyDisplay) do
    local displaySlotIdx = displaySlotStart + idx - 1
    if displaySlotIdx >= MASK_SLOT_TOTAL then
      break
    end
    
    local function _afterLoadTexture(imageAsset)
      if not self._bSelfActive then
        return
      end
      local offsetLeft, offsetRight, offsetTop, offsetBottom = 0, 0, 0, 0
      local globalPos, globalSize = GuideLogic.GetGlobalPosAndSizeByWidget(data.targetWidget)
      local _, localSize = GuideLogic.GetLocalPosAndSize(self._wtClickItem:GetRealSetSizeWidget(), globalPos, globalSize)
      local percentL, percentR, percentT, percentB = 0, 0, 0, 0
      if localSize.X ~= 0 and localSize.Y ~= 0 then
        percentL, percentR, percentT, percentB = offsetLeft / localSize.X, offsetRight / localSize.X, offsetTop / localSize.Y, offsetBottom / localSize.Y
      end
      local localPos, localSize = GuideLogic.GetLocalPosAndSize(self._wtNoSwallowArea:GetParent(), globalPos, globalSize)
      localPos.X = localPos.X - localSize.X * percentL
      localPos.Y = localPos.Y - localSize.Y * percentT
      localSize.X = localSize.X * (1 + percentL + percentR)
      localSize.Y = localSize.Y * (1 + percentT + percentB)
      self._wtNoSwallowArea:SetMaskImage(displaySlotIdx, imageAsset)
      self._wtNoSwallowArea:SetMaskPosSizeXYZW(displaySlotIdx, localPos.X, localPos.Y, localSize.X, localSize.Y)
    end
    
    GuideLogic.StaticAsyncSetImagePath(data.maskImg, _afterLoadTexture)
  end
  if self._showData.bNotMaskTopBar then
    local targetWidget, targetUI, targetWidgetList = GuideLogic.GetWidgetByPath(nil, "DFCanvasPanel_0", "TopBarHD")
    if targetUI then
      local globalPos, globalSize = GuideLogic.GetGlobalPosAndSizeByWidget(targetWidget)
      local localPos, localSize = GuideLogic.GetLocalPosAndSize(self._wtNoSwallowArea:GetParent(), globalPos, globalSize)
      self._topOffset = 160
      self._bottomOffset = 110
      self._wtNoSwallowArea:SetMaskPosSizeXYZW(0, localPos.X, localPos.Y, localSize.X, self._topOffset)
      self._wtNoSwallowArea:SetMaskPosSizeXYZW(1, localPos.X, localPos.Y + localSize.Y - self._bottomOffset, localSize.X, self._bottomOffset)
    end
  end
end

-- Original source @GuideHDClickUI.lua, lines 444-560.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:_UpdateClickItemPosAndSize]
GuideHDClickUI.UpdateClickItemPosAndSize = function(self)
  if not self._bSelfActive then
    return
  end
  if not self._showData then
    return
  end
  if not self._bMaskLoadFinished then
    return false
  end
  local clipDataList = self._showData.clipDataList
  local clipCount = 0
  local maxBtnCount = #self._btnList
  for idx, data in ipairs(clipDataList) do
    if idx > maxBtnCount or idx > CONTENT_SLOT_COUNT then
      break
    end
    local slotIdx = TOPBAR_SLOT_COUNT + idx - 1
    local curBtn = self._btnList[idx]
    local offsetLeft, offsetRight, offsetTop, offsetBottom = 0, 0, 0, 0
    if data.uiOffset then
      offsetTop = data.uiOffset[1] or 0
      offsetBottom = data.uiOffset[2] or 0
      offsetLeft = data.uiOffset[3] or 0
      offsetRight = data.uiOffset[4] or 0
    end
    local triangleOffsetX, triangleOffsetY = 0, 0
    if data.triangleUIOffset then
      triangleOffsetX = data.triangleUIOffset[1] or 0
      triangleOffsetY = data.triangleUIOffset[2] or 0
    end
    local globalPos, globalSize = GuideLogic.GetGlobalPosAndSizeByWidget(data.targetWidget)
    local localPos, _ = GuideLogic.GetLocalPosAndSize(curBtn:GetParent(), globalPos, globalSize)
    local _, localSize = GuideLogic.GetLocalPosAndSize(curBtn:GetRealSetSizeWidget(), globalPos, globalSize)
    if localSize.X ~= localSize.X or localSize.Y ~= localSize.Y then
      _, localSize = GuideLogic.GetLocalPosAndSize(curBtn:GetParent(), globalPos, globalSize)
    end
    local percentL, percentR, percentT, percentB = 0, 0, 0, 0
    if localSize.X ~= 0 and localSize.Y ~= 0 then
      percentL, percentR, percentT, percentB = offsetLeft / localSize.X, offsetRight / localSize.X, offsetTop / localSize.Y, offsetBottom / localSize.Y
    end
    localPos.X = localPos.X - offsetLeft + triangleOffsetX
    localPos.Y = localPos.Y - offsetTop + triangleOffsetY
    localSize.X = localSize.X + offsetLeft + offsetRight
    localSize.Y = localSize.Y + offsetTop + offsetBottom
    if data.uiOffsetForDisplay then
      localPos.X = localPos.X - (data.uiOffsetForDisplay[3] or 0)
      localPos.Y = localPos.Y - (data.uiOffsetForDisplay[1] or 0)
      localSize.X = localSize.X + (data.uiOffsetForDisplay[3] or 0) + (data.uiOffsetForDisplay[4] or 0)
      localSize.Y = localSize.Y + (data.uiOffsetForDisplay[1] or 0) + (data.uiOffsetForDisplay[2] or 0)
    end
    curBtn:SetPos(localPos + FVector2D(localSize.X * 0.5, localSize.Y * 0.5))
    curBtn:SetSize(localSize)
    self:_UpdateTipsPosType(curBtn)
    curBtn:Set_Multiple()
    local localPos, localSize = GuideLogic.GetLocalPosAndSize(self._wtNoSwallowArea:GetParent(), globalPos, globalSize)
    localPos.X = localPos.X - localSize.X * percentL
    localPos.Y = localPos.Y - localSize.Y * percentT
    localSize.X = localSize.X * (1 + percentL + percentR)
    localSize.Y = localSize.Y * (1 + percentT + percentB)
    self._wtNoSwallowArea:SetMaskPosSizeXYZW(slotIdx, localPos.X, localPos.Y, localSize.X, localSize.Y)
    clipCount = clipCount + 1
  end
  local displaySlotStart = TOPBAR_SLOT_COUNT + clipCount
  for idx, data in ipairs(self._showData.clipDataListOnlyDisplay) do
    local displaySlotIdx = displaySlotStart + idx - 1
    if displaySlotIdx >= MASK_SLOT_TOTAL then
      break
    end
    local offsetLeft, offsetRight, offsetTop, offsetBottom = 0, 0, 0, 0
    local globalPos, globalSize = GuideLogic.GetGlobalPosAndSizeByWidget(data.targetWidget)
    local _, localSize = GuideLogic.GetLocalPosAndSize(self._wtClickItem:GetRealSetSizeWidget(), globalPos, globalSize)
    local percentL, percentR, percentT, percentB = 0, 0, 0, 0
    if localSize.X ~= 0 and localSize.Y ~= 0 then
      percentL, percentR, percentT, percentB = offsetLeft / localSize.X, offsetRight / localSize.X, offsetTop / localSize.Y, offsetBottom / localSize.Y
    end
    local localPos, localSize = GuideLogic.GetLocalPosAndSize(self._wtNoSwallowArea:GetParent(), globalPos, globalSize)
    localPos.X = localPos.X - localSize.X * percentL
    localPos.Y = localPos.Y - localSize.Y * percentT
    localSize.X = localSize.X * (1 + percentL + percentR)
    localSize.Y = localSize.Y * (1 + percentT + percentB)
    self._wtNoSwallowArea:SetMaskPosSizeXYZW(displaySlotIdx, localPos.X, localPos.Y, localSize.X, localSize.Y)
  end
  if self._showData.bNotMaskTopBar then
    local targetWidget, targetUI, targetWidgetList = GuideLogic.GetWidgetByPath(nil, "DFCanvasPanel_0", "TopBarHD")
    if targetUI then
      local globalPos, globalSize = GuideLogic.GetGlobalPosAndSizeByWidget(targetWidget)
      local localPos, localSize = GuideLogic.GetLocalPosAndSize(self._wtNoSwallowArea:GetParent(), globalPos, globalSize)
      self._wtNoSwallowArea:SetMaskPosSizeXYZW(0, localPos.X, localPos.Y, localSize.X, self._topOffset)
      self._wtNoSwallowArea:SetMaskPosSizeXYZW(1, localPos.X, localPos.Y + localSize.Y - self._bottomOffset, localSize.X, self._bottomOffset)
    end
  end
end

-- Original source @GuideHDClickUI.lua, lines 562-571.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:_AddTickTimer]
GuideHDClickUI.AddTickTimer = function(self)
  log("_AddTickTimer", self._checkTimerHandle)
  if self._checkTimerHandle then
    self._checkTimerHandle:Start()
    return
  end
  self._checkTimerHandle = Timer:NewIns(0.01, 0)
  self._checkTimerHandle:AddListener(self._UpdateClickItemPosAndSize, self)
  self._checkTimerHandle:Start()
end

-- Original source @GuideHDClickUI.lua, lines 573-578.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:_PauseTickTimer]
GuideHDClickUI.PauseTickTimer = function(self)
  log("_PauseTickTimer", self._checkTimerHandle)
  if self._checkTimerHandle then
    self._checkTimerHandle:Stop()
  end
end

-- Original source @GuideHDClickUI.lua, lines 580-586.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:_RemoveTickTimer]
GuideHDClickUI.RemoveTickTimer__L580_586 = function(self)
  log("_RemoveTickTimer", self._checkTimerHandle)
  if self._checkTimerHandle then
    self._checkTimerHandle:Release()
    self._checkTimerHandle = nil
  end
end

-- Original source @GuideHDClickUI.lua, lines 589-596.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:_OnRealClose]
GuideHDClickUI.OnRealClose = function(self)
  if self._callbackOnEnd then
    self:_callbackOnEnd()
    return
  end
  self:RecycleSelf()
end

-- Original source @GuideHDClickUI.lua, lines 598-605.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDClickUI][string:_PlayAudio]
GuideHDClickUI.PlayAudio = function(self)
  if not self._showData then
    return
  end
  local audioEvent = self._showData.tipsAudio
  if audioEvent then
    Facade.SoundManager:PlayGuideAudio(audioEvent)
    self._curAudio = audioEvent
  end
end

return GuideHDClickUI
