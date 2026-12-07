-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate
-- Debug sources: @IVCommonItemTemplate.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVCommonItemTemplate = {}

-- Original source @IVCommonItemTemplate.lua, lines 30-71.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:Ctor]
IVCommonItemTemplate.Ctor = function(self)
  self._wtItemIcon = self:Wnd("wtItemIcon", UIWidgetBase)
  self._wtItemBg = self:Wnd("wtItemBg", UIWidgetBase)
  self._wtItemQuality = self:Wnd("wtItemQuality", UIWidgetBase)
  self._wtLightEffectSlot = self:Wnd("LightEffectSlot", UIWidgetBase)
  self._wtDFTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._OnHovered, self._OnUnhovered)
  self._bShowInstruction = false
  self._wtBottomRightIconText = self:Wnd("wtBottomRightIconText", IVTextIconComponent)
  self._wtBottomRightIconText:SetComponentPos(EIVSlotPos.BottomRight)
  self.itemDetailPanelAlignParent = nil
  self._bItemDeatilPanelSwallowTouches = false
  self._wtPressedBg = self:Wnd("wtPressedBg", UIImage)
  self.itemviewMode = CommonWidgetConfig.EIVItemViewMode.CommonViewItemView
  self:RegisterComponent(EComp.ItemIcon, self._wtItemIcon)
  self:RegisterComponent(EComp.ItemBg, self._wtItemBg)
  self:RegisterComponent(EComp.ItemQuality, self._wtItemQuality)
  self:RegisterComponent(EComp.BottomRightIconText, self._wtBottomRightIconText)
  self._wtBottomRightIconText:SetStyle(CommonWidgetConfig.EIVIconTextStyle.Stack)
  self._itemDetailFromUIId = -1
  self:_InitialSetupComponents()
  if IsHD() then
    self:SetCppValue("bIsFocusable", true)
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 75-77.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:_InitialSetupComponents]
IVCommonItemTemplate.InitialSetupComponents = function(self)
  self:BindDefaultOnClicked()
end

-- Original source @IVCommonItemTemplate.lua, lines 79-189.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:_DefaultOnClicked]
IVCommonItemTemplate.DefaultOnClicked = function(self, bShow3DDetailViewIfPossible)
  if not self.item then
    return
  end

  local function fPanelLoadCallback(uiIns)
    uiIns:UpdateDetailViewPosition(self.itemDetailPanelAlignParent or self)
    uiIns:SetSwallowBgTouches(self._bItemDeatilPanelSwallowTouches)
    if self._additionalClickCallback then
      self._additionalClickCallback(true, uiIns)
    end
    uiIns:SetAdapterTipsShowButtonState(false)
  end

  local function fPanelCloseCallback()
    self:_SetSelected(false)
    if self._additionalClickCallback then
      self._additionalClickCallback(false)
    end
  end

  local function onShowDetail()
    self:HideGivenInstruction()
    self._bCanShowInstruction = true
    self._clickDelayHandle = nil
    if self._itemDetailFromUIId > -1 then
      LogAnalysisTool.SetCurHaveItemDetailUI(self._itemDetailFromUIId)
    end
    local bHandledBy3DDetailView
    if bShow3DDetailViewIfPossible then
      bHandledBy3DDetailView = true
      if self.item.itemMainType == EItemType.WeaponSkin then
        local function GetWeaponSkinItem(prop)
          if prop == nil or prop.id == nil then
            return
          end
          if prop.num == nil then
            prop.num = 1
          end
          if prop.gid == nil then
            prop.gid = 0
          end
          if prop.components == nil then
            prop.components = {}
          end
          local itemData = ItemBase:New(prop.id, prop.num, prop.gid)
          if itemData == nil then
            return
          end
          itemData.bindType = PropBindingType.BindingNotBind
          itemData.exceedPercent = prop.exceed_percent or 0
          if itemData.SetRawPropInfo and itemData.GetFeature then
            local weapon = itemData:GetFeature(EFeatureType.Weapon)
            if weapon and weapon.IsWeapon and weapon:IsWeapon() then
              local itemPresetId = WeaponAssemblyTool.GetPreviewGunItemIdFromRecId(prop.id, EArmedForceMode.SOL)
              if itemPresetId then
                local rawPropInfo = WeaponAssemblyTool.PresetRow_to_PropInfo(itemPresetId)
                if rawPropInfo then
                  itemData:SetRawPropInfo(rawPropInfo)
                end
              end
            else
              itemData:SetRawPropInfo(prop)
            end
          end
          return itemData
        end
        
        local processedItem = GetWeaponSkinItem({
          id = self.item.id
        })
        Module.Collection:ShowWeaponSkinDetailPage(processedItem)
      elseif self.item.itemMainType == EItemType.Adapter then
        Module.Collection:ShowHangingDetailPage(self.item)
      elseif self.item.itemMainType == EItemType.Fashion then
        Facade.UIManager:AsyncShowUI(UIName2ID.StaffLotteryAccessoriesPreview, nil, nil, self.item.id)
      else
        bHandledBy3DDetailView = false
      end
    end
    if not bHandledBy3DDetailView then
      Module.ItemDetail:OpenItemDetailPanel(self.item, self, nil, nil, nil, nil, fPanelLoadCallback, nil, nil, fPanelCloseCallback, nil, nil, nil, self._bOnCommonPop)
      self:_SetSelected(true)
    end
  end

  self._bCanShowInstruction = false
  if self._fDoubleClickCallbackIns then
    if self._clickDelayHandle then
      Timer.CancelDelay(self._clickDelayHandle)
      self:OnDoubleClicked()
    else
      self._clickDelayHandle = Timer.DelayCall(DOUBLE_CLICK_DELAY, onShowDetail, self)
    end
  else
    onShowDetail()
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 191-193.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:SetIsCanShowInstruction]
IVCommonItemTemplate.SetIsCanShowInstruction = function(self, bShow)
  self._bCanShowInstruction = bShow
