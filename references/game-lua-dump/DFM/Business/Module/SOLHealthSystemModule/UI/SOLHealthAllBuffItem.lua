-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthAllBuffItem
-- Debug sources: @SOLHealthAllBuffItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLHealthAllBuffItem = {}

-- Original source @SOLHealthAllBuffItem.lua, lines 10-17.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthAllBuffItem][string:Ctor]
SOLHealthAllBuffItem.Ctor = function(self, cppIns, OnClickFun)
  self._cppIns = cppIns
  self._allBuffWidetMap = {}
  self._wtBuffContent = cppIns.wtBuffScrollGridBox
  self._wtBuffContent.OnGetItemCount:Bind(CreateCPlusCallBack(self.OnBuffScrollGridGetItemCount, self))
  self._wtBuffContent.OnProcessItemWidget:Bind(CreateCPlusCallBack(self.OnBuffScrollGridProcessItemWidget, self))
end

-- Original source @SOLHealthAllBuffItem.lua, lines 19-27.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthAllBuffItem][string:RefershBuffData]
SOLHealthAllBuffItem.RefershBuffData = function(self, buffDatas)
  self._allCharacterBuff = buffDatas
  if #self._allCharacterBuff > 0 then
    self._cppIns:BPSetStyle(true)
    self._wtBuffContent:RefreshAllItems()
  else
    self._cppIns:BPSetStyle(false)
  end
end

-- Original source @SOLHealthAllBuffItem.lua, lines 29-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthAllBuffItem][string:OnBuffScrollGridGetItemCount]
SOLHealthAllBuffItem.OnBuffScrollGridGetItemCount = function(self)
  return #self._allCharacterBuff
end

-- Original source @SOLHealthAllBuffItem.lua, lines 33-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthAllBuffItem][string:OnBuffScrollGridProcessItemWidget]
SOLHealthAllBuffItem.OnBuffScrollGridProcessItemWidget = function(self, dataIndex, uiWidget)
  local buffData = self._allCharacterBuff[dataIndex + 1]
  if isvalid(Module.SOLHealthSystem.Field.character) and isvalid(buffData) then
    uiWidget:BindBuffData(buffData.data, buffData.num, Module.SOLHealthSystem.Field.character)
  elseif isvalid(buffData) then
    uiWidget:BindBuffData(buffData.data, buffData.num, nil)
  else
    return
  end
end

-- Original source @SOLHealthAllBuffItem.lua, lines 44-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthAllBuffItem][string:OnClickButton]
SOLHealthAllBuffItem.OnClickButton = function(self)
  if #self._allCharacterBuff <= 0 then
    self._bCheck = false
  else
    self._bCheck = not self._bCheck
    self:SetCheck(self._bCheck)
    if self.OnClickFun then
      self.OnClickFun(self._bCheck)
    end
  end
end

return SOLHealthAllBuffItem
