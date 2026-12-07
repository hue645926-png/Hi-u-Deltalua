-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHelathBuffR<truncated>
-- Debug sources: @SOLHelathBuffRowItem.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLHelathBuffR_truncated = {}

-- Original source @SOLHelathBuffRowItem.lua, lines 13-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHelathBuffR<truncated>][string:Ctor]
SOLHelathBuffR_truncated.Ctor = function(self, cppIns)
  self._cppIns = cppIns
  self._wtBuffIconItem = CharacterBuffItem:NewIns(cppIns.WBP_CharacterBuffer)
  self._wtBuffNameTxt = cppIns.wtBuffName
  self._wtBuffTime = cppIns.wtBuffTime
  self._wtBuffDesc = cppIns.wtBuffDesc
  self._bValid = nil
  self._lastUpdateTime = 0
end

-- Original source @SOLHelathBuffRowItem.lua, lines 29-32.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHelathBuffR<truncated>][string:Hide]
SOLHelathBuffR_truncated.Hide = function(self)
  self._cppIns:SetVisibility(ESlateVisibility.Collapsed)
  self._bValid = false
end

-- Original source @SOLHelathBuffRowItem.lua, lines 34-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHelathBuffR<truncated>][string:Update]
SOLHelathBuffR_truncated.Update = function(self, t)
  if not self._bValid then
    return
  end
  if not self._wtBuffTime then
    return
  end
  if os.clock() - self._lastUpdateTime < 0.5 then
    return
  end
  if self.buffEndTime == 0 or self.bInfinite then
    self._wtBuffTime:SetText("∞")
    return
  end
  self._lastUpdateTime = os.clock()
  local gameState = UGameplayStatics.GetGameState(GetWorld())
  if isvalid(gameState) then
    local currentTime = gameState:GetServerWorldTimeSeconds()
    local leftTime = self.buffEndTime - currentTime
    if leftTime <= 0 then
      leftTime = 0
    end
    local timeStr = UDFMBuffUtil.TimeFormat(leftTime)
    self._wtBuffTime:SetText(timeStr)
  end
end

-- Original source @SOLHelathBuffRowItem.lua, lines 64-92.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.SOLHealthSystemModule.UI.SOLHealthStateWindow.SOLHelathBuffR<truncated>][string:RefreshData]
SOLHelathBuffR_truncated.RefreshData = function(self, buffData, num)
  if not isvalid(buffData) then
    return
  end
  self._cppIns:SetVisibility(ESlateVisibility.SelfHitTestInvisible)
  self._bValid = true
  self.buffStartTime = buffData.StartTime
  self.buffEndTime = buffData.EndTime
  self.bPause = buffData.IsPaused
  local buffRow = ItemConfigTool.GetBuffById(buffData.BuffID)
  self.bInfinite = false
  if buffRow then
    self._wtBuffNameTxt:SetText(buffRow.DisplayName)
    self._wtBuffDesc:SetText(buffRow.Description)
    if buffRow.Duration == -1 then
      self.bInfinite = true
    end
  end
  self._wtBuffIconItem:BindBuffData(buffData, num)
end

return SOLHelathBuffR_truncated
