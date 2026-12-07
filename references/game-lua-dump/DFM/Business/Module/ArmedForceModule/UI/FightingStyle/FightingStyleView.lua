-- Reconstructed whole module from a live Delta Slua loader Proto.
-- Module: DFM.Business.Module.ArmedForceModule.UI.FightingStyle.FightingStyleView
-- Debug source: @FightingStyleView.lua
-- Virtual source path: ../../../DeltaForce/Content/LuaSource/DFM/Business/Module/ArmedForceModule/UI/FightingStyle/FightingStyleView.lua
-- Native chunk: module_bytecode/000225_FightingStyleView.lua.luac
-- Includes top-level code and nested functions retained by the loader.
-- Original comments and formatting are not present in bytecode.

local loginfo, logwarning, logerror = GenLocalLogFunc(ELuaLogCategory.LuaMArmedForce)
local FightingStyleView = ui("FightingStyleView")
local FightingStyleButton = require("DFM.Business.Module.ArmedForceModule.UI.FightingStyle.FightingStyleButton")
local ItemConfigTool = require("DFM.StandaloneLua.BusinessTool.StructTool.ItemConfigTool")
local CommonPopWindows = require("DFM.Business.Module.CommonWidgetModule.UI.CommonPopWindows")
local ArmedForcePresetLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.ArmedForcePresetLogic")
local OutfitDataLogic = require("DFM.Business.Module.ArmedForceModule.Logic.ArmedForce.OutfitDataLogic")

function FightingStyleView:Ctor()
  local fCallbackIns = CreateCallBack(function()
    Facade.UIManager:CloseUI(self)
  end, self)
  self:Wnd("WBP_CommonPopWindowsV2", CommonPopWindows):BindCloseCallBack(fCallbackIns)
  self._wtConfirmBtn = self:Wnd("WBP_CommonButtonV1S2", CommonButton)
  self._wtConfirmBtn:BindClickEvent(self._OnConfirm, self)
  self._fightingStyleBtns = self:MultiWnd("WBP_FightingStyleButton", FightingStyleButton)
  for idx, btn in ipairs(self._fightingStyleBtns) do
    btn:SetPlanLevel(idx)
    btn:BindClick(self._OnFightingStyleBtnClicked, self)
  end
end

function FightingStyleView:OnOpen()
  self:PlayWidgetAnim(self.Ani_in, 1, EUMGSequencePlayMode.Forward)
end

function FightingStyleView:_OnConfirm()
  if self._curPlanLevel then
    Module.ArmedForce.Config.evtCheckFightingStyle:Invoke(self._curPlanLevel)
    Facade.UIManager:CloseUI(self)
    OutfitDataLogic.SendAnalysisData(Module.ArmedForce.Config.EAnalysisType.View, {
      OutfitID = self._curPlanLevel
    })
  else
    Module.CommonTips:ShowSimpleTip(Module.ArmedForce.Config.Loc.NotSelectStyle)
  end
end

function FightingStyleView:_OnFightingStyleBtnClicked(btn, planLevel)
  if self._curSelectedBtn then
    self._curSelectedBtn:SetSelected(false)
  end
  self._curPlanLevel = planLevel
  self._curSelectedBtn = btn
  self._curSelectedBtn:SetSelected(true)
  self._wtConfirmBtn:SetIsEnabled(true)
end

return FightingStyleView
