-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.WeaponAssemblyModule.Data.DisplayBoardData
-- Debug sources: @DisplayBoardData.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local DisplayBoardData = {}

-- Original source @DisplayBoardData.lua, lines 12-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.DisplayBoardData][string:Ctor]
DisplayBoardData.Ctor = function(self)
  self._allTargetRecs = {}
  self._displayList = {}
  self._displayPageList = {}
  self.curFilterRecId = 0
end

-- Original source @DisplayBoardData.lua, lines 20-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.DisplayBoardData][string:UpdateRecList]
DisplayBoardData.UpdateRecList = function(self, filterType)
  self._allTargetRecs = nil
  for index, value in ipairs(Module.WeaponAssembly:GetSceneViewData():GetSortInventoryRecList()) do
    local gun = {}
    local type = {}
    gun = Module.WeaponAssembly:GetSceneViewData():GetInventoryGunList()[value.Gid]
    type = ItemHelperTool.GetSubTypeById(gun.Rec)
    if filterType == 0 or type == filterType then
      if not self._allTargetRecs then
        self._allTargetRecs = {}
      end
      if not self._allTargetRecs[gun.Rec] then
        self._allTargetRecs[gun.Rec] = {}
        self._allTargetRecs[gun.Rec].gunList = {}
        self._allTargetRecs[gun.Rec].name = gun:GetGunName()
      end
      table.insert(self._allTargetRecs[gun.Rec].gunList, gun)
    end
  end
end

-- Original source @DisplayBoardData.lua, lines 42-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.DisplayBoardData][string:GetWeaponNum]
DisplayBoardData.GetWeaponNum = function(self, filterType)
  local num = 0
  for index, value in ipairs(Module.WeaponAssembly:GetSceneViewData():GetSortInventoryRecList()) do
    local gun = {}
    local type = {}
    gun = Module.WeaponAssembly:GetSceneViewData():GetInventoryGunList()[value.Gid]
    type = ItemHelperTool.GetSubTypeById(gun.Rec)
    if filterType == 0 or type == filterType then
      num = num + 1
    end
  end
  return num
end

-- Original source @DisplayBoardData.lua, lines 59-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.DisplayBoardData][string:UpdateDisplayList]
DisplayBoardData.UpdateDisplayList = function(self, filterRecId)
  if not self._allTargetRecs then
    self._displayList = nil
    return
  end
  self.curFilterRecId = filterRecId
  local recs = self._allTargetRecs[self.curFilterRecId]
  if not recs or not recs.gunList then
    self.curFilterRecId = 0
  end
  self._displayList = {}
  self._displayPageList = {}
  if self.curFilterRecId > 0 then
    recs = self._allTargetRecs[self.curFilterRecId]
    if recs then
      self._displayList = recs.gunList
      for key, Gun in pairs(self._displayList) do
        self:_UpdateDisplayPageList(Gun)
      end
    end
  else
    local pageIndex = 1
    for key, value in pairs(self._allTargetRecs) do
      for index, gun in ipairs(value.gunList) do
        table.insert(self._displayList, gun)
        self:_UpdateDisplayPageList(gun)
      end
    end
  end
end

-- Original source @DisplayBoardData.lua, lines 92-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.DisplayBoardData][string:_UpdateDisplayPageList]
DisplayBoardData.UpdateDisplayPageList = function(self, gun)
  local type = ItemHelperTool.GetSubTypeById(gun.Rec)
  local size = 1
  local pageSize = 4
  if type == ItemConfig.EWeaponItemType.Sniper then
    size = 2
  end
  local pageIndex = #self._displayPageList
  local pageData

  local function faddPageData()
    local pageData = {}
    pageData.gunList = {}
    pageData.Size = 0
    table.insert(self._displayPageList, pageData)
    return pageData
  end

  if pageIndex == 0 then
    pageData = faddPageData()
  else
    pageData = self._displayPageList[pageIndex]
    if pageSize < pageData.Size + size then
      pageData = faddPageData()
    end
  end
  table.insert(pageData.gunList, gun)
  pageData.Size = pageData.Size + size
end

-- Original source @DisplayBoardData.lua, lines 123-125.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.DisplayBoardData][string:GetAllTargetRecs]
DisplayBoardData.GetAllTargetRecs = function(self)
  return self._allTargetRecs
end

-- Original source @DisplayBoardData.lua, lines 127-129.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.DisplayBoardData][string:GetDisplayList]
DisplayBoardData.GetDisplayList = function(self)
  return self._displayList
end

-- Original source @DisplayBoardData.lua, lines 131-133.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.DisplayBoardData][string:GetDisplayPageList]
DisplayBoardData.GetDisplayPageList = function(self)
  return self._displayPageList
end

-- Original source @DisplayBoardData.lua, lines 135-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.WeaponAssemblyModule.Data.DisplayBoardData][string:GetCurFilterRecId]
DisplayBoardData.GetCurFilterRecId = function(self)
  return self.curFilterRecId
end

return DisplayBoardData
