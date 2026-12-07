-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>
-- Debug sources: @SubSecondWeaponDetailDamageAttenView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SubSecondWeaponDetail_truncated = {}

-- Original source @SubSecondWeaponDetailDamageAttenView.lua, lines 11-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:Ctor]
SubSecondWeaponDetail_truncated.Ctor = function(self)
  self._points = {}
  self._counter = 0
end

-- Original source @SubSecondWeaponDetailDamageAttenView.lua, lines 16-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:OnOpen]
SubSecondWeaponDetail_truncated.OnOpen = function(self)
end

-- Original source @SubSecondWeaponDetailDamageAttenView.lua, lines 19-24.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:OnClose]
SubSecondWeaponDetail_truncated.OnClose = function(self)
  if self._timerDelayShowLine then
    Timer.CancelDelay(self._timerDelayShowLine)
    self._timerDelayShowLine = nil
  end
end

-- Original source @SubSecondWeaponDetailDamageAttenView.lua, lines 26-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:_CreateTimerDelayShowLine]
SubSecondWeaponDetail_truncated.CreateTimerDelayShowLine = function(self)
  if self._timerDelayShowLine then
    return
  end
  self._timerDelayShowLine = Timer.DelayCall(0.37, self._DelayShowLine, self)
end

-- Original source @SubSecondWeaponDetailDamageAttenView.lua, lines 33-36.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:_DelayShowLine]
SubSecondWeaponDetail_truncated.DelayShowLine = function(self)
  self._timerDelayShowLine = nil
  self._show = true
end

-- Original source @SubSecondWeaponDetailDamageAttenView.lua, lines 46-49.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:SetShow]
SubSecondWeaponDetail_truncated.SetShow = function(self, bShow)
  self._show = bShow
  self._counter = #colorTab
end

-- Original source @SubSecondWeaponDetailDamageAttenView.lua, lines 51-57.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:SetupPoints]
SubSecondWeaponDetail_truncated.SetupPoints = function(self, points)
  self._points = points
  self._counter = 0
  self._show = false
  ItemDetailField:SetWeapon2ProcessClose(false)
  self:_CreateTimerDelayShowLine()
end

-- Original source @SubSecondWeaponDetailDamageAttenView.lua, lines 59-80.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.ItemDetailModule.UI.SecondWeaponDetail.SubSecondWeaponDetail<truncated>][string:OnNativePaint]
SubSecondWeaponDetail_truncated.OnNativePaint = function(self, context)
  if not self._show or ItemDetailField:GetWeapon2ProcessClose() then
    return
  end
  if #self._points - 1 > 0 then
    self._counter = self._counter + 1
  end
  for index = 1, #self._points - 1 do
    local prevPoint = self._points[index]
    local nextPoint = self._points[index + 1]
    local colorStr = ""
    if colorTab[self._counter] then
      colorStr = colorTab[self._counter]
    else
      colorStr = colorTab[#colorTab]
    end
    UWidgetBlueprintLibrary.DrawLine(context, prevPoint, nextPoint, ColorUtil.GetLinearColorByHex(colorStr), true, 1)
  end
end

return SubSecondWeaponDetail_truncated
