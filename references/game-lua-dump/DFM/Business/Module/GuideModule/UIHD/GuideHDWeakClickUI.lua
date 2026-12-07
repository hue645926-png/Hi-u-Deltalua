-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI
-- Debug sources: @GuideHDWeakClickUI.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local GuideHDWeakClickUI = {}

-- Original source @GuideHDWeakClickUI.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:_RemoveTickTimer].<upvalue:log>
GuideHDWeakClickUI.RemoveTickTimer = function(...)
  loginfo("[GuideHDWeakClickUI]", ...)
end

-- Original source @GuideHDWeakClickUI.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:RecycleSelf].<upvalue:warning>
GuideHDWeakClickUI.RecycleSelf = function(...)
  logwarning("[GuideHDWeakClickUI]", ...)
end

-- Original source @GuideHDWeakClickUI.lua, lines 24-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:Ctor]
GuideHDWeakClickUI.Ctor = function(self)
  self._wtRoot = self:Wnd("CanvasPanel_0", UIWidgetBase)
  self._wtWeakClickEffectPanel = self:Wnd("_wtWeakClickEffectPanel", UIWidgetBase)
  self._wtClickItem = self:Wnd("_wtClickBtnBig", UIWidgetBase)
  self._btnList = {}
  self._btnList[1] = self._wtClickItem
  self:Reset()
end

-- Original source @GuideHDWeakClickUI.lua, lines 37-51.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:Reset]
GuideHDWeakClickUI.Reset = function(self)
  self._showData = nil
  self._bSelfActive = false
  self._callbackOnEnd = nil
  self._isFirstFrame = true
  self._bUsing = false
  self._wtClickItem:SetRenderOpacity(0)
  if self._inputTypeChangedHandle then
    UE.GPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._inputTypeChangedHandle)
    self._inputTypeChangedHandle = nil
  end
end

-- Original source @GuideHDWeakClickUI.lua, lines 53-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:RecycleSelf]
GuideHDWeakClickUI.RecycleSelf__L53_67 = function(self)
  self:Hide()
  if self._bSelfActive then
    self._bSelfActive = false
    if self._bUsing then
      warning("_ResetTargetUI fail, targetWidget:", self._targetWidget, self:_IsValidWidget(self._targetWidget), "targetParent:", self._targetOldParent, self:_IsValidWidget(self._targetOldParent))
      Facade.UIManager:CloseUI(self)
    else
      Module.Guide.Field:ReturnCacheSubUI(UIName2ID.GuideHDWeakClickUI, self)
    end
  end
end

-- Original source @GuideHDWeakClickUI.lua, lines 70-103.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:_ResetTargetUI]
GuideHDWeakClickUI.ResetTargetUI = function(self)
  if self:_IsValidWidget(self._targetWidget) and self:_IsValidWidget(self._targetOldParent) then
    self._targetWidget:RemoveFromParent()
    self._wtWeakClickEffectPanel:RemoveFromParent()
    self._targetOldParent:AddChild(self._targetWidget)
    if self._targetWidget.Slot.SetZorder then
      self._targetWidget.Slot:SetZorder(self._oldZorder)
    end
    if self._targetWidget.Slot.SetSize then
      if self._slotSize then
        self._targetWidget.Slot:SetSize(self._slotSize)
      elseif self._localSize then
        self._targetWidget.Slot:SetSize(self._localSize)
      end
    end
    if self._targetWidget.Slot.SetPosition then
      self._targetWidget.Slot:SetPosition(self._localPos)
    end
    self._targetWidget:SetVisibility(self._ordVisibility)
    self._wtRoot:AddChild(self._wtWeakClickEffectPanel)
    self._bUsing = false
  end
  self._targetWidget = nil
  self._targetOldParent = nil
  self._oldZorder = 0
  self._localSize = nil
  self._localPos = nil
  self._ordVisibility = nil
end

-- Original source @GuideHDWeakClickUI.lua, lines 105-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:_IsValidWidget]
GuideHDWeakClickUI.IsValidWidget = function(self, widget)
  if not widget or not isvalid(widget) then
    return false
  end
  if type(widget) == "table" and widget.__cppinst and not slua.isValid(widget.__cppinst) then
    return false
  end
  if hasdestroy(widget) then
    return false
  end
  return true
end

-- Original source @GuideHDWeakClickUI.lua, lines 116-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:OnOpen]
GuideHDWeakClickUI.OnOpen = function(self)
end

-- Original source @GuideHDWeakClickUI.lua, lines 119-122.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:OnClose]
GuideHDWeakClickUI.OnClose = function(self)
  self._bClose = true
  self:_RemoveTickTimer()
end

-- Original source @GuideHDWeakClickUI.lua, lines 124-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:SetData]
GuideHDWeakClickUI.SetData = function(self, showData)
  if not showData then
    return
  end
  self._showData = showData
  self._callbackOnEnd = showData.callbackOnEnd
