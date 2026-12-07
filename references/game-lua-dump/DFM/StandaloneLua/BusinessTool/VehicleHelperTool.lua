-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.StandaloneLua.BusinessTool.VehicleHelperTool
-- Debug sources: @VehicleHelperTool.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local VehicleHelperTool = {}

-- Original source @VehicleHelperTool.lua, lines 8-10.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetAllVehicleItemIDs].<upvalue:GetVehicleUnlockDataTable>
VehicleHelperTool.GetAllVehicleItemIDs = function()
  return Facade.TableManager:GetTable("Vehicle/VehicleUnlock")
end

-- Original source @VehicleHelperTool.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleModificationRuleInfoByIDAndPartID].<upvalue:GetVehicleModificationRulesDataTable>
VehicleHelperTool.GetVehicleModificationRuleInfoByIDAndPartID = function()
  return Facade.TableManager:GetTable("Vehicle/VehicleModificationRules")
end

-- Original source @VehicleHelperTool.lua, lines 16-18.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleModificationTabImgPathByTabID].<upvalue:GetVehicleModificationTabDataTable>
VehicleHelperTool.GetVehicleModificationTabImgPathByTabID = function()
  return Facade.TableManager:GetTable("Vehicle/VehicleModificationTab")
end

-- Original source @VehicleHelperTool.lua, lines 20-22.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleDescByID].<upvalue:GetVehicleSkinDataTable>
VehicleHelperTool.GetVehicleDescByID = function()
  return Facade.TableManager:GetTable("Vehicle/VehicleSkin")
end

-- Original source @VehicleHelperTool.lua, lines 24-37.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleSkinNameByID]
VehicleHelperTool.GetVehicleSkinNameByID = function(itemID)
  itemID = setdefault(itemID, 0)
  local vehicleSkinDataTable = GetVehicleSkinDataTable()
  local bIsValid = isvalid(vehicleSkinDataTable)
  if not bIsValid then
    return nil
  end
  for _, vehicleSkinInfo in pairs(vehicleSkinDataTable) do
    if itemID == tonumber(vehicleSkinInfo.SkinID) then
      return tostring(vehicleSkinInfo.SkinName)
    end
  end
  return nil
end

-- Original source @VehicleHelperTool.lua, lines 39-52.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleDefaultSkinAppearanceIDByID]
VehicleHelperTool.GetVehicleDefaultSkinAppearanceIDByID = function(itemID)
  itemID = setdefault(itemID, 0)
  local vehicleSkinDataTable = GetVehicleSkinDataTable()
  local bIsValid = isvalid(vehicleSkinDataTable)
  if not bIsValid then
    return 0
  end
  for _, vehicleSkinInfo in pairs(vehicleSkinDataTable) do
    if itemID == tonumber(vehicleSkinInfo.SkinID) then
      return tonumber(vehicleSkinInfo.DefaultSkinAppearanceID)
    end
  end
  return 0
end

-- Original source @VehicleHelperTool.lua, lines 54-67.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleDescByID]
VehicleHelperTool.GetVehicleDescByID__L54_67 = function(itemID)
  itemID = setdefault(itemID, 0)
  local vehicleSkinDataTable = GetVehicleSkinDataTable()
  local bIsValid = isvalid(vehicleSkinDataTable)
  if not bIsValid then
    return nil
  end
  for _, vehicleSkinInfo in pairs(vehicleSkinDataTable) do
    if itemID == tonumber(vehicleSkinInfo.SkinID) then
      return tostring(vehicleSkinInfo.SkinDescription)
    end
  end
  return nil
end

-- Original source @VehicleHelperTool.lua, lines 69-82.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleNameByID]
VehicleHelperTool.GetVehicleNameByID = function(itemID)
  itemID = setdefault(itemID, 0)
  local vehicleUnlockDataTable = GetVehicleUnlockDataTable()
  local bIsValid = isvalid(vehicleUnlockDataTable)
  if not bIsValid then
    return nil
  end
  for _, vehicleUnlockInfo in pairs(vehicleUnlockDataTable) do
    if itemID == tonumber(vehicleUnlockInfo.ID) then
      return tostring(vehicleUnlockInfo.VehicleName)
    end
  end
  return nil
