-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.CommonWidgetModule.UI.CommonTopBarV2
-- Debug sources: @CommonTopBarV2.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local CommonTopBarV2 = {}

-- Original source @CommonTopBarV2.lua, lines 12-15.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTopBarV2][string:Ctor]
CommonTopBarV2.Ctor = function(self)
  self._wtTabGroupBox = UIUtil.WndTabGroupBox(self, "wtDFTabV3GroupBoxClass3Dynamic", self._OnGetTabItemCount, self._OnProcessTabItemWidget, self._OnOnCheckedTabIndexChanged)
end

-- Original source @CommonTopBarV2.lua, lines 17-21.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTopBarV2][string:SetCallbacks]
CommonTopBarV2.SetCallbacks = function(self, fOnGetTabItemCount, fOnProcessTabItemWidget, fOnCheckedTabIndexChanged)
  self._fOnGetTabItemCount = fOnGetTabItemCount
  self._fOnProcessTabItemWidget = fOnProcessTabItemWidget
  self._fOnCheckedTabIndexChanged = fOnCheckedTabIndexChanged
end

-- Original source @CommonTopBarV2.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTopBarV2][string:SetTabIndex]
CommonTopBarV2.SetTabIndex = function(self, index)
  self._wtTabGroupBox:SetTabIndex(index)
end

-- Original source @CommonTopBarV2.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTopBarV2][string:SetScrollGridBoxVolatile]
CommonTopBarV2.SetScrollGridBoxVolatile = function(self, bForceVolatile)
  self._wtTabGroupBox:SetScrollGridBoxVolatile(bForceVolatile)
end

-- Original source @CommonTopBarV2.lua, lines 31-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTopBarV2][string:_OnGetTabItemCount]
CommonTopBarV2.OnGetTabItemCount = function(self, ...)
  if self._fOnGetTabItemCount then
    return self._fOnGetTabItemCount(...)
  end
end

-- Original source @CommonTopBarV2.lua, lines 37-41.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTopBarV2][string:_OnProcessTabItemWidget]
CommonTopBarV2.OnProcessTabItemWidget = function(self, ...)
  if self._fOnProcessTabItemWidget then
    return self._fOnProcessTabItemWidget(...)
  end
end

-- Original source @CommonTopBarV2.lua, lines 43-47.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.CommonWidgetModule.UI.CommonTopBarV2][string:_OnOnCheckedTabIndexChanged]
CommonTopBarV2.OnOnCheckedTabIndexChanged = function(self, ...)
  if self._fOnCheckedTabIndexChanged then
    return self._fOnCheckedTabIndexChanged(...)
  end
end

return CommonTopBarV2
