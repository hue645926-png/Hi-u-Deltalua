-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.LootingModule.Logic.LootingInputLogic
-- Debug sources: @LootingInputLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local LootingInputLogic = {}

-- Original source @LootingInputLogic.lua, lines 17-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingInputLogic][string:OnItemMove]
LootingInputLogic.OnItemMove = function(moveItemInfo)
  local hoverItem = Module.CommonWidget:GetHoverItem()
  if not hoverItem then
    return false
  end
  local item = moveItemInfo.item
  LootingLogic.CloseSimpleBtnListPanel(item)
  if IsHD() then
    LootingLogic.CloseTransferItemBtnListPanel(item)
  end
end

-- Original source @LootingInputLogic.lua, lines 33-43.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingInputLogic][string:OnIVClicked]
LootingInputLogic.OnIVClicked = function(itemView)
  local currentUIState = Module.Looting.Field:GetCurrentLootUIState()
  if currentUIState == LootingConfig.ELootUIState.None then
    return
  end
  LootingInputLogic.SetIVSelected(itemView, nil, false)
end

-- Original source @LootingInputLogic.lua, lines 45-60.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingInputLogic][string:SetIVSelected].<upvalue:internalSetSelected>
LootingInputLogic.SetIVSelected = function(selectedView, bFromDoubleClick, bRightClick, clickGlobalPosition)
  local item = selectedView and selectedView.item or nil
  if item then
    Module.CommonWidget:SetInGameSelectedItem(item)
    if bRightClick then
      LootingLogic.OpenSimpleBtnListPanel(selectedView, clickGlobalPosition)
    elseif Facade.UIManager:GetInputMonitor():IsKeyPressedByName("LeftShift") then
      LootingLogic.OpenItemSplitPanel(item, selectedView)
    else
      LootingLogic.OpenDetailPanel(selectedView)
    end
  end
end

-- Original source @LootingInputLogic.lua, lines 62-68.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingInputLogic][string:SetIVSelected].<upvalue:internalCancelSelected>
LootingInputLogic.SetIVSelected__L62_68 = function()
  local item = Module.CommonWidget:GetInGameSelectedItem()
  Module.CommonWidget:SetInGameSelectedItem(nil)
  LootingLogic.CloseDetailPanel()
end

-- Original source @LootingInputLogic.lua, lines 70-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.LootingModule.Logic.LootingInputLogic][string:SetIVSelected]
LootingInputLogic.SetIVSelected__L70_92 = function(selectedView, bForceSelected, bFromDoubleClick, bRightClick, clickGlobalPosition)
  local item = selectedView and selectedView.item or nil
  local oldSelectedItem = Module.CommonWidget:GetInGameSelectedItem()
  if bForceSelected == true then
    internalSetSelected(selectedView, bFromDoubleClick, bRightClick, clickGlobalPosition)
    return
  elseif bForceSelected == false then
    internalCancelSelected(selectedView)
    return
  end
  if oldSelectedItem ~= item then
    if oldSelectedItem then
      Module.CommonWidget:SetInGameSelectedItem(nil)
    end
    internalSetSelected(selectedView, bFromDoubleClick, bRightClick, clickGlobalPosition)
  else
    internalCancelSelected(selectedView)
  end
end

return LootingInputLogic
