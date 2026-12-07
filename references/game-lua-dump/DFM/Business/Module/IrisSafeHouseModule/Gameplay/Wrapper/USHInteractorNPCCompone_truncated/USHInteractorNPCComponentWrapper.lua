-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorNPCCompone<truncated>
-- Debug sources: @USHInteractorNPCComponentWrapper.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local USHInteractorNPCCompone_truncated = {}

-- Original source @USHInteractorNPCComponentWrapper.lua, lines 52-54.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorNPCCompone<truncated>][string:Ctor]
USHInteractorNPCCompone_truncated.Ctor = function(self, cppIns)
  rawset(self, "_bIgnoreWorldForceGc", true)
end

-- Original source @USHInteractorNPCComponentWrapper.lua, lines 56-74.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorNPCCompone<truncated>][string:Imp_OnBeginPlay]
USHInteractorNPCCompone_truncated.Imp_OnBeginPlay = function(self)
  self._bIsPlaying = true
  if IsStandalone() then
    InitInGameDebugBusiness()
  end
  IrisSafeHouseInteractorLogic.AddListener()
  USHInteractorBaseComponentWrapper.Imp_OnBeginPlay(self)
  Timer.DelayCall(0.1, function()
    local iconImagPath = FSoftObjectPath()
    iconImagPath:SetPath("PaperSprite'/Game/UI/UIAtlas/CommonHall/BakedSprite/CommonHall_SafeRoom3D_Icon_0005.CommonHall_SafeRoom3D_Icon_0005'")
    self:SetInfo(iconImagPath, MerchantTitleMapping[self.DepartmentType])
    local widgetComponent = UE.GameplayBlueprintHelper.FindComponentByClass(self:GetOwner(), UE.WidgetComponent)
    if isvalid(widgetComponent) then
      widgetComponent:SetTickWhenOffscreen(false)
    end
  end, self)
end

-- Original source @USHInteractorNPCComponentWrapper.lua, lines 76-82.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorNPCCompone<truncated>][string:Imp_OnEndPlay]
USHInteractorNPCCompone_truncated.Imp_OnEndPlay = function(self)
  self._bIsPlaying = false
  self:_OnEndSubtitle()
  USHInteractorBaseComponentWrapper.Imp_OnEndPlay(self)
  NPCTypeToLogic[self.NPCType].OnEndPlay(self)
  IrisSafeHouseInteractorLogic.RemoveListener()
end

-- Original source @USHInteractorNPCComponentWrapper.lua, lines 84-86.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorNPCCompone<truncated>][string:AddMarker]
USHInteractorNPCCompone_truncated.AddMarker = function(self, deployPointPanel)
  NPCTypeToLogic[self.NPCType].AddMarker(self, deployPointPanel)
end

-- Original source @USHInteractorNPCComponentWrapper.lua, lines 88-90.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorNPCCompone<truncated>][string:RemoveMarker]
USHInteractorNPCCompone_truncated.RemoveMarker = function(self, deployPointPanel)
  NPCTypeToLogic[self.NPCType].RemoveMarker(self, deployPointPanel)
end

-- Original source @USHInteractorNPCComponentWrapper.lua, lines 93-96.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorNPCCompone<truncated>][string:SetInteractorName]
USHInteractorNPCCompone_truncated.SetInteractorName = function(self, name)
  name = setdefault(name, "NPC")
  self.InteractorName = name
end

-- Original source @USHInteractorNPCComponentWrapper.lua, lines 98-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorNPCCompone<truncated>][string:StartInteract]
USHInteractorNPCCompone_truncated.StartInteract = function(self)
  LogAnalysisTool.SetBlackSiteEfficientAction(false)
  if isvalid(self.InteractorPattern) then
    if self.InteractorPattern.InteractiveType == SafeHouseInteractiveType.PlayDialogue then
      self:StartDialog(self.InteractorPattern.DialogEventName)
    elseif self.InteractorPattern.InteractiveType == SafeHouseInteractiveType.CallFunction then
      if self.InteractorPattern.FunctionName ~= nil and self.InteractorPattern.Args ~= nil then
        self[self.InteractorPattern.FunctionName](self, self.InteractorPattern.Args)
      end
    elseif self.InteractorPattern.InteractiveType == SafeHouseInteractiveType.OpenUI and self.NPCType == SafeHouseNPCType.Merchant and self.DepartmentType ~= SafeHouseDepartmentType.None then
      Module.Shop:ShowMainPanel(MerchantIdMapping[self.DepartmentType])
      LogAnalysisTool.SetBlackSiteEfficientAction(true)
      LogAnalysisTool.SetBlackSiteEfficient(true)
      LogAnalysisTool.AddBlackSiteDeviceInteraction(MerchantIdMappingForBlackSiteLog[self.DepartmentType])
      LogAnalysisTool.DoSendBlackSiteInteractionLog()
    end
  end
  if self.NPCType ~= SafeHouseNPCType.None then
    NPCTypeToLogic[self.NPCType].OnNPCInteract(self)
  end
end

-- Original source @USHInteractorNPCComponentWrapper.lua, lines 124-137.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorNPCCompone<truncated>][string:OpenShop]
USHInteractorNPCCompone_truncated.OpenShop = function(self, Args)
  local ArgsTable = {}
  local fields = StringUtil.StringSplit(Args, ",")
  for index, value in ipairs(fields) do
    local field = StringUtil.StringSplit(value, "=")
    ArgsTable[field[1]] = field[2]
  end
  if isvalid(ArgsTable.MerchantId) then
    Module.Shop:ShowMainPanel(tonumber(ArgsTable.MerchantId))
    LogAnalysisTool.SetBlackSiteEfficientAction(true)
    LogAnalysisTool.SetBlackSiteEfficient(true)
    LogAnalysisTool.DoSendBlackSiteInteractionLog()
  end