end

-- Original source @IVCommonItemTemplate.lua, lines 195-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:BindDefaultOnClicked]
IVCommonItemTemplate.BindDefaultOnClicked = function(self, bShow3DDetailViewOnClickIfPossible)
  local fWeakCallback = CreateCallBack(self._DefaultOnClicked, self, bShow3DDetailViewOnClickIfPossible)
  self:BindCustomOnClicked(fWeakCallback)
end

-- Original source @IVCommonItemTemplate.lua, lines 200-207.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:OnDoubleClicked]
IVCommonItemTemplate.OnDoubleClicked = function(self)
  if self._fDoubleClickCallbackIns then
    self:HideGivenInstruction()
    self._fDoubleClickCallbackIns()
  end
  self._bCanShowInstruction = true
  self._clickDelayHandle = nil
end

-- Original source @IVCommonItemTemplate.lua, lines 209-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:BindDoubleClickCallback]
IVCommonItemTemplate.BindDoubleClickCallback = function(self, fClickCallbackIns)
  self._fDoubleClickCallbackIns = fClickCallbackIns
end

-- Original source @IVCommonItemTemplate.lua, lines 214-216.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:OnOpen]
IVCommonItemTemplate.OnOpen = function(self)
end

-- Original source @IVCommonItemTemplate.lua, lines 219-227.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:OnShow]
IVCommonItemTemplate.OnShow = function(self)
  if IsHD() then
    self:Event("OnMouseEnterEvent", self._OnHoveredFunc, self)
    self:Event("OnMouseLeaveEvent", self._OnUnHoveredFunc, self)
  end
  self:AddLuaEvent(Module.LitePackage.Config.evtDownloadManagerNtfModuleDownloadResult, self.OnPakDownloadResult, self)
end

-- Original source @IVCommonItemTemplate.lua, lines 229-236.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:OnClose]
IVCommonItemTemplate.OnClose = function(self)
  self:_DestroyTipsTimer()
  self:HideGivenInstruction()
  self:RemoveAllLuaEvent()
  self:UnsetAlreadyGetState()
  self._animCompWidgetStrongRefWorkaround = nil
  Facade.UIManager:ClearAllSubUI(self, false)
end

-- Original source @IVCommonItemTemplate.lua, lines 242-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:_OnHovered]
IVCommonItemTemplate.OnHovered = function(self)
  self:ShowTip()
end

-- Original source @IVCommonItemTemplate.lua, lines 246-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:_OnUnhovered]
IVCommonItemTemplate.OnUnhovered = function(self)
  self:HideTip()
end

-- Original source @IVCommonItemTemplate.lua, lines 250-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:_OnPressed]
IVCommonItemTemplate.OnPressed = function(self)
  self:_CreateTipsTimer(true)
