-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.MossModule.UI.MossAIHead
-- Debug sources: @MossAIHead.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local MossAIHead = {}

-- Original source @MossAIHead.lua, lines 10-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossAIHead][string:Ctor]
MossAIHead.Ctor = function(self)
  self._wtMossBtn = self:Wnd("DFButton_0", UIButton)
  self._wtMossBtn:Event("OnClicked", self.OnClockMossAI, self)
  self._wtMossImage = self:Wnd("DFImage_Icon", UIImage)
  self._wtMossName = self:Wnd("DFTextBlock_99", UITextBlock)
end

-- Original source @MossAIHead.lua, lines 17-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossAIHead][string:BindClick]
MossAIHead.BindClick = function(self, fCallback, caller)
  self._fClickCallback = fCallback
  self._caller = caller
end

-- Original source @MossAIHead.lua, lines 28-37.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.MossModule.UI.MossAIHead][string:SetData]
MossAIHead.SetData = function(self, mossAI)
  self._mossAI = mossAI
  self._wtMossName:SetText(Module.Moss.Config.MossAIName[mossAI])
  self._wtMossImage:AsyncSetImagePath(Module.Moss.Config.MossAIIcon[mossAI], false)
  if Module.Moss.Field:GetSelectAI() == mossAI then
    self:SetType(1)
  else
    self:SetType(0)
  end
end

return MossAIHead
