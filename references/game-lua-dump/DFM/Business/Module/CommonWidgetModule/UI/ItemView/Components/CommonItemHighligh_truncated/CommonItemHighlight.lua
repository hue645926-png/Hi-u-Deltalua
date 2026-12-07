-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>
-- Debug sources: @CommonItemHighlight.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonItemHighligh_truncated = {}

-- Original source @CommonItemHighlight.lua, lines 40-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:RefreshDragHintStatus].<upvalue:isValidHighlightStyle>
CommonItemHighligh_truncated.RefreshDragHintStatus = function(style)
  return style == CommonItemHighlight.EHighlightStyle.ReplaceValid or style == CommonItemHighlight.EHighlightStyle.PutInValid or style == CommonItemHighlight.EHighlightStyle.CommonValid
end

-- Original source @CommonItemHighlight.lua, lines 46-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:Ctor]
CommonItemHighligh_truncated.Ctor = function(self)
  self._lastPlayFrame = -1
  self.putNumTxt = self:Wnd("DFTextBlock_87", UITextBlock)
end

-- Original source @CommonItemHighlight.lua, lines 51-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:SetHighlightStyle]
CommonItemHighligh_truncated.SetHighlightStyle = function(self, style)
  if self:IsPlayingAnimation() then
    self:StopAllAnimations()
  end
  self:SetCppValue("Type", style)
  self:Set_Type()
end

-- Original source @CommonItemHighlight.lua, lines 60-63.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:IsSetInValid]
CommonItemHighligh_truncated.IsSetInValid = function(self)
  return self.__cppinst.Type == CommonItemHighlight.EHighlightStyle.ReplaceInvalid or self.__cppinst.Type == CommonItemHighlight.EHighlightStyle.CommonInvalid
end

-- Original source @CommonItemHighlight.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:PlayDropValidAnim]
CommonItemHighligh_truncated.PlayDropValidAnim = function(self)
  self:SetHighlightStyle(CommonItemHighlight.EHighlightStyle.CommonValid)
end

-- Original source @CommonItemHighlight.lua, lines 76-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:PlayDropReplaceValidAnim]
CommonItemHighligh_truncated.PlayDropReplaceValidAnim = function(self)
  self:SetHighlightStyle(CommonItemHighlight.EHighlightStyle.ReplaceValid)
end

-- Original source @CommonItemHighlight.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:PlayDoubleValidAnim]
CommonItemHighligh_truncated.PlayDoubleValidAnim = function(self)
  self:SetHighlightStyle(CommonItemHighlight.EHighlightStyle.DoubleValid)
end

-- Original source @CommonItemHighlight.lua, lines 87-89.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:SetPutInValid]
CommonItemHighligh_truncated.SetPutInValid = function(self)
  self:SetHighlightStyle(CommonItemHighlight.EHighlightStyle.PutInValid)
end

-- Original source @CommonItemHighlight.lua, lines 91-93.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:SetPutInInvalid]
CommonItemHighligh_truncated.SetPutInInvalid = function(self)
  self:SetHighlightStyle(CommonItemHighlight.EHighlightStyle.PutInInvalid)
end

-- Original source @CommonItemHighlight.lua, lines 99-101.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:SetCommonInvalid]
CommonItemHighligh_truncated.SetCommonInvalid = function(self)
  self:SetHighlightStyle(CommonItemHighlight.EHighlightStyle.CommonInvalid)
end

-- Original source @CommonItemHighlight.lua, lines 108-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:SetPutInIcon]
CommonItemHighligh_truncated.SetPutInIcon = function(self)
  self:SetHighlightStyle(2)
  self.putNumTxt:Collapsed()
end

-- Original source @CommonItemHighlight.lua, lines 113-115.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:SetDoubleInvalid]
CommonItemHighligh_truncated.SetDoubleInvalid = function(self)
  self:SetHighlightStyle(CommonItemHighlight.EHighlightStyle.DoubleInvalid)
end

-- Original source @CommonItemHighlight.lua, lines 117-119.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:PlayBreathAnim]
CommonItemHighligh_truncated.PlayBreathAnim = function(self)
  self:_PlayWidgetAnim(self.Anim_Breathing, false, false)