end

-- Original source @IVCommonItemTemplate.lua, lines 254-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:_OnReleased]
IVCommonItemTemplate.OnReleased = function(self)
  self:_CreateTipsTimer(false)
end

-- Original source @IVCommonItemTemplate.lua, lines 258-272.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:_CreateTipsTimer]
IVCommonItemTemplate.CreateTipsTimer = function(self, isOpen)
  if not isOpen then
    if self._tipsTimer then
      self._tipsTimer:Stop()
    end
    self:HideTip()
    return
  end
  if not self._tipsTimer then
    self._tipsTimer = Timer:NewIns(TIPS_PRESS_DELAY, 1)
    self._tipsTimer:AddListener(function()
      self:ShowTip()
    end, self, true)
  end
  self._tipsTimer:Stop()
  self._tipsTimer:Start()
end

-- Original source @IVCommonItemTemplate.lua, lines 274-280.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:_DestroyTipsTimer]
IVCommonItemTemplate.DestroyTipsTimer = function(self)
  if self._tipsTimer then
    self._tipsTimer:Stop()
    self._tipsTimer:Release()
    self._tipsTimer = nil
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 282-284.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:GetTipsAnchor]
IVCommonItemTemplate.GetTipsAnchor = function(self)
  return self._wtDFTipsAnchor
end

-- Original source @IVCommonItemTemplate.lua, lines 286-289.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:ShowTip]
IVCommonItemTemplate.ShowTip = function(self)
  self._bShowInstruction = true
  self:ShowGivenInstruction()
end

-- Original source @IVCommonItemTemplate.lua, lines 291-298.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:HideTip]
IVCommonItemTemplate.HideTip = function(self)
  self._bShowInstruction = false
  if self._tipHandle then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self._tipHandle, self._wtDFTipsAnchor)
    self._tipHandle = nil
  end
  self:HideGivenInstruction()
end

-- Original source @IVCommonItemTemplate.lua, lines 300-308.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:ShowGivenInstruction]
IVCommonItemTemplate.ShowGivenInstruction = function(self)
  if self._bShowInstruction then
    self:HideGivenInstruction()
    local contents = self:GetGivenInstructionContents()
    if contents and self._bCanShowInstruction ~= false then
      self._tipHandle = Module.CommonTips:ShowAssembledTips(contents, self._wtDFTipsAnchor)
    end
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 310-315.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:HideGivenInstruction]
IVCommonItemTemplate.HideGivenInstruction = function(self)
  if self._tipHandle then
    Module.CommonTips:RemoveAssembledTips(self._tipHandle, self._wtDFTipsAnchor)
    self._tipHandle = nil
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 317-319.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:SetGivenInstructionContents]
IVCommonItemTemplate.SetGivenInstructionContents = function(self, givenInstructionContents)
  self._givenInstructionContents = givenInstructionContents
end

-- Original source @IVCommonItemTemplate.lua, lines 321-327.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:SetGivenInstructionContentsFunc]
IVCommonItemTemplate.SetGivenInstructionContentsFunc = function(self, fGivenInstructionContents, caller)
  if caller then
    self._givenInstructionContentsFunc = CreateCallBack(fGivenInstructionContents, caller)
  else
    self._givenInstructionContentsFunc = fGivenInstructionContents
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 329-339.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:GetGivenInstructionContents]
IVCommonItemTemplate.GetGivenInstructionContents = function(self)
  if self._givenInstructionContents then
    return self._givenInstructionContents
  end
  if self._givenInstructionContentsFunc then
    local contents = self._givenInstructionContentsFunc()
    if contents then
      return contents
    end
  end
  return nil
end

-- Original source @IVCommonItemTemplate.lua, lines 341-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:RemoveAllSubUI]
IVCommonItemTemplate.RemoveAllSubUI = function(self)
  self._animCompWidgetStrongRefWorkaround = nil
  Facade.UIManager:RemoveSubUIByParent(self, self._wtLightEffectSlot)
end

-- Original source @IVCommonItemTemplate.lua, lines 350-356.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:InitItemById]
IVCommonItemTemplate.InitItemById = function(self, id, descObj)
  local item = ItemBase:New(tonumber(id), 1)
  if descObj then
    item:SetRawDescObjOnly(descObj)
  end
  self:InitItem(item)
