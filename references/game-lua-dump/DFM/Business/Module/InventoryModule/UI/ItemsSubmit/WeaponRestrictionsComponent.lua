-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.InventoryModule.UI.ItemsSubmit.WeaponRestrictionsComponent
-- Debug sources: @WeaponRestrictionsComponent.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local WeaponRestrictionsComponent = {}

-- Original source @WeaponRestrictionsComponent.lua, lines 10-20.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.WeaponRestrictionsComponent][string:Ctor]
WeaponRestrictionsComponent.Ctor = function(self)
  self._wtTopVerticalBox = self:Wnd("wTopVerticalBox", UIWidgetBase)
  self._wtDFBottomPanel = self:Wnd("DFBottomPanel", UIWidgetBase)
  self._wtBottomVerticalBox = self:Wnd("wBottomVerticalBox", UIWidgetBase)
  self._wtRequiredText = self:Wnd("wRequiredText", UITextBlock)
  self._complexWeaponTermInfo = {}
  self._relatedQuestObjective = nil
  self._targetGun = nil
  self._bIsAllSatisfied = true
  self._subAttributeFormType = 0
end

-- Original source @WeaponRestrictionsComponent.lua, lines 23-25.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.WeaponRestrictionsComponent][string:OnInitExtraData]
WeaponRestrictionsComponent.OnInitExtraData = function(self, questObjective, gunItem)
  self:SetWeaponDataTerm(questObjective, gunItem)
end

-- Original source @WeaponRestrictionsComponent.lua, lines 27-29.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.WeaponRestrictionsComponent][string:OnShow]
WeaponRestrictionsComponent.OnShow = function(self)
end

-- Original source @WeaponRestrictionsComponent.lua, lines 31-34.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.WeaponRestrictionsComponent][string:_AddRigsterEvent]
WeaponRestrictionsComponent.AddRigsterEvent = function(self)
  self:AddLuaEvent(Module.Gunsmith.Config.Events.evtGunsmithOnMissionEquippedAndUnequippedPartListRefresh, self._UpdateWeaponDataTermStatus, self)
end

-- Original source @WeaponRestrictionsComponent.lua, lines 36-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.WeaponRestrictionsComponent][string:OnClose]
WeaponRestrictionsComponent.OnClose = function(self)
  self:RemoveAllLuaEvent()
  Facade.UIManager:ClearSubUIByParent(self, self._wtTopVerticalBox)
  Facade.UIManager:ClearSubUIByParent(self, self._wtBottomVerticalBox)
end

