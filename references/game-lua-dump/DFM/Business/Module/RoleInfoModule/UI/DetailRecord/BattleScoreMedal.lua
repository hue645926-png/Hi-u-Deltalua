-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.RoleInfoModule.UI.DetailRecord.BattleScoreMedal
-- Debug sources: @BattleScoreMedal.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local BattleScoreMedal = {}

-- Original source @BattleScoreMedal.lua, lines 13-42.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.BattleScoreMedal][string:Ctor]
BattleScoreMedal.Ctor = function(self)
  self._medalData = {}
  local medalPointTable = Facade.TableManager:GetTable("BattleField/MedalPointTable")
  if medalPointTable then
    for index, value in ipairs(medalPointTable) do
      if index == 4 then
        table.insert(self._medalData, {
          id = UIName2ID.Assembled_CommonMessageTips_V6,
          data = {
            name = value.ModalName,
            desc = value.MedalDesc,
            IsHide = true
          }
        })
      else
        table.insert(self._medalData, {
          id = UIName2ID.Assembled_CommonMessageTips_V6,
          data = {
            name = value.ModalName,
            desc = value.MedalDesc,
            IsHide = false
          }
        })
      end
    end
  end
  self._button = self:Wnd("DFButton_29", UIButton)
  if IsHD() then
    self:SetCppValue("bIsFocusable", true)
  end
end

-- Original source @BattleScoreMedal.lua, lines 44-46.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.BattleScoreMedal][string:OnInitExtraData]
BattleScoreMedal.OnInitExtraData = function(self)
end

-- Original source @BattleScoreMedal.lua, lines 48-55.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.BattleScoreMedal][string:_OnHover]
BattleScoreMedal.OnHover = function(self)
  if self._wtDFTipsAnchor and not self.hoverHandle then
    self.hoverHandle = Module.CommonTips:ShowAssembledTips(self._medalData, self._wtDFTipsAnchor)
    Module.RoleInfo.Config.Event.evtBattleScoreMedalOnHover:Invoke()
  end
end

-- Original source @BattleScoreMedal.lua, lines 57-62.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.BattleScoreMedal][string:_OnUnhovered]
BattleScoreMedal.OnUnhovered = function(self)
  if self.hoverHandle and self._wtDFTipsAnchor then
    Module.CommonTips:RemoveCommonMessageWithAnchor(self.hoverHandle, self._wtDFTipsAnchor)
    self.hoverHandle = nil
  end
end

-- Original source @BattleScoreMedal.lua, lines 64-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.BattleScoreMedal][string:GetButton]
BattleScoreMedal.GetButton = function(self)
  return self._button
end

-- Original source @BattleScoreMedal.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.BattleScoreMedal][string:GetMedalData]
BattleScoreMedal.GetMedalData = function(self)
  return self._medalData
end

-- Original source @BattleScoreMedal.lua, lines 73-78.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.RoleInfoModule.UI.DetailRecord.BattleScoreMedal][string:OnHideBegin]
BattleScoreMedal.OnHideBegin = function(self)
  if IsHD() then
  end
end

return BattleScoreMedal