end

-- Original source @CommonItemHighlight.lua, lines 121-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:PlayDropReplaceInvalidAnim]
CommonItemHighligh_truncated.PlayDropReplaceInvalidAnim = function(self)
  self:SetHighlightStyle(CommonItemHighlight.EHighlightStyle.ReplaceInvalid)
  self:_PlayWidgetAnim(self.Anim_Breathing, true, false)
end

-- Original source @CommonItemHighlight.lua, lines 126-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:PlayDropReplaceExtInvalidAnim]
CommonItemHighligh_truncated.PlayDropReplaceExtInvalidAnim = function(self)
  self:SetHighlightStyle(CommonItemHighlight.EHighlightStyle.ReplaceInvalid)
end

-- Original source @CommonItemHighlight.lua, lines 131-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:PlayWarningAnim]
CommonItemHighligh_truncated.PlayWarningAnim = function(self)
  self:SetHighlightStyle(CommonItemHighlight.EHighlightStyle.CommonInvalid)
  self:_PlayWidgetAnim(self.Anima_Warning, false, true)
end

-- Original source @CommonItemHighlight.lua, lines 136-139.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:PlayClick2ExchangeAnim]
CommonItemHighligh_truncated.PlayClick2ExchangeAnim = function(self)
  self:SetHighlightStyle(CommonItemHighlight.EHighlightStyle.Click2Exchange)
  self:_PlayWidgetAnim(self.Anima_loop_01, true, false)
end

-- Original source @CommonItemHighlight.lua, lines 143-290.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:RefreshDragHintStatus]
CommonItemHighligh_truncated.RefreshDragHintStatus__L143_290 = function(self, dragDropInfo, slot, bIsDragEnter, bNeedPermanentHighLight, bNeedSnapHighLight)
  local item = dragDropInfo.item
  local featureType = item:GetFeatureType()
  local allAvailableSlots = dragDropInfo.allAvailableSlots
  local targetHighlightStyle, bValid
  local loadAmmoResult = false
  local bCanFastEquip = false
  local navLightSlot
  if slot then
    local equipItem = slot:GetEquipItem()
    local equipItemFeatureType = equipItem and equipItem:GetFeatureType() or EFeatureType.None
    loadAmmoResult = equipItem and ItemOperaTool.CheckLoadingAmmoAvailable(item, equipItem) or ELoadAmmoResult.NoLoadAmmoLogic
    if featureType == EFeatureType.Adapter and equipItemFeatureType == EFeatureType.Weapon then
      bCanFastEquip = Module.FastEquip:CheckFastEquip(item, equipItem, false)
      if bCanFastEquip then
        targetHighlightStyle = CommonItemHighlight.EHighlightStyle.PutInValid
      else
        targetHighlightStyle = CommonItemHighlight.EHighlightStyle.PutInInvalid
      end
    elseif loadAmmoResult ~= ELoadAmmoResult.NoLoadAmmoLogic then
      if loadAmmoResult == ELoadAmmoResult.Success then
        targetHighlightStyle = CommonItemHighlight.EHighlightStyle.CommonValid
      else
        targetHighlightStyle = CommonItemHighlight.EHighlightStyle.CommonInvalid
      end
    else
      bValid = table.contains(allAvailableSlots, slot)
      local slotGroup = slot:GetSlotGroup()
      if not bValid and slot:IsEquipContainerSlot() and slot:GetEquipItem() and Server.InventoryServer:GetEquipmentDefaultSlot(item, slotGroup) ~= slot then
        local refContainerSlotType = slot:GetContainerSlotType()
        local refContainerSlot = Server.InventoryServer:GetSlot(refContainerSlotType, slotGroup)
        bValid = table.contains(allAvailableSlots, refContainerSlot)
        if bValid then
          targetHighlightStyle = CommonItemHighlight.EHighlightStyle.PutInValid
        else
          targetHighlightStyle = CommonItemHighlight.EHighlightStyle.PutInInvalid
        end
      elseif bValid then
        if equipItem then
          if ItemBaseTool.CheckItemCanCombine(item, equipItem) then
            targetHighlightStyle = CommonItemHighlight.EHighlightStyle.CommonValid
          elseif equipItem.gid == item.gid then
            targetHighlightStyle = CommonItemHighlight.EHighlightStyle.CommonValid
          else
            targetHighlightStyle = CommonItemHighlight.EHighlightStyle.ReplaceValid
            navLightSlot = slot
          end
        else
          targetHighlightStyle = CommonItemHighlight.EHighlightStyle.CommonValid
          navLightSlot = slot
        end
      elseif equipItem then
        targetHighlightStyle = CommonItemHighlight.EHighlightStyle.ReplaceInvalid
      else
        targetHighlightStyle = CommonItemHighlight.EHighlightStyle.CommonInvalid
      end
    end
  else
    bValid = false
    targetHighlightStyle = CommonItemHighlight.EHighlightStyle.CommonInvalid
  end
  local bIsEquipContainer = slot:IsEquipContainerSlot()
  local bVisible = false
  if bIsDragEnter then
    bVisible = true
  elseif not bValid or bIsEquipContainer and slot and slot ~= dragDropInfo.defaultTargetSlot then
  else
    bVisible = true
  end
  if bVisible and slot then
    local equipItem = slot:GetEquipItem()
    local ItemView = Module.CommonWidget:GetAssignedItemView(equipItem)
    if equipItem and ItemView then
      if targetHighlightStyle == CommonItemHighlight.EHighlightStyle.CommonInvalid or targetHighlightStyle == CommonItemHighlight.EHighlightStyle.ReplaceInvalid then
        bVisible = false
        ItemView:ToggleHighlightComponent(true, false)
      else
        bVisible = false
        if ItemView:IsInPermanentHighLight() or bNeedSnapHighLight then
          ItemView:ToggleHighlightComponent(true, true, true)
        else
          ItemView:ToggleHighlightComponent(true, true)
        end
      end
    end
  end
  if bNeedPermanentHighLight then
    self:SelfHitTestInvisible()
    if bVisible then
      self:SetHighlightStyle(CommonItemHighlight.EHighlightStyle.DoubleValid)
    else
      self:SetHighlightStyle(targetHighlightStyle)
    end
    return navLightSlot
  end
  if bVisible then
    self:SelfHitTestInvisible()
    self:SetHighlightStyle(targetHighlightStyle)
    if isValidHighlightStyle(targetHighlightStyle) then
    else
    end
  else
    self:Collapsed()
  end
  return navLightSlot