end

-- Original source @IVCommonItemTemplate.lua, lines 379-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:SetAlreadyGetState]
IVCommonItemTemplate.SetAlreadyGetState = function(self, UINameId, order)
  if order == nil then
    order = Module.CommonWidget.Config.EIVCompOrder.MaskLayerOrder
  end
  if UINameId == nil then
    UINameId = UIName2ID.IVGetMaskComponent
  end
  return self:FindOrAdd(EComp.GetMask, UINameId, EIVSlotPos.MaskLayer, order, true)
end

-- Original source @IVCommonItemTemplate.lua, lines 390-397.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:SetDefaultAlreadyGetStateWithAnim]
IVCommonItemTemplate.SetDefaultAlreadyGetStateWithAnim = function(self)
  self:UnsetAlreadyGetState()
  local maskComponent = self:SetAlreadyGetState()
  if maskComponent then
    maskComponent:PlayWidgetAnim(maskComponent.WBP_SlotCompGet_jiesuo, 1, EUMGSequencePlayMode.Forward, 1, false)
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 399-401.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:UnsetAlreadyGetState]
IVCommonItemTemplate.UnsetAlreadyGetState = function(self)
  self:ClearComponent(EComp.GetMask)
end

-- Original source @IVCommonItemTemplate.lua, lines 409-414.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:RefreshView]
IVCommonItemTemplate.RefreshView = function(self)
  IVTemplateBase.RefreshView(self)
  self:AddCommercializeShadingComp()
  self:ShowExpireIcon()
end

-- Original source @IVCommonItemTemplate.lua, lines 419-421.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:SetItemDetailFromUIID]
IVCommonItemTemplate.SetItemDetailFromUIID = function(self, itemDetailFromUIId)
  self._itemDetailFromUIId = itemDetailFromUIId
end

-- Original source @IVCommonItemTemplate.lua, lines 423-458.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:CheckIsShowDownLoadComp]
IVCommonItemTemplate.CheckIsShowDownLoadComp = function(self)
  local itemMainType = self.item and self.item.itemMainType
  local isFirearm = itemMainType == EItemType.Weapon or itemMainType == EItemType.Receiver
  if not isFirearm then
    return
  end
  local itemId = self.item and self.item.id or nil
  if not itemId then
    self:EnableComponent(EComp.TopRightDownload, false)
    return
  end
  local bDownloaded = true
  local downloadType
  if itemId then
    downloadType = Module.LitePackage:GetDownloadCategary(itemId)
    if downloadType and downloadType ~= "None" then
      bDownloaded = LiteDownloadManager:GetModuleStateByModuleName(downloadType) == 1
    end
  end
  if bDownloaded then
    self:EnableComponent(EComp.TopRightDownload, false)
    return
  end
  local downloadComp = self:FindOrAdd(EComp.TopRightDownload, UIName2ID.IVTextIconComponent, EIVSlotPos.TopRight)
  downloadComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.WeaponDownload)
  self:EnableComponent(EComp.TopRightDownload, true)
  downloadComp:RefreshComponent()
end

-- Original source @IVCommonItemTemplate.lua, lines 460-462.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:SetItemDetailSwallowTouchesState]
IVCommonItemTemplate.SetItemDetailSwallowTouchesState = function(self, bSwallow)
  self._bItemDeatilPanelSwallowTouches = bSwallow
end

-- Original source @IVCommonItemTemplate.lua, lines 464-470.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:SetIsPressedState]
IVCommonItemTemplate.SetIsPressedState = function(self, bPressed)
  if bPressed then
    self._wtPressedBg:SetVisibility(ESlateVisibility.HitTestInvisible)
  else
    self._wtPressedBg:SetVisibility(ESlateVisibility.Hidden)
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 472-474.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:SetAdditionalClickCallback]
IVCommonItemTemplate.SetAdditionalClickCallback = function(self, fClickCb)
  self._additionalClickCallback = fClickCb
end

-- Original source @IVCommonItemTemplate.lua, lines 477-486.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:SetSelected]
IVCommonItemTemplate.SetSelected = function(self, item, bSelected)
  local bSelfSelected = false
  if item and self.item == item and bSelected then
    bSelfSelected = true
  end
  self:_SetSelected(bSelfSelected)
end