end

-- Original source @VehicleHelperTool.lua, lines 84-97.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleDescByVehicleId]
VehicleHelperTool.GetVehicleDescByVehicleId = function(itemID)
  itemID = setdefault(itemID, 0)
  local vehicleUnlockDataTable = GetVehicleUnlockDataTable()
  local bIsValid = isvalid(vehicleUnlockDataTable)
  if not bIsValid then
    return nil
  end
  for _, vehicleUnlockInfo in pairs(vehicleUnlockDataTable) do
    if itemID == tonumber(vehicleUnlockInfo.ID) then
      return tostring(vehicleUnlockInfo.VehicleDescription)
    end
  end
  return nil
end

-- Original source @VehicleHelperTool.lua, lines 99-113.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleIdBySkinID]
VehicleHelperTool.GetVehicleIdBySkinID = function(skinID)
  skinID = tonumber(skinID)
  skinID = setdefault(skinID, 0)
  local vehicleSkinDataTable = GetVehicleSkinDataTable()
  local bIsValid = isvalid(vehicleSkinDataTable)
  if not bIsValid then
    return 0
  end
  for _, vehicleSkinInfo in pairs(vehicleSkinDataTable) do
    if skinID == tonumber(vehicleSkinInfo.SkinID) then
      return vehicleSkinInfo.VehicleID
    end
  end
  return 0
end

-- Original source @VehicleHelperTool.lua, lines 115-129.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetItemIdBySkinID]
VehicleHelperTool.GetItemIdBySkinID = function(skinID)
  skinID = tonumber(skinID)
  skinID = setdefault(skinID, 0)
  local vehicleSkinDataTable = GetVehicleSkinDataTable()
  local bIsValid = isvalid(vehicleSkinDataTable)
  if not bIsValid then
    return nil
  end
  for _, vehicleSkinInfo in pairs(vehicleSkinDataTable) do
    if skinID == tonumber(vehicleSkinInfo.SkinID) then
      return vehicleSkinInfo.VehicleItemID
    end
  end
  return nil
end

-- Original source @VehicleHelperTool.lua, lines 131-147.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleModificationRuleInfoByIDAndPartID]
VehicleHelperTool.GetVehicleModificationRuleInfoByIDAndPartID__L131_147 = function(vehicleItemID, vehiclePartItemID)
  vehicleItemID = setdefault(vehicleItemID, 0)
  vehiclePartItemID = setdefault(vehiclePartItemID, 0)
  local vehicleModificationRulesDataTable = GetVehicleModificationRulesDataTable()
  local bIsValid = isvalid(vehicleModificationRulesDataTable)
  if not bIsValid then
    return nil
  end
  for _, vehicleModificationRuleInfo in pairs(vehicleModificationRulesDataTable) do
    local bIsSameVehicleID = vehicleItemID == tonumber(vehicleModificationRuleInfo.VehicleItemID)
    local bIsSameVehiclePartID = vehiclePartItemID == tonumber(vehicleModificationRuleInfo.PartItemID)
    if bIsSameVehicleID and bIsSameVehiclePartID then
      return vehicleModificationRuleInfo
    end
  end
  return nil
end

-- Original source @VehicleHelperTool.lua, lines 149-155.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleSocketIDByIDAndPartID]
VehicleHelperTool.GetVehicleSocketIDByIDAndPartID = function(vehicleItemID, vehiclePartItemID)
  local vehicleModificationRuleInfo = VehicleHelperTool.GetVehicleModificationRuleInfoByIDAndPartID(vehicleItemID, vehiclePartItemID)
  if isvalid(vehicleModificationRuleInfo) then
    return tonumber(vehicleModificationRuleInfo.SocketNum)
  end
  return nil
end