end

-- Original source @CommonItemHighlight.lua, lines 292-313.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:RefreshDragHintState]
CommonItemHighligh_truncated.RefreshDragHintState = function(self, item, bIsValid, bIsDragEnter, bNeedPermanentHighLight)
  local ItemView = Module.CommonWidget:GetAssignedItemView(item)
  if item and ItemView then
    ItemView:ToggleHighlightComponent(true, bIsValid, bIsDragEnter)
  end
end

-- Original source @CommonItemHighlight.lua, lines 318-322.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:StopAllHighlights]
CommonItemHighligh_truncated.StopAllHighlights = function(self)
  if self:IsPlayingAnimation() then
    self:StopAllAnimations()
  end
end

-- Original source @CommonItemHighlight.lua, lines 324-326.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:IsPlayingPutInValidAnim]
CommonItemHighligh_truncated.IsPlayingPutInValidAnim = function(self)
  return self:IsAnimationPlaying(self.Anim_Into)
end

-- Original source @CommonItemHighlight.lua, lines 328-330.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:IsPlayingHighlightAnim]
CommonItemHighligh_truncated.IsPlayingHighlightAnim = function(self)
  return self:IsAnimationPlaying(self.Anim_Twinkle)
end

-- Original source @CommonItemHighlight.lua, lines 332-341.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:PlayPutInValidAnim]
CommonItemHighligh_truncated.PlayPutInValidAnim = function(self, bAutoHideWhenFinished)
  if self:_CheckIsPlayingThisFrame() then
    return
  end
  self:SelfHitTestInvisible()
  self:SetHighlightStyle(CommonItemHighlight.EHighlightStyle.PutInValid)
  self:_PlayWidgetAnim(self.Anim_Into, false, bAutoHideWhenFinished)
