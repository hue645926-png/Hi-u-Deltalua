-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.QuestModule.UI.SOL.QuestUpdateTips
-- Debug sources: @QuestUpdateTips.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local QuestUpdateTips = {}

-- Original source @QuestUpdateTips.lua, lines 10-14.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestUpdateTips][string:Ctor]
QuestUpdateTips.Ctor = function(self)
  logwarning("QuestUpdateTips  Ctor")
end

-- Original source @QuestUpdateTips.lua, lines 17-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestUpdateTips][string:OnInitExtraData]
QuestUpdateTips.OnInitExtraData = function(self, bObjective, tipsTitle, tipsDesc, tipsState, tipsProgerss)
  logwarning("QuestUpdateTips  OnInitExtraData")
end

-- Original source @QuestUpdateTips.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestUpdateTips][string:OnOpen]
QuestUpdateTips.OnOpen = function(self)
  self:_AddEventListener()
end

-- Original source @QuestUpdateTips.lua, lines 28-31.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestUpdateTips][string:OnClose]
QuestUpdateTips.OnClose = function(self)
  self:_RemoveEventListener()
  logwarning("QuestUpdateTips  OnClose")
end

-- Original source @QuestUpdateTips.lua, lines 34-35.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestUpdateTips][string:_AddEventListener]
QuestUpdateTips.AddEventListener = function(self)
end

-- Original source @QuestUpdateTips.lua, lines 67-73.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.QuestModule.UI.SOL.QuestUpdateTips][string:UpdateTips]
QuestUpdateTips.UpdateTips = function(self, bObjective, tipsTitle, tipsDesc, tipsState, tipsProgerss, npcIcon, npcName)
  if self.BpUpdateTips then
    self:SelfHitTestInvisible()
    self:SetQuestPromptsDetailType()
    self:BpUpdateTips(bObjective, tipsTitle, tipsDesc, tipsState, tipsProgerss, npcIcon, npcName)
  end
end

return QuestUpdateTips
