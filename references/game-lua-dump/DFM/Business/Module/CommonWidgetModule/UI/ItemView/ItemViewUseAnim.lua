-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewUseAnim
-- Debug sources: @ItemViewUseAnim.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemViewUseAnim = {}

-- Original source @ItemViewUseAnim.lua, lines 24-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewUseAnim][string:SelfShouldShow]
ItemViewUseAnim.SelfShouldShow = function(item)
  local itemDuration = item and item:GetPreUseAnimSeconds() or 0
  return 0 < itemDuration
end

-- Original source @ItemViewUseAnim.lua, lines 29-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewUseAnim][string:Ctor]
ItemViewUseAnim.Ctor = function(self)
  self._rootVisiable = true
  self._defaultVisibility = ESlateVisibility.SelfHitTestInvisible
  self._tipsHandle = nil
  self._wtItemUseAnim = self:Wnd("ItemUseAnim", UIImage)
  self._wtItemUseCounter = self:Wnd("ItemUseCounter", UITextBlock)
  self._wtCancelBtn = self:Wnd("wtCancelBtn", UIButton)
  self._wtCancelBtn:Event("OnClicked", self._OnCancelBtnClicked, self)
  self._wtCancelIcon = self:Wnd("wtCancelIcon", UIImage)
  if IsHD() then
    self._wtCancelBtn:Event("OnHovered", self._OnHovered, self)
    self._wtCancelBtn:Event("OnUnHovered", self._OnUnHovered, self)
    self._bTryRefreshFocusInTimeOut = false
  end
end

-- Original source @ItemViewUseAnim.lua, lines 49-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewUseAnim][string:Destroy]
ItemViewUseAnim.Destroy = function(self)
  self:_ClearTimerHandle()
  self:RemoveAllLuaEvent()
end

-- Original source @ItemViewUseAnim.lua, lines 54-69.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewUseAnim][string:_OnHovered]
ItemViewUseAnim.OnHovered = function(self)
  if self._item then
    local playerUin = Facade.GameFlowManager:GetPlayerUin()
    if playerUin == self._item:GetItemUsingPlayerUin() then
      self._wtItemUseCounter:Collapsed()
      self._wtCancelIcon:SelfHitTestInvisible()
      if IsHD() and WidgetUtil.IsGamepad() then
        Module.CommonWidget.Config.Events.evtGlobalHoverItemViewUseAnim:Invoke(true, self._item, false)
      end
    end
  end
  self:ShowUsingTips()
end

-- Original source @ItemViewUseAnim.lua, lines 71-81.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewUseAnim][string:_OnUnHovered]
ItemViewUseAnim.OnUnHovered = function(self)
  self._wtItemUseCounter:SelfHitTestInvisible()
  self._wtCancelIcon:Collapsed()
  self:HideUsingTips()
  if IsHD() and WidgetUtil.IsGamepad() then
    Module.CommonWidget.Config.Events.evtGlobalHoverItemViewUseAnim:Invoke(false, self._item, false)
  end
end

-- Original source @ItemViewUseAnim.lua, lines 83-100.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewUseAnim][string:ShowUsingTips]
ItemViewUseAnim.ShowUsingTips = function(self)
  if Facade.GameFlowManager:IsInOBMode() then
    return
  end
  if self._item then
    local itemView = Module.CommonWidget:GetAssignedItemView(self._item)
    if itemView then
      local playerUin = Facade.GameFlowManager:GetPlayerUin()
      if playerUin == self._item:GetItemUsingPlayerUin() then
        local contents = {
          {
            id = UIName2ID.Assembled_CommonHDKeyTips_V1,
            data = {
              actionName = "CancelEquipAmmo"
            }
          }
        }
        self._tipsHandle = Module.CommonTips:ShowAssembledTips(contents, itemView:GetTipsAnchor())
      else
        local contents = {
          {
            id = UIName2ID.Assembled_CommonMessageTips_V2,
            data = {
              textContent = ItemMoveCmd.allItemMoveTip.ItemBeingUsedByOtherPlayer
            }
          }
        }
        self._tipsHandle = Module.CommonTips:ShowAssembledTips(contents, itemView:GetTipsAnchor())
      end
    end
  end
end

-- Original source @ItemViewUseAnim.lua, lines 102-108.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewUseAnim][string:HideUsingTips]
ItemViewUseAnim.HideUsingTips = function(self)
  local itemView = Module.CommonWidget:GetAssignedItemView(self._item)
  if self._tipsHandle and itemView then
    Module.CommonTips:RemoveAssembledTips(self._tipsHandle, itemView:GetTipsAnchor())
  end
  self._tipsHandle = nil