-- Original source @VehicleHelperTool.lua, lines 157-163.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleSlotIDByIDAndPartID]
VehicleHelperTool.GetVehicleSlotIDByIDAndPartID = function(vehicleItemID, vehiclePartItemID)
  local vehicleModificationRuleInfo = VehicleHelperTool.GetVehicleModificationRuleInfoByIDAndPartID(vehicleItemID, vehiclePartItemID)
  if isvalid(vehicleModificationRuleInfo) then
    return tonumber(vehicleModificationRuleInfo.SlotID)
  end
  return nil
end

-- Original source @VehicleHelperTool.lua, lines 165-171.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleUnlockTaskIDByIDAndPartID]
VehicleHelperTool.GetVehicleUnlockTaskIDByIDAndPartID = function(vehicleItemID, vehiclePartItemID)
  local vehicleModificationRuleInfo = VehicleHelperTool.GetVehicleModificationRuleInfoByIDAndPartID(vehicleItemID, vehiclePartItemID)
  if isvalid(vehicleModificationRuleInfo) then
    return tonumber(vehicleModificationRuleInfo.UnlockTask)
  end
  return nil
end

-- Original source @VehicleHelperTool.lua, lines 174-190.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleSlotIDs]
VehicleHelperTool.GetVehicleSlotIDs = function(vehicleItemID)
  vehicleItemID = setdefault(vehicleItemID, 0)
  local vehicleSlotIDs = {}
  local vehicleModificationRulesDataTable = GetVehicleModificationRulesDataTable()
  local bIsValid = isvalid(vehicleModificationRulesDataTable)
  if not bIsValid then
    return vehicleSlotIDs
  end
  for _, vehicleModificationRuleInfo in pairs(vehicleModificationRulesDataTable) do
    local bIsSameVehicleID = vehicleItemID == tonumber(vehicleModificationRuleInfo.VehicleItemID)
    local slotID = tonumber(vehicleModificationRuleInfo.SlotID)
    if bIsSameVehicleID and slotID then
      vehicleSlotIDs[slotID] = true
    end
  end
  return vehicleSlotIDs
end

-- Original source @VehicleHelperTool.lua, lines 194-200.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:ClearTree]
VehicleHelperTool.ClearTree = function(vehicleFrontendContext)
  if not vehicleFrontendContext then
    return
  end
  vehicleFrontendContext:AddNode(VEHICLEFRONTEND_CONTEXT_NODE_CLEAR_ITEMID, 0, VEHICLEFRONTEND_CONTEXT_NODE_SOCKETGUID_ROOT)
end

-- Original source @VehicleHelperTool.lua, lines 204-246.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:Vehicle_To_Context]
VehicleHelperTool.Vehicle_To_Context = function(vehicleInfo, vehicleFrontendContext)
  if not vehicleInfo or not vehicleInfo.id then
    return nil
  end

  local function GetContext()
    return UVehicleFrontendContext()
  end

  vehicleFrontendContext = vehicleFrontendContext or GetContext()
  local vehicleItemID = vehicleInfo.id
  UVehicleFrontendContextHelper.ReadTemplate(vehicleFrontendContext, vehicleItemID)

  local function fAddPart(slots, context)
    local bIsValid = isvalid(slots)
    if not bIsValid then
      return
    end
    for _, slot in pairs(slots) do
      local vehiclePartItemID = slot.part_id
      local itemMainType = ItemHelperTool.GetMainTypeById(vehiclePartItemID)
      if itemMainType ~= EItemType.VehicleAdapter then
        logerror("VehicleHelperTool.Vehicle_To_Context error vehicleItemID: ", vehicleItemID, ", vehiclePartItemID: ", vehiclePartItemID, " itemMainType is not VehicleAdapter")
        return
      end
      local socketGUID = VehicleHelperTool.GetVehicleSocketIDByIDAndPartID(vehicleItemID, vehiclePartItemID)
      if socketGUID == nil or socketGUID == 0 then
        logerror("VehicleHelperTool.Vehicle_To_Context error vehicleItemID: ", vehicleItemID, ", vehiclePartItemID: ", vehiclePartItemID, " socketGUID: ", socketGUID, " Is not allowed!!!")
        return
      end
      context:AddNode(vehiclePartItemID, 0, socketGUID)
    end
  end

  fAddPart(vehicleInfo.slots, vehicleFrontendContext)
  vehicleFrontendContext:SetSkin(vehicleInfo.skin)
  return vehicleFrontendContext
