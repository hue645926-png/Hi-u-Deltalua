-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic
-- Debug sources: @SOLHealthSystemLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLHealthSystemLogic = {}

-- Original source @SOLHealthSystemLogic.lua, lines 13-16.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:BindLuaEvents]
SOLHealthSystemLogic.BindLuaEvents = function()
  Server.LootingServer.Events.evtPlayerItemsFetched:AddListener(SOLHealthSystemLogic.OnPlayerItemsFetched)
  Server.LootingServer.Events.evtLootingItemMove:AddListener(SOLHealthSystemLogic._OnLootingItemMove)
end

-- Original source @SOLHealthSystemLogic.lua, lines 18-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:UnBindLuaEvents]
SOLHealthSystemLogic.UnBindLuaEvents = function()
  Server.LootingServer.Events.evtPlayerItemsFetched:RemoveListener(SOLHealthSystemLogic.OnPlayerItemsFetched)
  Server.LootingServer.Events.evtLootingItemMove:RemoveListener(SOLHealthSystemLogic._OnLootingItemMove)
end

-- Original source @SOLHealthSystemLogic.lua, lines 22-26.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:OnPlayerItemsFetched]
SOLHealthSystemLogic.OnPlayerItemsFetched = function()
end

-- Original source @SOLHealthSystemLogic.lua, lines 29-95.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:GetAllHealthItems]
SOLHealthSystemLogic.GetAllHealthItems = function(character)
  local itemHealthSortTable = Facade.TableManager:GetTable("ItemHealthSortTable")

  local function fIsHealthItem(item)
    local healthFeature = item:GetFeature(EFeatureType.Health)
    if healthFeature and healthFeature:IsHealthSystemItem() then
      return true
    end
    return false
  end

  local allHealthItems = Server.InventoryServer:GetItemsByCondition(fIsHealthItem)
  local itemHealthTable = Facade.TableManager:GetTable("ItemHealth")
  local existHealthItemIds = {}
  local resultItems = {}
  for key, itemBase in pairs(allHealthItems) do
    local parts = SOLHealthSystemLogic.FindUseableCharacterPartByItemId(character, itemBase.id)
    if 0 < #parts then
      table.insert(existHealthItemIds, tostring(itemBase.id))
      table.insert(resultItems, {bVirtual = false, data = itemBase})
    end
  end
  table.sort(resultItems, function(a, b)
    local itemA = a.data
    local itemB = b.data
    local aSort = itemHealthSortTable[tostring(itemA.id)]
    local bSort = itemHealthSortTable[tostring(itemB.id)]
    local aValue = 0
    local bValue = 0
    if aSort then
      aValue = aSort.SortIndex
    end
    if bSort then
      bValue = bSort.SortIndex
    end
    if aValue == bValue then
      if aSort then
        aValue = aSort.SortWeight
      end
      if bSort then
        bValue = bSort.SortWeight
      end
      return aValue < bValue
    end
    return aValue > bValue
  end)
  return resultItems
end

-- Original source @SOLHealthSystemLogic.lua, lines 96-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:_OnLootingItemMove]
SOLHealthSystemLogic.OnLootingItemMove = function(itemMoveInfo)
  local itemHealthRow = ItemConfigTool.GetHealthInfoById(item.id)
  if itemHealthRow then
    if itemMoveInfo.Reason == PropChangeType.Add or itemMoveInfo.Reason == PropChangeType.Del then
      Module.SOLHealthSystem.Field._bMedItemsDirty = true
    end
  else
    return
  end
end