end

-- Original source @ItemViewUseAnim.lua, lines 113-135.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewUseAnim][string:EnableComponent]
ItemViewUseAnim.EnableComponent = function(self, bEnable)
  IVComponentBase.EnableComponent(self, bEnable)
  if IsHD() and (not bEnable or not self._item) then
    self:HideUsingTips()
    self:_ClearTimerHandle()
    return
  end
  if self._item:IsInUsing() then
    self:_CreateTimerHandle()
  else
    if IsHD() and WidgetUtil.IsGamepad() and self._bTryRefreshFocusInTimeOut == false then
      Module.CommonWidget.Config.Events.evtGlobalHoverItemViewUseAnim:Invoke(false, self._item, true)
    end
    self:_ClearTimerHandle()
  end
end

-- Original source @ItemViewUseAnim.lua, lines 141-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewUseAnim][string:_CreateTimerHandle]
ItemViewUseAnim.CreateTimerHandle = function(self)
  self:_ClearTimerHandle()
  self._tickTimer = Timer:NewIns(0.1, 0)
  self._tickTimer:AddListener(self.TickItemUseAnim, self)
  self._tickTimer:Start()
  self:TickItemUseAnim(0.1)
  if IsHD() and WidgetUtil.IsGamepad() then
    self._bTryRefreshFocusInTimeOut = false
  end
end

-- Original source @ItemViewUseAnim.lua, lines 156-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewUseAnim][string:_ClearTimerHandle]
ItemViewUseAnim.ClearTimerHandle = function(self)
  if self._tickTimer then
    self._tickTimer:Release()
    self._tickTimer = nil
  end
end

-- Original source @ItemViewUseAnim.lua, lines 163-212.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewUseAnim][string:TickItemUseAnim]
ItemViewUseAnim.TickItemUseAnim = function(self, delta)
  if not self._item then
    self:_ClearTimerHandle()
    return
  end
  local itemDuration = self._item:GetPreUseAnimSeconds()
  local useFinishTime = self._item:GetUseFinishTime()
  local reloadExtraDelay = self._item:GetReloadExtraDelay()
  if useFinishTime <= 0 then
    if self._rootVisiable then
      self._wtCancelBtn:Collapsed()
      self._rootVisiable = false
    end
    return
  end
  if not self._rootVisiable then
    self._wtCancelBtn:Visible()
    self._rootVisiable = true
  end
  local curTime = UGameplayBlueprintHelper.GetServerTimeSeconds(self)
  local dynamicMaterial = self._wtItemUseAnim:GetDynamicMaterial()
  if useFinishTime > curTime then
    local deltaSecond = itemDuration - math.max(0, useFinishTime - curTime)
    local percent = deltaSecond / itemDuration
    dynamicMaterial:SetScalarParameterValue("BC_Progress", percent)
    if 0 < reloadExtraDelay then
      dynamicMaterial:SetScalarParameterValue("BreakPos", reloadExtraDelay / itemDuration)
      dynamicMaterial:SetScalarParameterValue("BreakWidth", 0.03)
    else
      dynamicMaterial:SetScalarParameterValue("BreakWidth", 0)
    end
    self._wtItemUseCounter:SetText(string.format("%0.1fs", math.max(0, useFinishTime - curTime)))
  else
    self:SetVisibility(ESlateVisibility.Collapsed)
    if IsHD() and WidgetUtil.IsGamepad() and self._bTryRefreshFocusInTimeOut == false then
      Module.CommonWidget.Config.Events.evtGlobalHoverItemViewUseAnim:Invoke(false, self._item, true)
      self._bTryRefreshFocusInTimeOut = true
    end
    self:_ClearTimerHandle()
  end
end

-- Original source @ItemViewUseAnim.lua, lines 214-221.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.ItemViewUseAnim][string:_OnCancelBtnClicked]
ItemViewUseAnim.OnCancelBtnClicked = function(self)
  local playerUin = Facade.GameFlowManager:GetPlayerUin()
  if self._item and playerUin == self._item:GetItemUsingPlayerUin() then
    Module.Looting:DoCancelUseItem()
  elseif not IsHD() then
    Module.CommonTips:ShowSimpleTip(ItemMoveCmd.allItemMoveTip.ItemBeingUsedByOtherPlayer)
  end
end

return ItemViewUseAnim