-- Original source @WeaponRestrictionsComponent.lua, lines 43-72.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.WeaponRestrictionsComponent][string:SetWeaponDataTerm]
WeaponRestrictionsComponent.SetWeaponDataTerm = function(self, questObjective, gunItem)
  self._relatedQuestObjective = questObjective
  self._targetGun = gunItem
  if self._relatedQuestObjective.bIsComplexWeaponObjective then
    local questObjComplexWeaponTermInfoCfg = Facade.TableManager:GetTable("QuestObjComplexWeaponTermInfo", false)
    for _, complexWeaponTab in pairs(questObjComplexWeaponTermInfoCfg) do
      if complexWeaponTab.QuestObjectiveID and tonumber(complexWeaponTab.QuestObjectiveID) == self._relatedQuestObjective.id then
        local subAttributeIDList = {}
        local subAttributeDescList = {}
        local idx = 1
        while idx <= 6 do
          if complexWeaponTab["SubAttributeIDList" .. idx] ~= "" and complexWeaponTab["SubAttributeDescList" .. idx] ~= "" then
            table.insert(subAttributeIDList, table.tolist(complexWeaponTab["SubAttributeIDList" .. idx]))
            table.insert(subAttributeDescList, tostring(complexWeaponTab["subAttributeDescList" .. idx]))
          end
          idx = idx + 1
        end
        logwarning(string.format("QuestMudule_WeaponRestrictionsComponent_#subAttributeIDList==[%d]_&_#subAttributeDescList==[%d]", #subAttributeIDList, #subAttributeDescList))
        self._complexWeaponTermInfo = {
          complexWeaponTab.BasicalDamage,
          complexWeaponTab.AdvantageousRange,
          complexWeaponTab.RecoilControl,
          complexWeaponTab.ControlSpeed,
          complexWeaponTab.WeaponStability,
          complexWeaponTab.ShootDispersion,
          subAttributeIDList,
          subAttributeDescList
        }
        break
      end
    end
  end
  self:_UpdateWeaponDataTermStatus()
  self:_AddRigsterEvent()
end

-- Original source @WeaponRestrictionsComponent.lua, lines 74-146.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.WeaponRestrictionsComponent][string:_UpdateWeaponDataTermStatus]
WeaponRestrictionsComponent.UpdateWeaponDataTermStatus = function(self, gunItem)
  if gunItem and self._targetGun and gunItem.gid ~= self._targetGun.gid then
    return
  end
  self._bIsAllSatisfied = true
  self._wtDFBottomPanel:Collapsed()
  self._wtBottomVerticalBox:ClearChildren()
  self._wtRequiredText:SetText(Module.Inventory.Config.Loc.AttributeNeeded)
  if self._relatedQuestObjective.bIsComplexWeaponObjective then
    Facade.UIManager:RemoveSubUIByParent(self, self._wtTopVerticalBox)
    Facade.UIManager:RemoveSubUIByParent(self, self._wtBottomVerticalBox)
    local i = 1
    
    local function OnCreateTopSubUIFinished(uiIns)
      uiIns:ForceLayoutPrepass()
      uiIns:SelfHitTestInvisible()
      if not uiIns:GetSatisfiedState() then
        self._bIsAllSatisfied = false
      end
    end
    
    if #self._complexWeaponTermInfo > 0 then
      while i <= 6 do
        Facade.UIManager:AddSubUI(self, UIName2ID.QuestObjectiveCompoDesc, self._wtTopVerticalBox, nil, 0, i, nil, self._complexWeaponTermInfo[i], self._targetGun, OnCreateTopSubUIFinished)
        i = i + 1
      end
    end
    if self._complexWeaponTermInfo[8] and 0 < #self._complexWeaponTermInfo[8] then
      self._wtDFBottomPanel:SelfHitTestInvisible()
      
      local function OnCreateBottomSubUIFinished(uiIns)
        uiIns:ForceLayoutPrepass()
        uiIns:SelfHitTestInvisible()
        if not uiIns:GetSatisfiedState() then
          self._bIsAllSatisfied = false
        end
      end
      
      for idx, _ in ipairs(self._complexWeaponTermInfo[8]) do
        Facade.UIManager:AddSubUI(self, UIName2ID.QuestObjectiveCompoDesc, self._wtBottomVerticalBox, nil, self._subAttributeFormType, nil, {
          self._complexWeaponTermInfo[8][idx],
          self._complexWeaponTermInfo[7][idx]
        }, nil, self._targetGun, OnCreateBottomSubUIFinished)
      end
    end
  else
    self._wtRequiredText:SetText(Module.Inventory.Config.Loc.ComponentNeeded)
    Facade.UIManager:RemoveSubUIByParent(self, self._wtTopVerticalBox)
    
    local function OnCreateSubComponentUIFinished(uiIns)
      uiIns:ForceLayoutPrepass()
      uiIns:SelfHitTestInvisible()
      if not uiIns:GetSatisfiedState() then
        self._bIsAllSatisfied = false
      end
    end
    
    if 0 < #self._relatedQuestObjective.listParam then
      for idx, componentId in ipairs(self._relatedQuestObjective.listParam) do
        Facade.UIManager:AddSubUI(self, UIName2ID.QuestObjectiveCompoDesc, self._wtTopVerticalBox, nil, self._subAttributeFormType, nil, tonumber(componentId), nil, self._targetGun, OnCreateSubComponentUIFinished)
      end
    else
      Facade.UIManager:AddSubUI(self, UIName2ID.QuestObjectiveCompoDesc, self._wtTopVerticalBox, nil, 6, nil, 0, nil, self._targetGun, OnCreateSubComponentUIFinished)
      self._bIsAllSatisfied = true
    end
  end
end

-- Original source @WeaponRestrictionsComponent.lua, lines 148-150.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.WeaponRestrictionsComponent][string:GetAllSatisfiedState]
WeaponRestrictionsComponent.GetAllSatisfiedState = function(self)
  return self._bIsAllSatisfied
end

-- Original source @WeaponRestrictionsComponent.lua, lines 152-154.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.InventoryModule.UI.ItemsSubmit.WeaponRestrictionsComponent][string:SetSubAttributeFormType]
WeaponRestrictionsComponent.SetSubAttributeFormType = function(self, formType)
  self._subAttributeFormType = formType
end

return WeaponRestrictionsComponent