-- Original source @SOLHealthSystemLogic.lua, lines 113-138.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:InitMedItemsMap]
SOLHealthSystemLogic.InitMedItemsMap = function()
  if Module.SOLHealthSystem.Field._bMedItemsDirty then
    local MedItemsMap = {}
    for _, item in Server.InventoryServer:GetItemsIterator() do
      local id = item.id
      local itemHealthRow = ItemConfigTool.GetHealthInfoById(id)
      if itemHealthRow then
        if MedItemsMap[itemHealthRow.SubType] == nil then
          MedItemsMap[itemHealthRow.SubType] = {}
        end
        table.insert(MedItemsMap[itemHealthRow.SubType], item)
      end
    end
    Module.SOLHealthSystem.Field.MedItemsMap = MedItemsMap
    Module.SOLHealthSystem.Field._bMedItemsDirty = false
    HUDToolBarLogic._SortMedItems(Module.SOLHealthSystem.Field.MedItemsMap)
  end
end

-- Original source @SOLHealthSystemLogic.lua, lines 141-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:GetLastestBuffs]
SOLHealthSystemLogic.GetLastestBuffs = function(character, num, part)
  if not isvalid(character) then
    return
  end
  local buffDatas = {}
  local buffArray = character:GetCharacterBuffArray()
  local existBuffIds = {}

  local function GetBuffNum(buffId)
    local num = 0
    for key, buffData in pairs(buffArray) do
      if buffData.BuffId == buffId and buffData.CharacterPart == part then
        num = num + 1
      end
    end
    return num
  end

  for index = 1, num do
    local buffData = SOLHealthSystemLogic.InnerGetLastestBuffs(buffArray, index, part, existBuffIds)
    if buffData then
      table.insert(existBuffIds, buffData.BuffId)
      table.insert(buffDatas, {
        data = buffData,
        num = GetBuffNum(buffData.BuffId)
      })
    end
  end
  return buffDatas
end

-- Original source @SOLHealthSystemLogic.lua, lines 167-183.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:InnerGetLastestBuffs]
SOLHealthSystemLogic.InnerGetLastestBuffs = function(buffArray, num, part, existBuffIds)
  local buffIndex = buffArray:Num() - num
  if 0 <= buffIndex and buffIndex < buffArray:Num() then
    local buffData = buffArray:Get(buffIndex)
    local buffRow = ItemConfigTool.GetBuffById(buffData.BuffID)
    if not table.contains(existBuffIds, buffData.BuffId) and buffRow and buffRow.IsDisplay and part == buffData.CharacterPart then
      return buffData
    else
      return SOLHealthSystemLogic.InnerGetLastestBuffs(buffArray, num + 1, part, existBuffIds)
    end
  end
  return nil
end

-- Original source @SOLHealthSystemLogic.lua, lines 185-190.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:GetVisbleBuffByPart]
SOLHealthSystemLogic.GetVisbleBuffByPart = function(character, part)
  if character then
    return
  end
  local buffArray = character:GetCharacterVisbleBuffs()
end

-- Original source @SOLHealthSystemLogic.lua, lines 192-219.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:GetAllBuffExcludeHealthBuff]
SOLHealthSystemLogic.GetAllBuffExcludeHealthBuff = function(character)
  if not character then
    return
  end
  local buffDatas = {}
  local buffArray = character:GetCharacterBuffArray()
  local existBuffIds = {}

  local function GetBuffNum(buffId)
    local num = 0
    for key, buffData in pairs(buffArray) do
      if buffData.BuffId == buffId and buffData.CharacterPart == ECharacterPart.None then
        num = num + 1
      end
    end
    return num
  end

  for index = 1, 10 do
    local buffData = SOLHealthSystemLogic.InnerGetBuffExcludeHealthBuff(buffArray, index, existBuffIds)
    if isvalid(buffData) then
      table.insert(existBuffIds, buffData.BuffId)
      table.insert(buffDatas, {
        data = ULuautils.CopyStruct(buffData),
        num = GetBuffNum(buffData.BuffId)
      })
    else
      break
    end
  end
  return buffDatas
end

