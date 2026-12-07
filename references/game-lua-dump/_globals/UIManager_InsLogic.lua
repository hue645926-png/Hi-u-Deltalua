-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIManager_InsLogic.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIManager_InsLogic = {}

-- Original source @UIManager_InsLogic.lua, lines 30-32.
-- First live path: PRIMARY.debug.registry[number:140].<upvalue:logw>
UIManager_InsLogic.logw = function(...)
  logwarning("[ UIManager ui复用打点 ] ", ...)
end

-- Original source @UIManager_InsLogic.lua, lines 125-147.
-- First live path: PRIMARY.debug.registry[number:140]
UIManager_InsLogic.UIManager_InsLogic = function(self)
  local curGameFlowType = Facade.GameFlowManager:GetCurrentGameFlow()
  if curGameFlowType ~= EGameFlowStageType.Game then
    local curByteSize = self.stubRuntimeUIRes:GetAllResSize()
    local mbSize = ResScalingUtil.ConvertMbFromByte(curByteSize)
    if mbSize >= self._stubSizeRuntimeMb then
      logw("[ SHE1 StubResChecker - RuntimeStub 资源已达上限，开始清理]-- ", mbSize, "/", self._stubSizeRuntimeMb)
      self.stubRuntimeUIRes:ClearAllResRefs()
    else
      logw("[ SHE1 StubResChecker - RuntimeStub 资源未达上限，继续关注]-- ", mbSize, "/", self._stubSizeRuntimeMb)
    end
    local curImageByteSize = self.stubUIImageRes:GetAllResSize()
    local mbSize = ResScalingUtil.ConvertMbFromByte(curImageByteSize)
    if mbSize >= self._stubSizeImageMb then
      logw("[ SHE1 StubResChecker - UIImageStub 资源已达上限，开始清理]-- ", mbSize, "/", self._stubSizeImageMb)
      self.stubUIImageRes:ClearAllResRefs()
    else
      logw("[ SHE1 StubResChecker - UIImageStub 资源未达上限，继续关注]-- ", mbSize, "/", self._stubSizeImageMb)
    end
  end
  self:InitStubCheckTimer()
end

return UIManager_InsLogic
