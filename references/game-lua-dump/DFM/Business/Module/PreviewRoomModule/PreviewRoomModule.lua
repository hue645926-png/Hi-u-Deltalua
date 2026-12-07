-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.PreviewRoomModule.PreviewRoomModule
-- Debug sources: @PreviewRoomModule.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local PreviewRoomModule = {}

-- Original source @PreviewRoomModule.lua, lines 20-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.PreviewRoomModule][string:OnInitModule]
PreviewRoomModule.OnInitModule = function(self)
end

-- Original source @PreviewRoomModule.lua, lines 37-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.PreviewRoomModule][string:OnDestroyModule]
PreviewRoomModule.OnDestroyModule = function(self)
  self:CloseMainPanel()
  self:RemoveAllLuaEvent()
end

-- Original source @PreviewRoomModule.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.PreviewRoomModule][string:OnGameFlowChangeLeave]
PreviewRoomModule.OnGameFlowChangeLeave = function(self, gameFlowType)
  PreviewRoomLogic.OnGameFlowChangeLeave(gameFlowType)
end

-- Original source @PreviewRoomModule.lua, lines 48-50.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.PreviewRoomModule][string:OnGameFlowChangeEnter]
PreviewRoomModule.OnGameFlowChangeEnter = function(self, gameFlowType)
  PreviewRoomLogic.OnGameFlowChangeEnter(gameFlowType)
end

-- Original source @PreviewRoomModule.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.PreviewRoomModule][string:OnSubStageChangeEnter]
PreviewRoomModule.OnSubStageChangeEnter = function(self, curSubStageType)
  PreviewRoomLogic.OnSubStageChangeEnter(curSubStageType)
end

-- Original source @PreviewRoomModule.lua, lines 56-58.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.PreviewRoomModule][string:OnSubStageChangeLeave]
PreviewRoomModule.OnSubStageChangeLeave = function(self, preSubStageType)
  PreviewRoomLogic.OnSubStageChangeLeave(preSubStageType)
end

-- Original source @PreviewRoomModule.lua, lines 66-67.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.PreviewRoomModule][string:OnLoadingLogin2Frontend]
PreviewRoomModule.OnLoadingLogin2Frontend = function(self, gameFlowType)
end

-- Original source @PreviewRoomModule.lua, lines 80-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.PreviewRoomModule][string:ShowMainPanel]
PreviewRoomModule.ShowMainPanel = function(self, ...)
  return PreviewRoomLogic.ShowMainPanelProcess(...)
end

-- Original source @PreviewRoomModule.lua, lines 84-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.PreviewRoomModule][string:CloseMainPanel]
PreviewRoomModule.CloseMainPanel = function(self)
  return PreviewRoomLogic.CloseMainPanelProcess()
end

-- Original source @PreviewRoomModule.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.PreviewRoomModule][string:DoSomeThing]
PreviewRoomModule.DoSomeThing = function(self, ...)
  return PreviewRoomLogic.DoSomeThingProcess(...)
end

-- Original source @PreviewRoomModule.lua, lines 92-94.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.PreviewRoomModule][string:EnterPreviewRoomBySkinProp]
PreviewRoomModule.EnterPreviewRoomBySkinProp = function(self, skinProp, selectHeroId)
  return PreviewRoomLogic.EnterPreviewRoomBySkinProp(skinProp, selectHeroId)
end

-- Original source @PreviewRoomModule.lua, lines 96-98.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.PreviewRoomModule][string:GetWeaponItemBySkinProp]
PreviewRoomModule.GetWeaponItemBySkinProp = function(self, skinProp)
  return PreviewRoomLogic.GetWeaponItemBySkinProp(skinProp)
end

-- Original source @PreviewRoomModule.lua, lines 100-102.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.PreviewRoomModule][string:EnterPreviewRoom]
PreviewRoomModule.EnterPreviewRoom = function(self, weaponProp, selectHeroId)
  return PreviewRoomLogic.EnterPreviewRoom(weaponProp, selectHeroId)
end

-- Original source @PreviewRoomModule.lua, lines 108-111.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.PreviewRoomModule][string:EnterPreviewRoomByGid]
PreviewRoomModule.EnterPreviewRoomByGid = function(self, weaponGUID, groupID, selectHeroId)
  local weaponProp = self:GetWeaponPropByGid(weaponGUID, groupID)
  return PreviewRoomLogic.EnterPreviewRoom(weaponProp, selectHeroId)
end

-- Original source @PreviewRoomModule.lua, lines 117-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.PreviewRoomModule][string:GetWeaponPropByGid]
PreviewRoomModule.GetWeaponPropByGid = function(self, weaponGUID, groupID)
  if not weaponGUID or weaponGUID == 0 then
    return nil
  end
  groupID = groupID or ESlotGroup.Player
  local weaponItem = Server.InventoryServer:GetItemByGid(weaponGUID, groupID)
  if not isvalid(weaponItem) then
    return nil
  end
  return weaponItem:GetRawPropInfo()
end

-- Original source @PreviewRoomModule.lua, lines 131-134.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.PreviewRoomModule.PreviewRoomModule][string:LeavePreviewRoom]
PreviewRoomModule.LeavePreviewRoom = function(self)
  return PreviewRoomLogic.LeavePreviewRoom()
end

return PreviewRoomModule
