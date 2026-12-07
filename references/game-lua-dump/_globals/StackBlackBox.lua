-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @StackBlackBox.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local StackBlackBox = {}

-- Original source @StackBlackBox.lua, lines 13-16.
-- First live path: PRIMARY._G[string:GenStackBlackBoxId]
StackBlackBox.GenStackBlackBoxId = function()
  StackBlackBoxIdSeed = StackBlackBoxIdSeed + 1
  return StackBlackBoxIdSeed
end

-- Original source @StackBlackBox.lua, lines 19-23.
-- First live path: PRIMARY._G[string:StackBlackBox][string:Ctor]
StackBlackBox.StackBlackBox_Ctor = function(self, plane)
  self.plane = plane
  self.blackBoxId = GenStackBlackBoxId()
  self._stackUIInfoCacheList = {}
end

-- Original source @StackBlackBox.lua, lines 25-28.
-- First live path: PRIMARY._G[string:StackBlackBox][string:AddUIToCacheByParams]
StackBlackBox.StackBlackBox_AddUIToCacheByParams = function(self, uiNavId, ...)
  local cacheInfo = UIUtil.CreateCacheInfo(uiNavId, ...)
  table.insert(self._stackUIInfoCacheList, cacheInfo)
end

-- Original source @StackBlackBox.lua, lines 30-33.
-- First live path: PRIMARY._G[string:StackBlackBox][string:AddUIToCacheByUICacheInfo]
StackBlackBox.StackBlackBox_AddUIToCacheByUICacheInfo = function(self, cacheInfo)
  assertlog(cacheInfo.UINavID)
  table.insert(self._stackUIInfoCacheList, cacheInfo)
end

-- Original source @StackBlackBox.lua, lines 35-37.
-- First live path: PRIMARY._G[string:StackBlackBox][string:GetStackUIInfoList]
StackBlackBox.StackBlackBox_GetStackUIInfoList = function(self)
  return self._stackUIInfoCacheList
end

-- Original source @StackBlackBox.lua, lines 39-41.
-- First live path: PRIMARY._G[string:StackBlackBox][string:GetPlane]
StackBlackBox.StackBlackBox_GetPlane = function(self)
  return self.plane
end

-- Original source @StackBlackBox.lua, lines 43-45.
-- First live path: PRIMARY._G[string:StackBlackBox][string:Destroy]
StackBlackBox.StackBlackBox_Destroy = function(self)
  self._stackUIInfoCacheList = {}
end

return StackBlackBox
