-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMagazineComponen<truncated>
-- Debug sources: @IVMagazineComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local IVMagazineComponen_truncated = {}

-- Original source @IVMagazineComponent.lua, lines 12-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMagazineComponen<truncated>][string:Ctor]
IVMagazineComponen_truncated.Ctor = function(self)
  self._wtProgressBars = self:MultiWnd("DFProgressBar", UIProgressBar)
end

-- Original source @IVMagazineComponent.lua, lines 28-30.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMagazineComponen<truncated>][string:OnHide]
IVMagazineComponen_truncated.OnHide = function(self)
end

-- Original source @IVMagazineComponent.lua, lines 34-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.ItemView.Components.IVMagazineComponen<truncated>][string:RefreshComponent]
IVMagazineComponen_truncated.RefreshComponent = function(self)
  if not IVComponentBase.RefreshComponent(self) then
    return
  end
  local num = self._item.num
  local progressBarPercent = {}
  local bulletSlotUnitStack = DFMGlobalConst.GetGlobalConstNumber("BulletSlotUnitStack", 120)
  while 0 < num do
    local optNum = math.min(num, bulletSlotUnitStack)
    local percent = optNum / bulletSlotUnitStack
    table.insert(progressBarPercent, percent)
    num = num - optNum
  end
  if not table.isempty(progressBarPercent) then
    self:SelfHitTestInvisible()
    local widgetNum = #self._wtProgressBars
    for i = 1, widgetNum do
      if progressBarPercent[i] then
        self._wtProgressBars[i]:SelfHitTestInvisible()
        self._wtProgressBars[i]:SetPercent(progressBarPercent[i])
      else
        self._wtProgressBars[i]:Collapsed()
      end
    end
  else
    self.Collapsed()
  end
end

return IVMagazineComponen_truncated