-- Original source @SOLHealthSystemLogic.lua, lines 221-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:InnerGetBuffExcludeHealthBuff]
SOLHealthSystemLogic.InnerGetBuffExcludeHealthBuff = function(buffArray, num, existBuffIds)
  local buffIndex = buffArray:Num() - num
  if 0 <= buffIndex and buffIndex < buffArray:Num() then
    local buffData = buffArray:Get(buffIndex)
    local buffRow = ItemConfigTool.GetBuffById(buffData.BuffID)
    if not table.contains(existBuffIds, buffData.BuffId) and buffRow and buffRow.IsDisplay and buffData.CharacterPart == ECharacterPart.None then
      return buffData
    else
      return SOLHealthSystemLogic.InnerGetBuffExcludeHealthBuff(buffArray, num + 1, existBuffIds)
    end
  end
  return nil
end

-- Original source @SOLHealthSystemLogic.lua, lines 240-248.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:OpenPartItemDetailView]
SOLHealthSystemLogic.OpenPartItemDetailView = function(character, characterPart, partUIWidget, onCloseFun)
end

-- Original source @SOLHealthSystemLogic.lua, lines 251-256.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:ClosePartItemDetailView]
SOLHealthSystemLogic.ClosePartItemDetailView = function()
  if Module.SOLHealthSystem.Field.PartDetailViewUIHandler ~= nil then
    Facade.UIManager:CloseUIByHandle(Module.SOLHealthSystem.Field.PartDetailViewUIHandler)
    Module.SOLHealthSystem.Field.PartDetailViewUIHandle = nil
  end
end

-- Original source @SOLHealthSystemLogic.lua, lines 264-281.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:IsHealthItemNeedChoicePart]
SOLHealthSystemLogic.IsHealthItemNeedChoicePart = function(itemId)
  local healthRow = ItemConfigTool.GetHealthInfoById(itemId)
  if not healthRow then
    return false
  end
  local needChoicePart = false
  for key, Tag in pairs(healthRow.FunctionTags) do
    if Tag == EUseItemFunctionType.Bleeding or Tag == EUseItemFunctionType.PartHealth or Tag == EUseItemFunctionType.Fracture then
      needChoicePart = true
      break
    end
    return false
  end
  return needChoicePart ~= nil
end

-- Original source @SOLHealthSystemLogic.lua, lines 283-299.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:FindUseableCharacterPartByItemId]
SOLHealthSystemLogic.FindUseableCharacterPartByItemId = function(character, itemId)
  local healthRow = ItemConfigTool.GetHealthInfoById(itemId)
  if not healthRow then
    return {}
  end
  local canUsePart = {}
  for key, functionTag in pairs(healthRow.FunctionTags) do
    for part = 1, ECharacterPart.LeftLeg do
      local result = UInventoryUseItemManager.StaticCheckHealthItemCanUseByFunctionType(character, functionTag, part)
      if result == EItemUseCondition.ItemUseCondition_OK then
        table.insert(canUsePart, part)
      end
    end
  end
  return canUsePart
end

-- Original source @SOLHealthSystemLogic.lua, lines 302-317.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:FindUseableCharacterPart]
SOLHealthSystemLogic.FindUseableCharacterPart = function(character, healthRow)
  if not healthRow then
    return {}
  end
  local canUsePart = {}
  for key, functionTag in pairs(healthRow.FunctionTags) do
    for part = 1, ECharacterPart.LeftLeg do
      local result = UInventoryUseItemManager.StaticCheckHealthItemCanUseByFunctionType(character, functionTag, part)
      if result == EItemUseCondition.ItemUseCondition_OK then
        table.insert(canUsePart, part)
      end
    end
  end
  return canUsePart
end