end

-- Original source @GuideHDWeakClickUI.lua, lines 131-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:OnShowBegin]
GuideHDWeakClickUI.OnShowBegin = function(self)
  self._bSelfActive = true
  self:_UpdateShow()
  self:_AddTickTimer()
  self:_PlayAudio()
  if not self._inputTypeChangedHandle then
    self._inputTypeChangedHandle = UE.GPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
  end
  self:_OnInputTypeChanged()
end

-- Original source @GuideHDWeakClickUI.lua, lines 145-172.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:_OnInputTypeChanged]
GuideHDWeakClickUI.OnInputTypeChanged = function(self)
  log("_OnInputTypeChanged", WidgetUtil.GetCurrentInputType())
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
  else
  end
end

-- Original source @GuideHDWeakClickUI.lua, lines 174-186.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:OnHide]
GuideHDWeakClickUI.OnHide = function(self)
  Module.Guide.Config.EGuideEvent.evtGuideNavChanged:Invoke("remove", "GuideHDWeakClickUI")
  if self._inputTypeChangedHandle then
    UE.GPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._inputTypeChangedHandle)
    self._inputTypeChangedHandle = nil
  end
  self:_PauseTickTimer()
  self:RemoveAllLuaEvent()
  self:_ResetTargetUI()
end

-- Original source @GuideHDWeakClickUI.lua, lines 188-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:OnInitExtraData]
GuideHDWeakClickUI.OnInitExtraData = function(self, showData)
  self:SetData(showData)
end

-- Original source @GuideHDWeakClickUI.lua, lines 192-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:_UpdateShow]
GuideHDWeakClickUI.UpdateShow = function(self)
  if not self._showData then
    return
  end
  local bShowClickText = self._showData.tipsText and self._showData.tipsText ~= ""
  self._wtClickItem:SetRenderOpacity(0)
  self._wtClickItem:Hidden()
  self._wtClickItem:IconVisible(ESlateVisibility.SelfHitTestInvisible)
  local bHDNoDefaultIcon = self._showData.options & GuideConfig.EGuideClickConfigOption.HDNoDefaultIcon ~= 0
  if bHDNoDefaultIcon or WidgetUtil.IsGamepad() then
    self._wtClickItem:IconVisible(ESlateVisibility.Collapsed)
  else
    self._wtClickItem:IconVisible(ESlateVisibility.HitTestInvisible)
  end
  self._wtClickItem:TextVisible(bShowClickText)
  self._wtClickItem:SetTipsText(self._showData.tipsText)
end

