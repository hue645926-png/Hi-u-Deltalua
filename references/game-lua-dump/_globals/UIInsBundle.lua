-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIInsBundle.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIInsBundle = {}

-- Original source @UIInsBundle.lua, lines 12-17.
-- First live path: PRIMARY._G[string:UIInsBundle][string:Ctor]
UIInsBundle.UIInsBundle_Ctor = function(self, UINavID, maxPoolLength)
  self._initUINavID = UINavID
  self._maxPoolLength = maxPoolLength
  self._deactiveUIList = {}
  self.updateTimeStamp = os.time()
end

-- Original source @UIInsBundle.lua, lines 19-21.
-- First live path: PRIMARY._G[string:UIInsBundle][string:GetUINavID]
UIInsBundle.UIInsBundle_GetUINavID = function(self)
  return self._initUINavID
end

-- Original source @UIInsBundle.lua, lines 23-25.
-- First live path: PRIMARY._G[string:UIInsBundle][string:GetUIList]
UIInsBundle.UIInsBundle_GetUIList = function(self)
  return self._deactiveUIList
end

-- Original source @UIInsBundle.lua, lines 27-29.
-- First live path: PRIMARY._G[string:UIInsBundle][string:GetUIListLength]
UIInsBundle.UIInsBundle_GetUIListLength = function(self)
  return #self._deactiveUIList
end

-- Original source @UIInsBundle.lua, lines 31-42.
-- First live path: PRIMARY._G[string:UIInsBundle][string:Reset]
UIInsBundle.UIInsBundle_Reset = function(self)
  if self._deactiveUIList and next(self._deactiveUIList) then
    if self._initUINavID == nil then
      return
    end
    loginfo("[Low Memory Log - GameFlow Debug ] ******* deUIBundle:Reset() 清空这个UI对象池:", self._initUINavID, UIName2ID.GetBPPathByID(self._initUINavID), " 对象池清空个数:", #self._deactiveUIList)
    for idx, uiIns in ipairs(self._deactiveUIList) do
      Facade.UIManager:FinalCloseUI(uiIns, true)
    end
  end
  self._deactiveUIList = {}
  self.updateTimeStamp = os.time()
end

-- Original source @UIInsBundle.lua, lines 44-46.
-- First live path: PRIMARY._G[string:UIInsBundle][string:Destroy]
UIInsBundle.UIInsBundle_Destroy = function(self)
  self:Reset()
end

return UIInsBundle
