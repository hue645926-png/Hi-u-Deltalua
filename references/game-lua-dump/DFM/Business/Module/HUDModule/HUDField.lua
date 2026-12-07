-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.HUDField
-- Debug sources: @HUDField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local HUDField = {}

-- Original source @HUDField.lua, lines 10-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:Ctor]
HUDField.Ctor = function(self)
  self._usingTipHandle = nil
  self.Breakthrough = {_HaveSelectOneRedeployPoint = nil}
end

-- Original source @HUDField.lua, lines 21-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:OnClearField]
HUDField.OnClearField = function(self)
  self._usingTipHandle = nil
  self._sbDetailsPanelHandle = nil
  self._sbDetailsPanelIns = nil
end

-- Original source @HUDField.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:GetUsingTipHandle]
HUDField.GetUsingTipHandle = function(self)
  return self._usingTipHandle
end

-- Original source @HUDField.lua, lines 32-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:SetUsingTipHandle]
HUDField.SetUsingTipHandle = function(self, usingTipHandle)
  self._usingTipHandle = usingTipHandle
end

-- Original source @HUDField.lua, lines 37-39.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:SetSbDetailsPanelHandle]
HUDField.SetSbDetailsPanelHandle = function(self, sbDetailsPanelHandle)
  self._sbDetailsPanelHandle = sbDetailsPanelHandle
end

-- Original source @HUDField.lua, lines 42-44.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:GetSbDetailsPanelHandle]
HUDField.GetSbDetailsPanelHandle = function(self)
  return self._sbDetailsPanelHandle
end

-- Original source @HUDField.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:SetSbDetailsPanelIns]
HUDField.SetSbDetailsPanelIns = function(self, sbDetailsPanelIns)
  self._sbDetailsPanelIns = sbDetailsPanelIns
end

-- Original source @HUDField.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:GetSbDetailsPanelIns]
HUDField.GetSbDetailsPanelIns = function(self)
  return self._sbDetailsPanelIns
end

-- Original source @HUDField.lua, lines 57-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:RecordSelectArmHero]
HUDField.RecordSelectArmHero = function(self, armId, heroId)
  if self.SelectArmHeroAndBag == nil then
    self.SelectArmHeroAndBag = {}
  end
  if self.SelectArmHeroAndBag[armId] == nil then
    self.SelectArmHeroAndBag[armId] = {}
  end
  self.SelectArmHeroAndBag[armId].heroId = heroId
end

-- Original source @HUDField.lua, lines 70-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:RecordSelectArmBag]
HUDField.RecordSelectArmBag = function(self, armId, bagId)
  if self.SelectArmHeroAndBag == nil then
    self.SelectArmHeroAndBag = {}
  end
  if self.SelectArmHeroAndBag[armId] == nil then
    self.SelectArmHeroAndBag[armId] = {}
  end
  self.SelectArmHeroAndBag[armId].bagId = bagId
end

-- Original source @HUDField.lua, lines 83-97.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:GetSelectArmHeroId]
HUDField.GetSelectArmHeroId = function(self, armId)
  if self.SelectArmHeroAndBag == nil then
    return 0
  end
  if self.SelectArmHeroAndBag[armId] == nil then
    return 0
  end
  if self.SelectArmHeroAndBag[armId].heroId == nil then
    return 0
  end
  return self.SelectArmHeroAndBag[armId].heroId
end

-- Original source @HUDField.lua, lines 100-114.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:GetSelectArmBagId]
HUDField.GetSelectArmBagId = function(self, armId)
  if self.SelectArmHeroAndBag == nil then
    return 0
  end
  if self.SelectArmHeroAndBag[armId] == nil then
    return 0
  end
  if self.SelectArmHeroAndBag[armId].bagId == nil then
    return 0
  end
  return self.SelectArmHeroAndBag[armId].bagId
end

-- Original source @HUDField.lua, lines 117-124.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:InitRentalConfig]
HUDField.InitRentalConfig = function(self, rentalConfigList, rentalTabNum)
  self._rentalConfigList = rentalConfigList
  self._rentalTabNum = rentalTabNum
  self._curRentalTabIndex = 0
  self._bWaitDsRentalProcessing = false
  self._IsRentalEquipUIOpened = false
  self._ItemBasePool = {}
end

-- Original source @HUDField.lua, lines 126-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:ClearRentalConfig]
HUDField.ClearRentalConfig = function(self)
  self._rentalConfigList = {}
  self._rentalTabNum = 0
  self._curRentalTabIndex = 0
  self._EquipRentalPanel = nil
  self._EquipRentalPanelHandle = nil
  self._ItemBasePool = {}
end

-- Original source @HUDField.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:GetRentalConfigList]
HUDField.GetRentalConfigList = function(self)
  return self._rentalConfigList
end

-- Original source @HUDField.lua, lines 139-141.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:GetRentalTabNum]
HUDField.GetRentalTabNum = function(self)
  return self._rentalTabNum or 0
end

-- Original source @HUDField.lua, lines 143-145.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:GetCurRentalTabIndex]
HUDField.GetCurRentalTabIndex = function(self)
  return self._curRentalTabIndex or 0
end

-- Original source @HUDField.lua, lines 147-149.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:SetCurRentalTabIndex]
HUDField.SetCurRentalTabIndex = function(self, Index)
  self._curRentalTabIndex = Index
end

-- Original source @HUDField.lua, lines 151-153.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:SetWaitDsRentalProcessing]
HUDField.SetWaitDsRentalProcessing = function(self, bWaitDsRentalProcessing)
  self._bWaitDsRentalProcessing = bWaitDsRentalProcessing
end

-- Original source @HUDField.lua, lines 155-157.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:GetWaitDsRentalProcessing]
HUDField.GetWaitDsRentalProcessing = function(self)
  return self._bWaitDsRentalProcessing
end

-- Original source @HUDField.lua, lines 159-161.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:GetIsRentalEquipUIOpened]
HUDField.GetIsRentalEquipUIOpened = function(self)
  return self._IsRentalEquipUIOpened or false
end

-- Original source @HUDField.lua, lines 163-165.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:SetIsRentalEquipUIOpened]
HUDField.SetIsRentalEquipUIOpened = function(self, IsRentalEquipUIOpened)
  self._IsRentalEquipUIOpened = IsRentalEquipUIOpened
end

-- Original source @HUDField.lua, lines 167-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:GetEquipRentalPanel]
HUDField.GetEquipRentalPanel = function(self)
  return self._EquipRentalPanel
end

-- Original source @HUDField.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:SetEquipRentalPanel]
HUDField.SetEquipRentalPanel = function(self, EquipRentalPanel)
  self._EquipRentalPanel = EquipRentalPanel
end

-- Original source @HUDField.lua, lines 175-177.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:GetEquipRentalPanelHandle]
HUDField.GetEquipRentalPanelHandle = function(self)
  return self._EquipRentalPanelHandle
end

-- Original source @HUDField.lua, lines 179-181.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:SetEquipRentalPanelHandle]
HUDField.SetEquipRentalPanelHandle = function(self, EquipRentalPanelHandle)
  self._EquipRentalPanelHandle = EquipRentalPanelHandle
end

-- Original source @HUDField.lua, lines 183-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.HUDField][string:GetItemBasePool]
HUDField.GetItemBasePool = function(self)
  return self._ItemBasePool
end

return HUDField