-- Original source @GuideHDWeakClickUI.lua, lines 223-379.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:_UpdateClickItemPosAndSize]
GuideHDWeakClickUI.UpdateClickItemPosAndSize = function(self)
  if not self._bSelfActive then
    return
  end
  if not self._showData then
    return
  end
  local curBtn = self._btnList[1]
  if self._isFirstFrame then
    self._isFirstFrame = false
    curBtn:Hidden()
    return
  else
    curBtn:HitTestInvisible()
  end
  if self._bUsing then
    if self._showData.uiForCalSizeAndPosData then
      local curBtn = self._btnList[1]
      local data = self._showData.uiForCalSizeAndPosData
      local targetWidget = data.targetWidget
      if not GuideLogic.IsValidWidget(targetWidget) then
        warning("_UpdateClickItemPosAndSize targetWidget has been destroyed, skip")
        return
      end
      local globalPos, globalSize = GuideLogic.GetGlobalPosAndSizeByWidget(targetWidget)
      local localPos, localSize = GuideLogic.GetLocalPosAndSize(curBtn:GetParent(), globalPos, globalSize)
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
      local clickUILocalPos, clickUILocalSize = FVector2D(0, 0), FVector2D(0, 0)
      clickUILocalPos.X = localPos.X - offsetLeft + triangleOffsetX
      clickUILocalPos.Y = localPos.Y - offsetTop + triangleOffsetY
      clickUILocalSize.X = localSize.X + offsetLeft + offsetRight
      clickUILocalSize.Y = localSize.Y + offsetTop + offsetBottom
      curBtn:SetPos(clickUILocalPos + FVector2D(clickUILocalSize.X * 0.5, clickUILocalSize.Y * 0.5))
      curBtn:SetSize(clickUILocalSize)
      curBtn:SetScale(data.triangleScale)
      curBtn:Set_Multiple()
    else
    end
    curBtn:SetRenderOpacity(1)
  else
    local clipDataList = self._showData.clipDataList
    for idx, data in ipairs(clipDataList) do
      if 1 < idx then
        return
      end
      local curBtn = self._btnList[idx]
      local targetWidget = data.targetWidget
      if not self:_IsValidWidget(targetWidget) then
        warning("_UpdateClickItemPosAndSize targetWidget has been destroyed, skip")
        return
      end
      local targetParent = targetWidget:GetParent()
      self._targetWidget = targetWidget
      self._targetOldParent = targetParent
      self._ordVisibility = targetWidget.Visibility
      if targetWidget.Slot.GetZorder then
        self._oldZorder = targetWidget.Slot:GetZorder()
      end
      self._slotSize = nil
      local name = LAI.GetObjectClassName(targetWidget.Slot)
      if name == "HorizontalBoxSlot" then
        self._slotSize = FSlateChildSize(targetWidget.Slot.Size.Value, targetWidget.Slot.Size.SizeRule)
      elseif name == "CanvasPanelSlot" then
      end
      local alignWidgetGeometry = targetWidget:GetCachedGeometry()
      self._localPos = FVector2D(alignWidgetGeometry.Position.X, alignWidgetGeometry.Position.Y)
      self._localSize = FVector2D(alignWidgetGeometry.Size.X, alignWidgetGeometry.Size.Y)
      local globalPos, globalSize = GuideLogic.GetGlobalPosAndSizeByWidget(targetWidget)
      self._globalSize = globalSize
      self._globalPos = globalPos
      self._targetWidget:RemoveFromParent()
      self._wtWeakClickEffectPanel:AddChild(self._targetWidget)
      self._wtWeakClickEffectPanel:RemoveFromParent()
      targetParent:AddChild(self._wtWeakClickEffectPanel)
      if self._wtWeakClickEffectPanel.Slot.SetZorder then
        self._wtWeakClickEffectPanel.Slot:SetZorder(self._oldZorder)
      end
      self._bUsing = true
      local localPos, localSize = GuideLogic.GetLocalPosAndSize(self._targetOldParent, globalPos, globalSize)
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
      local clickUILocalPos, clickUILocalSize = FVector2D(0, 0), FVector2D(0, 0)
      clickUILocalPos.X = localPos.X - offsetLeft + triangleOffsetX
      clickUILocalPos.Y = localPos.Y - offsetTop + triangleOffsetY
      clickUILocalSize.X = localSize.X + offsetLeft + offsetRight
      clickUILocalSize.Y = localSize.Y + offsetTop + offsetBottom
      self._targetWidget.Slot:SetSize(localSize)
      self._targetWidget.Slot:SetPosition(localPos)
      curBtn:SetPos(clickUILocalPos + FVector2D(clickUILocalSize.X * 0.5, clickUILocalSize.Y * 0.5))
      curBtn:SetSize(clickUILocalSize)
      curBtn:SetScale(data.triangleScale)
      curBtn:SetUIType(data.uiType)
      curBtn:Set_Multiple()
      targetWidget.Slot:SetZorder(0)
      curBtn.Slot:SetZorder(10)
      curBtn:PlayInAnim()
    end
  end
end

-- Original source @GuideHDWeakClickUI.lua, lines 381-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:_AddTickTimer]
GuideHDWeakClickUI.AddTickTimer = function(self)
  log("_AddTickTimer", self._checkTimerHandle)
  if self._checkTimerHandle then
    self._checkTimerHandle:Start()
    return
  end
  self._checkTimerHandle = Timer:NewIns(0.01, 0)
  self._checkTimerHandle:AddListener(self._UpdateClickItemPosAndSize, self)
  self._checkTimerHandle:Start()
end

-- Original source @GuideHDWeakClickUI.lua, lines 396-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:_PauseTickTimer]
GuideHDWeakClickUI.PauseTickTimer = function(self)
  log("_PauseTickTimer", self._checkTimerHandle)
  if self._checkTimerHandle then
    self._checkTimerHandle:Stop()
  end
end

-- Original source @GuideHDWeakClickUI.lua, lines 403-410.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:_RemoveTickTimer]
GuideHDWeakClickUI.RemoveTickTimer__L403_410 = function(self)
  log("_RemoveTickTimer", self._checkTimerHandle)
  if self._checkTimerHandle then
    self._checkTimerHandle:Stop()
    self._checkTimerHandle:Release()
    self._checkTimerHandle = nil
  end
end

-- Original source @GuideHDWeakClickUI.lua, lines 413-420.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:_OnRealClose]
GuideHDWeakClickUI.OnRealClose = function(self)
  if self._callbackOnEnd then
    self:_callbackOnEnd()
    return
  end
  self:RecycleSelf()
end

-- Original source @GuideHDWeakClickUI.lua, lines 422-429.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.GuideModule.UIHD.GuideHDWeakClickUI][string:_PlayAudio]
GuideHDWeakClickUI.PlayAudio = function(self)
  if not self._showData then
    return
  end
  local audioEvent = self._showData.tipsAudio
  if audioEvent then
    Facade.SoundManager:PlayGuideAudio(audioEvent)
    self._curAudio = audioEvent
  end
end

return GuideHDWeakClickUI