end

-- Original source @VehicleHelperTool.lua, lines 249-282.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:Context_To_Vehicle]
VehicleHelperTool.Context_To_Vehicle = function(vehicleFrontendContext)
  if not vehicleFrontendContext then
    logerror("VehicleHelperTool.Context_To_Vehicle error vehicleFrontendContext is nil")
    return nil
  end
  local vehicleItemID = vehicleFrontendContext:GetRootItemID()
  local skinID = vehicleFrontendContext:GetSkinID()
  local pb_Vehicle = {}
  pb_Vehicle.id = vehicleItemID
  pb_Vehicle.skin = skinID
  pb_Vehicle.slots = {}

  local function AddPart(contextNodes, slots)
    local bIsValid = isvalid(contextNodes)
    if not bIsValid then
      return
    end
    for _, node in ipairs(contextNodes) do
      local itemID = node.ItemID
      local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
      if itemMainType == EItemType.VehicleAdapter then
        local slotID = VehicleHelperTool.GetVehicleSlotIDByIDAndPartID(vehicleItemID, itemID)
        local slot = {}
        slot.slot = slotID
        slot.part_id = itemID
        table.insert(slots, slot)
      end
    end
  end

  AddPart(context:GetNodes(), pb_Vehicle.slots)
  return pb_Vehicle
end

-- Original source @VehicleHelperTool.lua, lines 284-301.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetAllVehicleItemIDs]
VehicleHelperTool.GetAllVehicleItemIDs__L284_301 = function(vehicleItemIDs)
  vehicleItemIDs = setdefault(vehicleItemIDs, {})
  local vehicleUnlockDataTable = GetVehicleUnlockDataTable()
  local bIsValid = isvalid(vehicleUnlockDataTable)
  if not bIsValid then
    return vehicleItemIDs
  end
  for _, vehicleUnlockInfo in pairs(vehicleUnlockDataTable) do
    local itemID = tonumber(vehicleUnlockInfo.ID)
    local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
    local bIsVehicle = itemMainType == EItemType.Vehicle
    local bIsNotContain = not table.contains(vehicleItemIDs, itemID)
    if bIsVehicle and bIsNotContain then
      table.insert(vehicleItemIDs, itemID)
    end
  end
  return vehicleItemIDs
end

-- Original source @VehicleHelperTool.lua, lines 303-320.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetAllVehiclePartItemIDs]
VehicleHelperTool.GetAllVehiclePartItemIDs = function(vehiclePartItemIDs)
  vehiclePartItemIDs = setdefault(vehiclePartItemIDs, {})
  local vehicleModificationRulesDataTable = GetVehicleModificationRulesDataTable()
  local bIsValid = isvalid(vehicleModificationRulesDataTable)
  if not bIsValid then
    return vehiclePartItemIDs
  end
  for _, vehicleModificationRuleInfo in pairs(vehicleModificationRulesDataTable) do
    local itemID = tonumber(vehicleModificationRuleInfo.PartItemID)
    local itemMainType = ItemHelperTool.GetMainTypeById(itemID)
    local bIsVehicleAdapter = itemMainType == EItemType.VehicleAdapter
    local bIsNotContain = not table.contains(vehiclePartItemIDs, itemID)
    if bIsVehicleAdapter and bIsNotContain then
      table.insert(vehiclePartItemIDs, itemID)
    end
  end
  return vehiclePartItemIDs
end

-- Original source @VehicleHelperTool.lua, lines 322-327.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetAllVehicleItemIDsAndVehiclePartItemIDs]
VehicleHelperTool.GetAllVehicleItemIDsAndVehiclePartItemIDs = function(itemIDs)
  itemIDs = setdefault(itemIDs, {})
  itemIDs = VehicleHelperTool.GetAllVehicleItemIDs(itemIDs)
  itemIDs = VehicleHelperTool.GetAllVehiclePartItemIDs(itemIDs)
  return itemIDs
