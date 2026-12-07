-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.Logic.ItemViewLogic
-- Debug sources: @ItemViewLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local ItemViewLogic = {}

-- Original source @ItemViewLogic.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.ItemViewLogic][string:StartGrabLogic].<upvalue:getField>
ItemViewLogic.StartGrabLogic = function()
  return Module.CommonWidget.Field
end

-- Original source @ItemViewLogic.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.ItemViewLogic][string:ResetItemMultiSelection].<upvalue:getSelfConfig>
ItemViewLogic.ResetItemMultiSelection = function()
  return Module.CommonWidget.Config
end

-- Original source @ItemViewLogic.lua, lines 21-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.ItemViewLogic][string:SingleSelectItem]
ItemViewLogic.SingleSelectItem = function(item, bForceSelected)
  local oldSelectedItem = getField():GetSingleSelectedItem()
  if oldSelectedItem ~= item then
    if oldSelectedItem then
      CommonWidgetConfig.Events.evtItemSetSelected:Invoke(oldSelectedItem, false)
    end
    getField():SetSingleSelectedItem(item)
    CommonWidgetConfig.Events.evtItemSetSelected:Invoke(item, true)
  elseif bForceSelected == nil then
    CommonWidgetConfig.Events.evtItemSetSelected:Invoke(oldSelectedItem, false)
    getField():SetSingleSelectedItem(nil)
  else
    CommonWidgetConfig.Events.evtItemSetSelected:Invoke(oldSelectedItem, bForceSelected)
    if not bForceSelected then
      getField():SetSingleSelectedItem(nil)
    end
  end
end

-- Original source @ItemViewLogic.lua, lines 43-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.ItemViewLogic][string:CancelItemSingleSelect]
ItemViewLogic.CancelItemSingleSelect = function()
  local oldSelectedItem = getField():GetSingleSelectedItem()
  CommonWidgetConfig.Events.evtItemSetSelected:Invoke(oldSelectedItem, false)
  getField():SetSingleSelectedItem(nil)
end

-- Original source @ItemViewLogic.lua, lines 49-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.ItemViewLogic][string:SetSelectedMode]
ItemViewLogic.SetSelectedMode = function(bInMultipleMode)
  getField():SetInMultiSelectedMode(bInMultipleMode)
  ItemViewLogic.ResetItemMultiSelection()
end

-- Original source @ItemViewLogic.lua, lines 53-56.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.ItemViewLogic][string:SetItemMultiSelected]
ItemViewLogic.SetItemMultiSelected = function(item, bSelected)
  getField():SetMultiSelectItem(item, bSelected)
  getSelfConfig().Events.evtPostItemMultiSelected:Invoke(item, bSelected)
end

-- Original source @ItemViewLogic.lua, lines 58-61.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.ItemViewLogic][string:ResetItemMultiSelection]
ItemViewLogic.ResetItemMultiSelection__L58_61 = function()
  getField():ResetMultiSelectedItem()
  getSelfConfig().Events.evtPostItemMultiSelected:Invoke(nil)
end

-- Original source @ItemViewLogic.lua, lines 63-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.ItemViewLogic][string:CheckItemMultiSelected]
ItemViewLogic.CheckItemMultiSelected = function(item)
  local allSelectItems = getField():GetMultiSelectedItems()
  return allSelectItems[item] == true
end

-- Original source @ItemViewLogic.lua, lines 68-104.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.ItemViewLogic][string:SetItemOperMode]
ItemViewLogic.SetItemOperMode = function(operMode)
  getField():SetItemOperMode(operMode)
  logerror("ItemViewLogic.SetItemOperMode", operMode)
  local bInMultiMode, bForceShowPrice, bShowDoubleClickEffectTip, bForceShowWeight
  if operMode == EItemOperaMode.SellMode then
    bInMultiMode = true
    bForceShowPrice = true
    bShowDoubleClickEffectTip = false
    bForceShowWeight = false
  elseif operMode == EItemOperaMode.GiftMode then
    bInMultiMode = false
    bForceShowPrice = true
    bShowDoubleClickEffectTip = false
    bForceShowWeight = false
  elseif operMode == EItemOperaMode.ArchiveMode then
    bInMultiMode = true
    bForceShowPrice = false
    bShowDoubleClickEffectTip = false
    bForceShowWeight = false
  elseif operMode == EItemOperaMode.WeigthMode then
    bInMultiMode = false
    bForceShowPrice = false
    bShowDoubleClickEffectTip = false
    bForceShowWeight = true
  else
    bInMultiMode = false
    bShowDoubleClickEffectTip = true
    bForceShowPrice = false
  end
  getField():SetInMultiSelectedMode(bInMultiMode)
  getField():SetGlobalItemShowPrice(bForceShowPrice)
  getField():SetGlobalItemShowDoubleClickHint(bShowDoubleClickEffectTip)
  getField():SetGlobalItemShowWeigth(bForceShowWeight)
  CommonWidgetConfig.Events.evtItemOperaModeChanged:Invoke(operMode)
end

-- Original source @ItemViewLogic.lua, lines 106-109.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.ItemViewLogic][string:StartGrabLogic]
ItemViewLogic.StartGrabLogic__L106_109 = function(grabItem)
  getField():SetInGrabMode(true)
  getField():SetCurGrabItem(grabItem)
end

-- Original source @ItemViewLogic.lua, lines 111-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.Logic.ItemViewLogic][string:StopGrabLogic]
ItemViewLogic.StopGrabLogic = function()
  getField():SetInGrabMode(false)
  getField():SetCurGrabItem(nil)
end

return ItemViewLogic