-- Original source @IVCommonItemTemplate.lua, lines 490-505.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:SetStyleByTaskState]
IVCommonItemTemplate.SetStyleByTaskState = function(self, state)
  if state < ActivityTaskState.ActivityTaskStateCompleted then
    self:RemoveAllSubUI()
    self:UnsetAlreadyGetState()
  elseif state == ActivityTaskState.ActivityTaskStateCompleted then
    self:PlayIVAnimationFromSpecificBlueprint(UIName2ID.IVCommonItemAnimComp, "WBP_CommonItemTemplate_in_special_01", 0, EUMGSequencePlayMode.Forward, 1, false)
    self:UnsetAlreadyGetState()
  elseif state == ActivityTaskState.ActivityTaskStateRewarded then
    self:RemoveAllSubUI()
    self:SetAlreadyGetState()
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 507-512.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:_SetSelected]
IVCommonItemTemplate.SetSelected__L507_512 = function(self, bSelected)
  if bSelected then
    local selectedComp = self:FindOrAdd(EComp.ItemSelected, UIName2ID.IVItemSelectedComponent, EIVSlotPos.BgLayer)
  end
  self:EnableComponent(EComp.ItemSelected, bSelected)
end

-- Original source @IVCommonItemTemplate.lua, lines 515-517.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:PlayAnimaGain]
IVCommonItemTemplate.PlayAnimaGain = function(self)
  self:PlayWidgetAnim(self.Anima_Gain)
end

-- Original source @IVCommonItemTemplate.lua, lines 519-522.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:SetIVAnimationBlueprint]
IVCommonItemTemplate.SetIVAnimationBlueprint = function(self, animBpNavId)
  self:RemoveAllSubUI()
  self._animBpNavId = animBpNavId
end

-- Original source @IVCommonItemTemplate.lua, lines 532-552.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:PlayIVAnimation]
IVCommonItemTemplate.PlayIVAnimation = function(self, animName, loopNumber, playMode, speedScale, bRestoreState, qualityType)
  self:PlayWidgetAnim(self[animName], loopNumber, playMode, speedScale, bRestoreState)
  self._animBpNavId = self._animBpNavId and self._animBpNavId or UIName2ID.IVCommonItemAnimComp
  self:RemoveAllSubUI()
  local animCompWeakIns, animCompWidgetId = Facade.UIManager:AddSubUI(self, self._animBpNavId, self._wtLightEffectSlot)
  local animCompWidget = getfromweak(animCompWeakIns)
  self._animCompWidgetStrongRefWorkaround = animCompWidget
  if animCompWidget then
    if animName == "WBP_CommonItemTemplate_in_special" then
      qualityType = setdefault(qualityType, 0)
      animCompWidget:SetQuality(qualityType)
    end
    animCompWidget:SelfHitTestInvisible()
    animCompWidget:PlayWidgetAnim(animCompWidget[animName], loopNumber, playMode, speedScale, bRestoreState)
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 554-564.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:PlayIVAnimationFromSpecificBlueprint]
IVCommonItemTemplate.PlayIVAnimationFromSpecificBlueprint = function(self, animBpNavId, animName, loopNumber, playMode, speedScale, bRestoreState)
  self:PlayWidgetAnim(self[animName], loopNumber, playMode, speedScale, bRestoreState)
  self:RemoveAllSubUI()
  self:SetIVAnimationBlueprint(animBpNavId)
  local animComp = self:_GetAnimCompWidget(true)
  if animComp then
    animComp:SelfHitTestInvisible()
    animComp:PlayWidgetAnim(animComp[animName], loopNumber, playMode, speedScale, bRestoreState)
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 566-568.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:ClearIVAnimation]
IVCommonItemTemplate.ClearIVAnimation = function(self)
  self:RemoveAllSubUI()
end

-- Original source @IVCommonItemTemplate.lua, lines 570-579.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:StopIVAnimation]
IVCommonItemTemplate.StopIVAnimation = function(self, animName)
  self:RemoveAllSubUI()
end

