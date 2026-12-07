-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HeroModule.UI.HeroUnLock.AssemblyTips
-- Debug sources: @AssemblyTips.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local AssemblyTips = {}

-- Original source @AssemblyTips.lua, lines 9-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroUnLock.AssemblyTips][string:Ctor]
AssemblyTips.Ctor = function(self)
  self._wtTipsAnchor = UIUtil.WndTipsAnchor(self, "wtDFTipsAnchor", self._OnShowTips, self._OnHideTips)
  self._bIsTipsActive = false
  self._tipsText = {}
end

-- Original source @AssemblyTips.lua, lines 16-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroUnLock.AssemblyTips][string:OnOpen]
AssemblyTips.OnOpen = function(self)
end

-- Original source @AssemblyTips.lua, lines 19-22.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroUnLock.AssemblyTips][string:OnHide]
AssemblyTips.OnHide = function(self)
  self._bIsTipsActive = false
  self._tipsText = {}
end

-- Original source @AssemblyTips.lua, lines 24-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroUnLock.AssemblyTips][string:SetTipsActive]
AssemblyTips.SetTipsActive = function(self, bIsTipsActive, tipsText)
  self._bIsTipsActive = bIsTipsActive
  self._tipsText = tipsText
end

-- Original source @AssemblyTips.lua, lines 29-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroUnLock.AssemblyTips][string:_OnShowTips]
AssemblyTips.OnShowTips = function(self)
  if self._bIsTipsActive == false then
    return
  end
  self:_OnHideTips()
  self._tipsHandle = Module.CommonTips:ShowAssembledTips(self._tipsText, self._wtTipsAnchor)
end

-- Original source @AssemblyTips.lua, lines 37-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HeroModule.UI.HeroUnLock.AssemblyTips][string:_OnHideTips]
AssemblyTips.OnHideTips = function(self)
  if self._tipsHandle then
    Module.CommonTips:RemoveAssembledTips(self._tipsHandle, self._wtTipsAnchor)
    self._tipsHandle = nil
  end
end

return AssemblyTips