-- Original source @SOLHealthSystemLogic.lua, lines 320-354.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:UseItem]
SOLHealthSystemLogic.UseItem = function(itemData, wantUsePart)
  local part = 0
  if Module.SOLHealthSystem.Field.curWantUsePart then
    part = Module.SOLHealthSystem.Field.curWantUsePart
  end
  if wantUsePart then
    part = wantUsePart
  end
  local reason = 0
  if itemData then
    local invMgr = Facade.GameFlowManager:GetCharacterInventoryMgr()
    local cppItemInfo = itemData:GetRawCppInfo()
    if isvalid(cppItemInfo) then
      reason = invMgr:AttemptUseItem(cppItemInfo, part, EUseItemInputSource.Health)
    end
  end
  Module.SOLHealthSystem.Field.curWantUsePart = 0
  Module.SOLHealthSystem.Field.curWantUseItem = nil
  Module.SOLHealthSystem.Field.bWaitChoicePart = false
  Module.SOLHealthSystem.Config.evtOnDragUsingItem:Invoke(itemData)
  Module.SOLHealthSystem.Config.evtOnStartUsingItem:Invoke(itemData)
  return reason
end

-- Original source @SOLHealthSystemLogic.lua, lines 356-359.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:CancelItem]
SOLHealthSystemLogic.CancelItem = function(character)
  local useItemMgr = UInventoryUseItemManager.Get(character)
  useItemMgr:AttemptCancelUseItem(0)
end

-- Original source @SOLHealthSystemLogic.lua, lines 361-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:IsCharacterUsingItem]
SOLHealthSystemLogic.IsCharacterUsingItem = function()
  local character = Module.SOLHealthSystem.Field.character
  if isvalid(character) and isvalid(character.Blackboard) then
    return character.Blackboard.bIsUsingItems
  end
  return false
end

-- Original source @SOLHealthSystemLogic.lua, lines 369-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:SelectItemRow]
SOLHealthSystemLogic.SelectItemRow = function(character, wantUseItem)
  if not wantUseItem then
    return
  end
  local bNeedChoicePart = SOLHealthSystemLogic.IsHealthItemNeedChoicePart(wantUseItem.id)
  if bNeedChoicePart then
    local parts = SOLHealthSystemLogic.FindUseableCharacterPartByItemId(character, wantUseItem.id)
    if 0 < #parts then
      Module.SOLHealthSystem.Field.curWantUseItem = wantUseItem
      Module.SOLHealthSystem.Field.usableParts = parts
      Module.SOLHealthSystem.Field.bWaitChoicePart = true
      Module.SOLHealthSystem.Config.evtSelectUseItemRow:Invoke(wantUseItem.id, parts)
    end
  else
    Module.SOLHealthSystem.Field.curWantUseItem = wantUseItem
    Module.SOLHealthSystem.Field.usableParts = {}
    Module.SOLHealthSystem.Config.evtSelectUseItemRow:Invoke(wantUseItem.id, {})
  end
end

-- Original source @SOLHealthSystemLogic.lua, lines 389-396.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:CancelSelectItemRow]
SOLHealthSystemLogic.CancelSelectItemRow = function()
  if Module.SOLHealthSystem.Field.curWantUseItem then
    Module.SOLHealthSystem.Field.curWantUseItem = nil
    Module.SOLHealthSystem.Field.curWantUsePart = 0
    Module.SOLHealthSystem.Field.bWaitChoicePart = false
    Module.SOLHealthSystem.Config.evtCancelSelectUseItemRow:Invoke()
  end
end

-- Original source @SOLHealthSystemLogic.lua, lines 398-411.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.SOLHealthSystemLogic][string:ChoiceWantUsePart]
SOLHealthSystemLogic.ChoiceWantUsePart = function(healthPart, bSelect)
  if Module.SOLHealthSystem.Field.curWantUseItem ~= nil and Module.SOLHealthSystem.Field.bWaitChoicePart and table.contains(Module.SOLHealthSystem.Field.usableParts, healthPart) then
    if bSelect then
      Module.SOLHealthSystem.Field.curWantUsePart = healthPart
      Module.SOLHealthSystem.Config.evtOnSelectWantUsePart:Invoke(healthPart)
    else
      Module.SOLHealthSystem.Field.curWantUsePart = 0
      Module.SOLHealthSystem.Config.evtOnSelectWantUsePart:Invoke(0)
    end
  end
end

return SOLHealthSystemLogic