-- Original source @IVCommonItemTemplate.lua, lines 582-597.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:_GetAnimCompWidget]
IVCommonItemTemplate.GetAnimCompWidget = function(self, bShow)
  self._animBpNavId = self._animBpNavId and self._animBpNavId or UIName2ID.IVCommonItemAnimComp
  local animCompWidget
  if bShow then
    self:RemoveAllSubUI()
    local animCompWeakIns, animCompWidgetId = Facade.UIManager:AddSubUI(self, self._animBpNavId, self._wtLightEffectSlot)
    self._animCompWidgetId = animCompWidgetId
    animCompWidget = getfromweak(animCompWeakIns)
    self._animCompWidgetStrongRefWorkaround = animCompWidget
  else
    local animCompWidgetWeak = Facade.UIManager:GetSubUI(self, self._animBpNavId, self._animCompWidgetId)
    animCompWidget = getfromweak(animCompWidgetWeak)
    self._animCompWidgetStrongRefWorkaround = animCompWidget
  end
  return animCompWidget
end

-- Original source @IVCommonItemTemplate.lua, lines 599-610.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:ShowBindingComp]
IVCommonItemTemplate.ShowBindingComp = function(self, bShow)
  if bShow then
    local bottomLeftIconTextComp = self:FindOrAdd(EComp.BottomLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft)
    if bottomLeftIconTextComp then
      bottomLeftIconTextComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.Binding)
      self:EnableComponent(EComp.BottomLeftIconText, true)
      bottomLeftIconTextComp:RefreshComponent()
    end
  else
    self:EnableComponent(EComp.BottomLeftIconText, false)
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 612-642.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:ShowExpireIcon]
IVCommonItemTemplate.ShowExpireIcon = function(self)
  local bottomLeftIconTextComp = self:FindOrAdd(EComp.BottomLeftExpireIcon, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomLeft)
  if bottomLeftIconTextComp then
    bottomLeftIconTextComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.StashExpire)
    self:EnableComponent(EComp.BottomLeftExpireIcon, true)
    bottomLeftIconTextComp:RefreshComponent()
    bottomLeftIconTextComp:SetRenderTranslation(FVector2D(0, 0))
    if self:IsComponentEnabled(EComp.BottomLeftIconText) then
      local bottomLeftComp = self:GetComponent(EComp.BottomLeftIconText)
      if bottomLeftComp:IsVisible() and isvalid(bottomLeftComp) and isvalid(bottomLeftIconTextComp) then
        Timer.DelayCall(0.1, function()
          if not hasdestroy(bottomLeftComp) and not hasdestroy(bottomLeftIconTextComp) then
            local compSize = bottomLeftComp:GetDesiredSize()
            if compSize then
              bottomLeftIconTextComp:SetRenderTranslation(FVector2D(0, -compSize.Y))
            end
          end
        end, self)
      end
    end
  else
    self:EnableComponent(EComp.BottomLeftExpireIcon, false)
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 644-649.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:SetExpireIconPos]
IVCommonItemTemplate.SetExpireIconPos = function(self, x, y)
  local expireIconComp = self:GetComponent(EComp.BottomLeftExpireIcon)
  if isvalid(expireIconComp) and expireIconComp:IsVisible() then
    expireIconComp:SetRenderTranslation(FVector2D(x, y))
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 651-664.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:ShowItemNameComp]
IVCommonItemTemplate.ShowItemNameComp = function(self, bShow)
  if bShow then
    local topLeftIconTextComp = self:FindOrAdd(EComp.TopLeftIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.TopLeft)
    if topLeftIconTextComp then
      topLeftIconTextComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.ItemName)
      self:EnableComponent(EComp.TopLeftIconText, true)
      topLeftIconTextComp:RefreshComponent()
    end
  else
    self:EnableComponent(EComp.TopLeftIconText, false)
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 666-677.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:ShowGunStarComp]
IVCommonItemTemplate.ShowGunStarComp = function(self, bShow)
  if bShow then
    local bottomRightIconTextComp = self:FindOrAdd(EComp.BottomRightIconText, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight)
    if bottomRightIconTextComp then
      bottomRightIconTextComp:SetStyle(CommonWidgetConfig.EIVIconTextStyle.GunStar)
      self:EnableComponent(EComp.BottomRightIconText, true)
      bottomRightIconTextComp:RefreshComponent()
    end
  else
    self:EnableComponent(EComp.BottomRightIconText, false)
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 679-689.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:ShowLockComp]
IVCommonItemTemplate.ShowLockComp = function(self, bShow)
  if bShow then
    local maskLockComp = self:FindOrAdd(EComp.GreyMask, UIName2ID.IVMaskLockComponent, EIVSlotPos.MaskLayer)
    if maskLockComp then
      self:EnableComponent(EComp.GreyMask, true)
      maskLockComp._wtDesc:Collapsed()
    end
  else
    self:EnableComponent(EComp.GreyMask, false)
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 691-705.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:ShowStrByPos]
IVCommonItemTemplate.ShowStrByPos = function(self, bShow, str, eComp, eIVSlotPos)
  eComp = setdefault(eComp, EComp.BottomLeftIconText)
  eIVSlotPos = setdefault(eIVSlotPos, EIVSlotPos.BottomLeft)
  if bShow then
    local comp = self:FindOrAdd(eComp, UIName2ID.IVTextIconComponent, eIVSlotPos)
    if comp then
      self:RegisterComponent(eComp, comp)
      self:EnableComponent(eComp, true)
      comp:ShowTextOnly(str)
    end
  else
    self:EnableComponent(eComp, false)
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 707-718.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:AddCommercializeShadingComp]
IVCommonItemTemplate.AddCommercializeShadingComp = function(self)
  local itemFeature = self.item and self.item:GetFeature(EFeatureType.Adapter)
  if itemFeature and itemFeature:IsPendant() then
    local commercializeComp = self:FindOrAdd(EComp.CommercializeShading, UIName2ID.IVCommercializeShadingComponent, EIVSlotPos.BgLayer, EIVCompOrder.DefaultOrder)
    if commercializeComp then
      commercializeComp:RefreshComponent()
    end
    self:EnableComponent(EComp.CommercializeShading, true)
  else
    self:EnableComponent(EComp.CommercializeShading, false)
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 720-730.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:ShowLinkItemIcon]
IVCommonItemTemplate.ShowLinkItemIcon = function(self, bShow)
  if bShow then
    local crossoverIconComp = self:FindOrAdd(EComp.BottomRightLinkIcon, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight)
    if crossoverIconComp then
      self:EnableComponent(EComp.BottomRightLinkIcon, true)
      crossoverIconComp:ShowIconOnly("PaperSprite'/Game/BluePrints/UI/UMG/System/Store_Commercial/AN252G/Atlas/BakedSprite/Crossover_Icon_03.Crossover_Icon_03'")
    end
  else
    self:EnableComponent(EComp.BottomRightLinkIcon, false)
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 732-738.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:ShowAvailableStatus]
IVCommonItemTemplate.ShowAvailableStatus = function(self, bAvailable)
  if bAvailable then
    self:PlayIVAnimation("WBP_CommonItemTemplate_in_special_01", 0, EUMGSequencePlayMode.Forward, 1, true)
  else
    self:StopIVAnimation("WBP_CommonItemTemplate_in_special_01")
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 741-755.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:ShowKnifeLevel]
IVCommonItemTemplate.ShowKnifeLevel = function(self)
  local weaponFeature = self.item:GetFeature(EFeatureType.Weapon)
  if weaponFeature and weaponFeature:IsMeleeWeapon() then
    local meleeTable = Facade.TableManager:GetRowByKey("WeaponSkin/MeleeWeaponSkinDataTable", tostring(self.item.id))
    local level = meleeTable.LevelID
    local knifeLevelComp = self:FindOrAdd(EComp.BottomRightIconText2, UIName2ID.IVTextIconComponent, EIVSlotPos.BottomRight)
    if knifeLevelComp then
      knifeLevelComp:ShowTextOnly(string.format("Lv%s", level))
      self:EnableComponent(EComp.BottomRightIconText2, true)
    end
  else
    self:EnableComponent(EComp.BottomRightIconText2, false)
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 774-778.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:_OnHoveredFunc]
IVCommonItemTemplate.OnHoveredFunc = function(self)
  if self._fMouseEnterCallback then
    self._fMouseEnterCallback(self)
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 780-784.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:_OnUnHoveredFunc]
IVCommonItemTemplate.OnUnHoveredFunc = function(self)
  if self._fMouseLeaveCallback then
    self._fMouseLeaveCallback(self)
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 786-788.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:BindMouseEnterFunc]
IVCommonItemTemplate.BindMouseEnterFunc = function(self, MouseEnterCallback)
  self._fMouseEnterCallback = MouseEnterCallback
