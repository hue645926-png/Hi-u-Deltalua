-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RankingListModule.RankingListField
-- Debug sources: @RankingListField.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local RankingListField = {}

-- Original source @RankingListField.lua, lines 11-18.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListField][string:Ctor]
RankingListField.Ctor = function(self)
  self._areaIndex = 1
  self._selectIndex = 1
  self._index = 1
  self._lastSelectIndex = 1
  self._lastViewIsRoleMain = false
  self._OffsetOfEnd = 0
end

-- Original source @RankingListField.lua, lines 20-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListField][string:SetData]
RankingListField.SetData = function(self, areaIndex, index, selctIndex, OffsetOfEnd)
  self._areaIndex = areaIndex
  self._index = index
  self._lastSelectIndex = selctIndex
  self._OffsetOfEnd = OffsetOfEnd
end

-- Original source @RankingListField.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListField][string:SetLastViewIsRoleMain]
RankingListField.SetLastViewIsRoleMain = function(self, bIsRoleMain)
  self._lastViewIsRoleMain = bIsRoleMain
end

-- Original source @RankingListField.lua, lines 31-33.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListField][string:GetLastViewIsRoleMain]
RankingListField.GetLastViewIsRoleMain = function(self)
  return self._lastViewIsRoleMain
end

-- Original source @RankingListField.lua, lines 35-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListField][string:SetSelectIndex]
RankingListField.SetSelectIndex = function(self, selctIndex)
  self._selectIndex = selctIndex
end

-- Original source @RankingListField.lua, lines 39-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListField][string:GetLastSelectIndex]
RankingListField.GetLastSelectIndex = function(self)
  return self._lastSelectIndex
end

-- Original source @RankingListField.lua, lines 43-45.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListField][string:GetLastOffsetOfEnd]
RankingListField.GetLastOffsetOfEnd = function(self)
  return self._OffsetOfEnd
end

-- Original source @RankingListField.lua, lines 47-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListField][string:GetAreaIndex]
RankingListField.GetAreaIndex = function(self)
  return self._areaIndex
end

-- Original source @RankingListField.lua, lines 51-53.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListField][string:GetSelectIndex]
RankingListField.GetSelectIndex = function(self)
  return self._selectIndex
end

-- Original source @RankingListField.lua, lines 55-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RankingListModule.RankingListField][string:GetIndex]
RankingListField.GetIndex = function(self)
  return self._index
end

return RankingListField