end

-- Original source @CommonItemHighlight.lua, lines 344-350.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:PlayNavLightAnim]
CommonItemHighligh_truncated.PlayNavLightAnim = function(self, bAutoHideWhenFinished)
  self:SetHighlightStyle(2)
  self.putNumTxt:Collapsed()
  self:SelfHitTestInvisible()
  self:_PlayWidgetAnim(self.Anim_Into, false, bAutoHideWhenFinished)
end

-- Original source @CommonItemHighlight.lua, lines 354-363.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:PlayHighlightAnim]
CommonItemHighligh_truncated.PlayHighlightAnim = function(self, bAutoHideWhenFinished)
  if self:_CheckIsPlayingThisFrame() then
    return
  end
  self:SelfHitTestInvisible()
  self:SetHighlightStyle(CommonItemHighlight.EHighlightStyle.ItemHighlight)
  return self:_PlayWidgetAnim(self.Anim_Twinkle, false, bAutoHideWhenFinished)
end

-- Original source @CommonItemHighlight.lua, lines 367-376.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:PlayHighlightAnim_DoubleClick]
CommonItemHighligh_truncated.PlayHighlightAnim_DoubleClick = function(self, bAutoHideWhenFinished)
  if self:_CheckIsPlayingThisFrame() then
    return
  end
  self:SelfHitTestInvisible()
  self:SetHighlightStyle(CommonItemHighlight.EHighlightStyle.ItemHighlight)
  return self:_PlayWidgetAnim(self.Anim_DoubleClik, false, bAutoHideWhenFinished)
end

-- Original source @CommonItemHighlight.lua, lines 380-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:PlayItemHighlight]
CommonItemHighligh_truncated.PlayItemHighlight = function(self, bAutoHideWhenFinished)
  local bTriggerFromDoubleClick = ItemMoveCmd.LastMoveOperation == ItemMoveCmd.EFromOperation.ItemViewDoubleClick
  if bTriggerFromDoubleClick then
    return self:PlayHighlightAnim_DoubleClick(bAutoHideWhenFinished)
  else
    return self:PlayHighlightAnim(bAutoHideWhenFinished)
  end
end

-- Original source @CommonItemHighlight.lua, lines 391-394.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:PlayGuideHighlight]
CommonItemHighligh_truncated.PlayGuideHighlight = function(self, bAutoHideWhenFinished)
  self:SetHighlightStyle(CommonItemHighlight.EHighlightStyle.CommonValid)
  self:_PlayWidgetAnim(self.Anim_GuideHighlight, false, bAutoHideWhenFinished)
end

-- Original source @CommonItemHighlight.lua, lines 396-404.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:_CheckIsPlayingThisFrame]
CommonItemHighligh_truncated.CheckIsPlayingThisFrame = function(self)
  local curFrameIndex = LuaTickController:Get():GetFrameIndex()
  if curFrameIndex > self._lastPlayFrame then
    self._lastPlayFrame = curFrameIndex
    return false
  end
  return true
end

-- Original source @CommonItemHighlight.lua, lines 406-422.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.CommonItemHighligh<truncated>][string:_PlayWidgetAnim]
CommonItemHighligh_truncated.PlayWidgetAnim = function(self, animation, bLoop, bAutoHideWhenFinished)
  bAutoHideWhenFinished = setdefault(bAutoHideWhenFinished, false)
  Timer.CancelDelay(self._autoHideHandle)
  self._autoHideHandle = nil
  local bRestoreState = true
  self:PlayAnimation(animation, 0, bLoop and 0 or 1, EUMGSequencePlayMode.Forward, 1, bRestoreState)
  if bAutoHideWhenFinished then
    local function fAutoHide(selfIns)
      selfIns:Collapsed()
    end
    
    self._autoHideHandle = Timer.DelayCall(animation:GetEndTime(), fAutoHide, self)
  end
  return animation:GetEndTime()
end

return CommonItemHighligh_truncated