end

-- Original source @IVCommonItemTemplate.lua, lines 790-792.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:BindMouseLeaveFunc]
IVCommonItemTemplate.BindMouseLeaveFunc = function(self, fMouseLeaveCallback)
  self._fMouseLeaveCallback = fMouseLeaveCallback
end

-- Original source @IVCommonItemTemplate.lua, lines 794-801.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:OnPakDownloadResult]
IVCommonItemTemplate.OnPakDownloadResult = function(self, moduleName, bSuccess, errorCode)
  if bSuccess then
    local downLoadComp = self:GetComponent(EComp.TopRightDownload)
    if downLoadComp then
      downLoadComp:RefreshComponent()
    end
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 807-816.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:_InitShortcuts]
IVCommonItemTemplate.InitShortcuts = function(self)
  if IsHD() and self._bAllowRegisterShortcuts and not self._RemoveItem and self._fDispensingBtnTriggered then
    self._RemoveItem = self:AddInputActionBinding("Assembly_RemoveItem_Gamepad", EInputEvent.IE_Pressed, self._fDispensingBtnTriggered, self, EDisplayInputActionPriority.UI_Stack)
  end
  if IsHD() then
    CommonWidgetConfig.Events.evtItemDetailWeaponBulletMouseEnter:Invoke(self)
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 818-826.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:_RemoveShortcuts]
IVCommonItemTemplate.RemoveShortcuts = function(self)
  if IsHD() and self._RemoveItem then
    self:RemoveInputActionBinding(self._RemoveItem)
    self._RemoveItem = nil
  end
  if IsHD() then
    CommonWidgetConfig.Events.evtItemDetailWeaponBulletMouseLeave:Invoke(self)
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 829-834.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:BindDispensingBtnTriggeredCallback]
IVCommonItemTemplate.BindDispensingBtnTriggeredCallback = function(self, fDispensingBtnTriggered)
  if IsHD() then
    self._bAllowRegisterShortcuts = true
    self._fDispensingBtnTriggered = fDispensingBtnTriggered
  end