end

-- Original source @VehicleHelperTool.lua, lines 329-350.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:IsEquipSkin]
VehicleHelperTool.IsEquipSkin = function(skinID)
  skinID = tonumber(skinID)
  skinID = setdefault(skinID, 0)
  local vehicleSkinDataTable = GetVehicleSkinDataTable()
  local bIsValid = isvalid(vehicleSkinDataTable)
  if not bIsValid then
    return false
  end
  local vehicleItemID
  for _, vehicleSkinInfo in pairs(vehicleSkinDataTable) do
    if skinID == tonumber(vehicleSkinInfo.SkinID) then
      vehicleItemID = vehicleSkinInfo.VehicleItemID
    end
  end
  local equippedPartIDList = {}
  local vehicleInfo = Server.VehicleServer:GetMPVehicleUnLockedInfoByID(vehicleItemID)
  local bIsValid = isvalid(vehicleInfo)
  if not bIsValid then
    return false
  end
  return vehicleInfo.skin == skinID
end

-- Original source @VehicleHelperTool.lua, lines 352-365.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleIDByVehicleItemID]
VehicleHelperTool.GetVehicleIDByVehicleItemID = function(itemID)
  itemID = setdefault(itemID, 0)
  local vehicleUnlockDataTable = GetVehicleUnlockDataTable()
  local bIsValid = isvalid(vehicleUnlockDataTable)
  if not bIsValid then
    return 0
  end
  for _, vehicleUnlockInfo in pairs(vehicleUnlockDataTable) do
    if itemID == tonumber(vehicleUnlockInfo.ID) then
      return tonumber(vehicleUnlockInfo.VehicleID)
    end
  end
  return 0
end

-- Original source @VehicleHelperTool.lua, lines 367-389.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleModificationTabList]
VehicleHelperTool.GetVehicleModificationTabList = function()
  local tabIDs = {}
  local vehicleModificationTabDataTable = GetVehicleModificationTabDataTable()
  local bIsValid = isvalid(vehicleModificationTabDataTable)
  if not bIsValid then
    return tabIDs
  end
  local tabSortList = {}
  for _, vehicleModificationTabInfo in pairs(vehicleModificationTabDataTable) do
    if vehicleModificationTabInfo.bHide == false then
      local tabID = tonumber(vehicleModificationTabInfo.TabID)
      local slotID = tonumber(vehicleModificationTabInfo.SlotID) or 0
      if tabID and slotID == 0 then
        table.insert(tabIDs, tabID)
        tabSortList[tabID] = tonumber(vehicleModificationTabInfo.SortID)
      end
    end
  end
  table.sort(tabIDs, function(tabIDa, tabIDb)
    return tabSortList[tabIDa] < tabSortList[tabIDb]
  end)
  return tabIDs
end

-- Original source @VehicleHelperTool.lua, lines 391-405.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleModificationTabIDBySlotID]
VehicleHelperTool.GetVehicleModificationTabIDBySlotID = function(inSlotID)
  local vehicleModificationTabDataTable = GetVehicleModificationTabDataTable()
  local bIsValid = isvalid(vehicleModificationTabDataTable)
  if not bIsValid then
    return nil
  end
  local tabSortList = {}
  for _, vehicleModificationTabInfo in pairs(vehicleModificationTabDataTable) do
    local slotID = tonumber(vehicleModificationTabInfo.SlotID) or 0
    if slotID == inSlotID then
      return tonumber(vehicleModificationTabInfo.TabID)
    end
  end
  return nil
end

-- Original source @VehicleHelperTool.lua, lines 407-425.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetTabIDListBySlotIDList]
VehicleHelperTool.GetTabIDListBySlotIDList = function(vehicleSlotIDs)
  local tabIDs = {}
  if table.isempty(vehicleSlotIDs) then
    return tabIDs
  end
  local vehicleModificationTabDataTable = GetVehicleModificationTabDataTable()
  local bIsValid = isvalid(vehicleModificationTabDataTable)
  if not bIsValid then
    return tabIDs
  end
  for _, vehicleModificationTabInfo in pairs(vehicleModificationTabDataTable) do
    local slotID = tonumber(vehicleModificationTabInfo.SlotID) or 0
    if vehicleSlotIDs[slotID] then
      local tabID = tonumber(vehicleModificationTabInfo.TabID)
      tabIDs[tabID] = true
    end
  end
  return tabIDs