end

-- Original source @USHInteractorNPCComponentWrapper.lua, lines 141-160.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorNPCCompone<truncated>][string:StartDialog]
USHInteractorNPCCompone_truncated.StartDialog = function(self, dialogEventName)
  local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
  local pawn = localCtrl:GetPawn()
  local dialogSys = UE.GPDialogSubsystem.Get(GetWorld())
  local owner = self:GetOwner()
  dialogSys:StartDialog(dialogEventName, self:GetOwner())
  local collistionCmp = self:GetOwner():GetComponentByClass(UE.BoxComponent)
  if isvalid(collistionCmp) and pawn:IsOverlappingActor(self:GetOwner()) then
    collistionCmp.OnComponentEndOverlap:Clear()
    collistionCmp.OnComponentEndOverlap:Add(function()
      dialogSys:EndCurrentDialog()
      self:_OnEndSubtitle()
      if isvalid(collistionCmp) then
        collistionCmp.OnComponentEndOverlap:Clear()
      end
    end, self)
  end
  self:_OnStartSubtitle()
end

-- Original source @USHInteractorNPCComponentWrapper.lua, lines 162-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorNPCCompone<truncated>][string:BeginStopInteractDelayCall]
USHInteractorNPCCompone_truncated.BeginStopInteractDelayCall = function(self)
  self:_OnEndSubtitle()
end

-- Original source @USHInteractorNPCComponentWrapper.lua, lines 166-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorNPCCompone<truncated>][string:_OnStartSubtitle]
USHInteractorNPCCompone_truncated.OnStartSubtitle = function(self)
  local NPC = self:GetOwner()
  if isvalid(NPC) and NPC.StartInteract then
    local localCtrl = UGameplayStatics.GetPlayerController(GetWorld(), 0)
    local pawn = localCtrl:GetPawn()
    NPC:StartInteract(pawn)
    UE.GPDialogSubsystem.Get(GetWorld()).DialogEndDelegate:Add(self.BeginStopInteractDelayCall, self)
  end
end

-- Original source @USHInteractorNPCComponentWrapper.lua, lines 176-184.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorNPCCompone<truncated>][string:_OnEndSubtitle]
USHInteractorNPCCompone_truncated.OnEndSubtitle = function(self)
  local NPC = self:GetOwner()
  if isvalid(NPC) and NPC.EndInteract then
    NPC:EndInteract()
  end
  if isvalid(self.InteractorPattern) and self.InteractorPattern.InteractiveType == SafeHouseInteractiveType.PlayDialogue and isvalid(UE.GPDialogSubsystem) then
    UE.GPDialogSubsystem.Get(GetWorld()).DialogEndDelegate:Remove(self.BeginStopInteractDelayCall, self)
  end
end

-- Original source @USHInteractorNPCComponentWrapper.lua, lines 186-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorNPCCompone<truncated>][string:PlayDialogForEnterGame]
USHInteractorNPCCompone_truncated.PlayDialogForEnterGame = function(self, args)
  local strs = string.split(args, ",")
  local canStartId = tonumber(strs[1])
  local cantStartId = tonumber(strs[2])
  local matchMode = Server.GameModeServer:GetMatchMode()
  if Server.GameModeServer:CheckUnknowMode(matchMode) then
    self:StartDialog(cantStartId)
    return
  end
  if Server.MatchServer:GetIsMatching() then
    self:StartDialog(cantStartId)
    return
  end
  if not Module.ArmedForce:HasOutfitFlowFlag() then
    self:StartDialog(cantStartId)
    return
  end
  if Server.TeamServer:IsMember() then
    self:StartDialog(cantStartId)
    return
  end
  if Server.TeamServer:IsCaptial() then
    local members = Server.TeamServer:GetMembers()
    for _, v in pairs(members) do
      if not Server.TeamServer:IsCaptial(v.PlayerID) and v.State & TeamMemberState.MemReady == 0 then
        self:StartDialog(cantStartId)
        return
      end
    end
  end
  self:StartDialog(canStartId)
end

-- Original source @USHInteractorNPCComponentWrapper.lua, lines 226-232.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorNPCCompone<truncated>][string:Imp_UpdateInteraction]
USHInteractorNPCCompone_truncated.Imp_UpdateInteraction = function(self, bCanOperate, distance, distToScreenCenter)
  if bCanOperate then
    Module.IrisSafeHouse.Field:AddOperator(self, Module.IrisSafeHouse.Config.EInteractorType.NPC, distance, distToScreenCenter)
  else
    Module.IrisSafeHouse.Field:RemoveOperator(self)
  end
end

-- Original source @USHInteractorNPCComponentWrapper.lua, lines 234-237.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.IrisSafeHouseModule.Gameplay.Wrapper.USHInteractorNPCCompone<truncated>][string:IsValidActor]
USHInteractorNPCCompone_truncated.IsValidActor = function(self)
  logerror("[v_dzhanshen] USHInteractorNPCComponentWrapper IsValidActor cppinst=", self.__cppinst)
  return isvalid(self) and isvalid(self.__cppinst) and self._bIsPlaying == true
end

return USHInteractorNPCCompone_truncated