end

-- Original source @IVCommonItemTemplate.lua, lines 840-842.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:SetIsOnCommonPop]
IVCommonItemTemplate.SetIsOnCommonPop = function(self, bIsOn)
  self._bOnCommonPop = bIsOn or false
end

-- Original source @IVCommonItemTemplate.lua, lines 845-850.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:EnableTips]
IVCommonItemTemplate.EnableTips = function(self)
  if not IsHD() then
    return
  end
  self._wtTipsAnchor = UIUtil.WndTipsAnchor(self, "DFTipsAnchor_ConsolesTips", self._OnShowTips, self._OnHideTips)
end

-- Original source @IVCommonItemTemplate.lua, lines 852-854.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:SetTipsCallBack]
IVCommonItemTemplate.SetTipsCallBack = function(self, showTipsCallBack)
  self.showTipsCallBack = showTipsCallBack
end

-- Original source @IVCommonItemTemplate.lua, lines 856-876.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:_OnShowTips]
IVCommonItemTemplate.OnShowTips = function(self, reason)
  if not IsHD() then
    return
  end
  self:_OnHideTips()
  if not WidgetUtil.IsGamepad() then
    return
  end

  local function onTipLoaded(uiIns)
    if self.showTipsCallBack then
      self.showTipsCallBack(uiIns)
      self._wtTipsAnchor:BindTipsWidget(uiIns)
    end
  end

  self._ItemDetailTipHandle = Facade.UIManager:AsyncShowUI(UIName2ID.ItemDetailCommonKeyIconTips, onTipLoaded)
  CommonWidgetConfig.Events.evtItemDetailWeaponBulletMouseEnterTip:Invoke(self)
end

-- Original source @IVCommonItemTemplate.lua, lines 878-889.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.IVCommonItemTemplate][string:_OnHideTips]
IVCommonItemTemplate.OnHideTips = function(self, reason)
  if not IsHD() then
    return
  end
  self._wtTipsAnchor:UnBindTipsWidget()
  if self._ItemDetailTipHandle then
    Facade.UIManager:CloseUIByHandle(self._ItemDetailTipHandle)
    self._ItemDetailTipHandle = nil
  end
  CommonWidgetConfig.Events.evtItemDetailWeaponBulletMouseLeaveTip:Invoke(self)
end

return IVCommonItemTemplate