end

-- Original source @VehicleHelperTool.lua, lines 427-440.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleSlotNameBySlotID]
VehicleHelperTool.GetVehicleSlotNameBySlotID = function(inSlotID)
  local vehicleModificationTabDataTable = GetVehicleModificationTabDataTable()
  local bIsValid = isvalid(vehicleModificationTabDataTable)
  if not bIsValid then
    return nil
  end
  for _, vehicleModificationTabInfo in pairs(vehicleModificationTabDataTable) do
    local slotID = tonumber(vehicleModificationTabInfo.SlotID) or 0
    if slotID == inSlotID then
      return vehicleModificationTabInfo.Name
    end
  end
  return nil
end

-- Original source @VehicleHelperTool.lua, lines 442-464.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleSlotIDsByTabID]
VehicleHelperTool.GetVehicleSlotIDsByTabID = function(inTabID)
  local vehicleSlotIDs = {}
  local vehicleModificationTabDataTable = GetVehicleModificationTabDataTable()
  local bIsValid = isvalid(vehicleModificationTabDataTable)
  if not bIsValid then
    return vehicleSlotIDs
  end
  local slotIDSortList = {}
  for _, vehicleModificationTabInfo in pairs(vehicleModificationTabDataTable) do
    if vehicleModificationTabInfo.bHide == false then
      local tabID = tonumber(vehicleModificationTabInfo.TabID)
      local slotID = tonumber(vehicleModificationTabInfo.SlotID) or 0
      if tabID == inTabID and slotID ~= 0 then
        table.insert(vehicleSlotIDs, slotID)
        slotIDSortList[slotID] = tonumber(vehicleModificationTabInfo.SortID)
      end
    end
  end
  table.sort(vehicleSlotIDs, function(slotIDa, slotIDb)
    return slotIDSortList[slotIDa] < slotIDSortList[slotIDb]
  end)
  return vehicleSlotIDs
end

-- Original source @VehicleHelperTool.lua, lines 466-480.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleModificationTabNameByTabID]
VehicleHelperTool.GetVehicleModificationTabNameByTabID = function(inTabID)
  local vehicleModificationTabDataTable = GetVehicleModificationTabDataTable()
  local bIsValid = isvalid(vehicleModificationTabDataTable)
  if not bIsValid then
    return nil
  end
  for _, vehicleModificationTabInfo in pairs(vehicleModificationTabDataTable) do
    local tabID = tonumber(vehicleModificationTabInfo.TabID)
    local slotID = tonumber(vehicleModificationTabInfo.SlotID) or 0
    if tabID == inTabID and slotID == 0 then
      return vehicleModificationTabInfo.Name
    end
  end
  return nil
end

-- Original source @VehicleHelperTool.lua, lines 482-496.
-- First live path: PRIMARY.package.loaded[string:DFM.StandaloneLua.BusinessTool.VehicleHelperTool][string:GetVehicleModificationTabImgPathByTabID]
VehicleHelperTool.GetVehicleModificationTabImgPathByTabID__L482_496 = function(inTabID)
  local vehicleModificationTabDataTable = GetVehicleModificationTabDataTable()
  local bIsValid = isvalid(vehicleModificationTabDataTable)
  if not bIsValid then
    return nil
  end
  for _, vehicleModificationTabInfo in pairs(vehicleModificationTabDataTable) do
    local tabID = tonumber(vehicleModificationTabInfo.TabID)
    local slotID = tonumber(vehicleModificationTabInfo.SlotID) or 0
    if tabID == inTabID and slotID == 0 then
      return vehicleModificationTabInfo.ImgPath
    end
  end
  return nil
end

return VehicleHelperTool
