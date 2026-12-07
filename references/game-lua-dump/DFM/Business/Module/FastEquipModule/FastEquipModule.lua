-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.FastEquipModule.FastEquipModule
-- Debug sources: @FastEquipModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local FastEquipModule = {}

-- Original source @FastEquipModule.lua, lines 11-13.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipModule][string:Ctor]
FastEquipModule.Ctor = function(self)
end

-- Original source @FastEquipModule.lua, lines 21-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipModule][string:OpenFastEquipView]
FastEquipModule.OpenFastEquipView = function(self, itemStruct, targetPos, btnParent, alignment, bCanFastEquip, showCallback, layerLevel)
  local handle = Facade.UIManager:AsyncShowUI(UIName2ID.WeaponAttriDetailPanel, function(uiIns)
    uiIns:InitData(itemStruct, targetPos, alignment)
    uiIns:SetParentWidget(btnParent)
    safecall(showCallback, uiIns)
    uiIns:SetTipsLayerLevel(layerLevel)
  end)
  self.Field.weaponDetailViewHandle = handle
  local logParam = {}
  logParam.weaponId = itemStruct.id
  FastEquipLogic.SendAnalysisDataClickBtnOpenAttrPage(logParam)
  return handle
end

-- Original source @FastEquipModule.lua, lines 56-65.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipModule][string:OpenFastEquipViewForQuest]
FastEquipModule.OpenFastEquipViewForQuest = function(self, submitItem, needComponents, targetPos, alignment)
  if self.Field.fastEquipViewHandle and self.Field.fastEquipViewHandle.uiIns then
    Facade.UIManager:CloseUI(self.Field.fastEquipViewHandle.uiIns)
    self.Field.fastEquipViewHandle = nil
  end
  self.Field.fastEquipViewHandle = Facade.UIManager:AsyncShowUI(UIName2ID.FastEquipView, function(uiIns)
    uiIns:InitDataForQuest(submitItem, needComponents, targetPos, alignment)
  end)
end

-- Original source @FastEquipModule.lua, lines 67-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipModule][string:CloseFastEquipView]
FastEquipModule.CloseFastEquipView = function(self)
  if self.Field.fastEquipViewHandle and self.Field.fastEquipViewHandle.uiIns then
    Facade.UIManager:CloseUI(self.Field.fastEquipViewHandle.uiIns)
    self.Field.fastEquipViewHandle = nil
  end
end

-- Original source @FastEquipModule.lua, lines 76-85.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipModule][string:FastEquip]
FastEquipModule.FastEquip = function(self, item, gunItem, socketInfo, bShowTips)
  loginfo("FastEquipModule:FastEquip")
  if Server.CollectionRoomServer:IsItemOnCabinet(gunItem and gunItem.gid) then
    self:PrepareFastEquipCmd(item, gunItem, socketInfo)
  elseif Facade.GameFlowManager:CheckIsInFrontEnd() or Module.Settlement:GetInSettlementing() then
    return self:FastEquipInLoby(item, gunItem, socketInfo, bShowTips)
  else
    self:PrepareFastEquipCmd(item, gunItem, socketInfo)
  end
end

-- Original source @FastEquipModule.lua, lines 90-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipModule][string:FastUnEquip]
FastEquipModule.FastUnEquip = function(self, gunItem, itemSlot, item, socketInfo, x, y, index, bRotator, bShowTips)
  local raw_propInfo = gunItem:GetRawPropInfo()
  if not Module.Inventory:CheckRunWarehouseLogic() then
    return self:PrepareFastUnEquipCmd(item, gunItem, itemSlot, x, y, index, bRotator)
  else
    return self:FastUnEquipInLoby(item, gunItem, itemSlot, x, y, index, bRotator, bShowTips)
  end
end

-- Original source @FastEquipModule.lua, lines 104-106.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipModule][string:PrepareFastEquipCmd]
FastEquipModule.PrepareFastEquipCmd = function(self, item, gunItem, socketInfo)
  FastEquipLogic.PrepareFastEquipCmd(item, gunItem, socketInfo)
end

-- Original source @FastEquipModule.lua, lines 108-110.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipModule][string:PrepareFastUnEquipCmd]
FastEquipModule.PrepareFastUnEquipCmd = function(self, item, gunItem, targetSlot, x, y, index, bRotatar)
  FastEquipLogic.PrepareFastUnEquipCmd(item, gunItem, targetSlot, x, y, index, bRotatar)
end

-- Original source @FastEquipModule.lua, lines 115-117.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipModule][string:FastEquipInLoby]
FastEquipModule.FastEquipInLoby = function(self, item, gunItem, socketInfo, bShowTips)
  FastEquipLogic.FastEquipInLoby(item, gunItem, socketInfo, bShowTips)
end

-- Original source @FastEquipModule.lua, lines 119-126.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipModule][string:FastSwapPart]
FastEquipModule.FastSwapPart = function(self, item, gunItem, socketInfo, bShowTips)
  loginfo("FastEquipModule:FastSwapPart")
  if Facade.GameFlowManager:CheckIsInFrontEnd() or Module.Settlement:GetInSettlementing() then
    return self:FastSwapPartInLoby(item, gunItem, socketInfo, bShowTips)
  else
  end
end

-- Original source @FastEquipModule.lua, lines 130-132.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipModule][string:FastSwapPartInLoby]
FastEquipModule.FastSwapPartInLoby = function(self, item, gunItem, socketInfo, bShowTips)
  FastEquipLogic.FastSwapPartInLoby(item, gunItem, socketInfo, bShowTips)
end

-- Original source @FastEquipModule.lua, lines 134-136.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipModule][string:IsFastEquipItem]
FastEquipModule.IsFastEquipItem = function(self, operation)
  return FastEquipLogic.IsFastEquipItem(operation)
end

-- Original source @FastEquipModule.lua, lines 138-140.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipModule][string:HasFastEquipFlag]
FastEquipModule.HasFastEquipFlag = function(self, itemId)
  return FastEquipLogic.HasFastEquipFlag(itemId)
end

-- Original source @FastEquipModule.lua, lines 145-147.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipModule][string:CheckFastEquip]
FastEquipModule.CheckFastEquip = function(self, item, gunItem, bShowTips)
  return FastEquipLogic.CheckFastEquip(item, gunItem, bShowTips)
end

-- Original source @FastEquipModule.lua, lines 153-155.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipModule][string:CheckFastUnEquip]
FastEquipModule.CheckFastUnEquip = function(self, item, gunItem, bShowTips)
  return FastEquipLogic.CheckFastUnEquip(item, gunItem, bShowTips)
end

-- Original source @FastEquipModule.lua, lines 159-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipModule][string:CheckFastSwapPart]
FastEquipModule.CheckFastSwapPart = function(self, item, gunItem, socketInfo, bShowTips)
  return FastEquipLogic.CheckFastSwapPart(item, gunItem, socketInfo, bShowTips)
end

-- Original source @FastEquipModule.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipModule][string:FastUnEquipInLoby]
FastEquipModule.FastUnEquipInLoby = function(self, item, gunItem, targetSlot, x, y, index, bRotatar, bShowTips)
  FastEquipLogic.FastUnEquipInLoby(item, gunItem, targetSlot, x, y, index, bRotatar, bShowTips)
end

-- Original source @FastEquipModule.lua, lines 172-176.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.FastEquipModule.FastEquipModule][string:OnGameFlowChangeLeave]
FastEquipModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  if Facade.GameFlowManager:CheckIsInFrontEnd(gameFlowType) then
    self.Field.CacheDesc = nil
  end
end

return FastEquipModule
