-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Activity<truncated>
-- Debug sources: @ActivityMainPage.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local Activity_truncated = {}

-- Original source @ActivityMainPage.lua, lines 17-19.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Activity<truncated>][string:_HasMandelBrickUI]
Activity_truncated.HasMandelBrickUI = function(self)
  return self._wtMandelImage ~= nil
end

-- Original source @ActivityMainPage.lua, lines 21-40.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Activity<truncated>][string:Ctor]
Activity_truncated.Ctor = function(self)
  self:_BindActivityTitle()
  self._wtMandelBtn = self:Wnd("DFButton_0", UIButton)
  if self._wtMandelBtn then
    self._wtMandelBtn:Event("OnClicked", self.OnMandelBtnClick, self)
    self._wtMandelImage = self:Wnd("DFImage_2", UIImage)
    self._wtMandelGetPanel = self:Wnd("DFImage_3", UIWidgetBase)
  end
  self._wtMobileEntryBtn = self:Wnd("DFButton_1", UIButton)
  if self._wtMobileEntryBtn then
    self._wtMobileEntryBtn:Event("OnClicked", self.OnMandelBtnClick, self)
  end
  if IsHD() then
    self._wtMandelIcon = self:Wnd("MandelKeyIcon", UIWidgetBase)
  end
end

-- Original source @ActivityMainPage.lua, lines 43-52.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Activity<truncated>][string:OnShowBegin]
Activity_truncated.OnShowBegin = function(self)
  self:_InitEvent()
  self:RefreshUI()
  if IsHD() then
    self:_InitShortcutEventMandel()
    self:ObserveInputTypeChange()
  end
end

-- Original source @ActivityMainPage.lua, lines 54-66.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Activity<truncated>][string:OnHideBegin]
Activity_truncated.OnHideBegin = function(self)
  Timer.FastRemoveObjTimer(self)
  self:RemoveAllLuaEvent()
  if IsHD() then
    self:_RemoveShortcutEventMandel()
    self._wtLastItemWidget = nil
    self:ObserveInputTypeChange(false)
  end
end

-- Original source @ActivityMainPage.lua, lines 68-70.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Activity<truncated>][string:_InitEvent]
Activity_truncated.InitEvent = function(self)
  self:AddLuaEvent(Server.ActivityServer.Events.evtMandelInfoUpdate, self.RefreshUI, self)
end

-- Original source @ActivityMainPage.lua, lines 73-143.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Activity<truncated>][string:RefreshUI]
Activity_truncated.RefreshUI = function(self)
  loginfo("ActivityMainPage:RefreshUI")
  local activityConfig = Module.Activity and Module.Activity.Config
  if not activityConfig or not activityConfig.Loc then
    logwarning("[ActivityMainPage] RefreshUI skip, Activity.Config unavailable")
    self:Collapsed()
    return
  end
  if not self:_HasMandelBrickUI() then
    self:_RefreshUIWithoutMandelBrick(activityConfig)
    return
  end
  local title = activityConfig.Loc.DailyChallenge
  local normalInfo = Server.ActivityServer:GetTDMNormalMandelBrickInfo()
  local specialInfo = Server.ActivityServer:GetTDMSpecialMandelBrickInfo()
  local bFinish = false
  if normalInfo and specialInfo then
    self:SelfHitTestInvisible()
    if normalInfo.bFinish then
      loginfo("ActivityMainPage:SetMandelInfo special")
      title = StringUtil.SequentialFormat(Module.BattlefieldEntry.Config.Loc.GetMandelText, Module.BattlefieldEntry.Config.Loc.SpecialMandelText, specialInfo.weight, specialInfo.total_weight)
      self:SetImage(Module.BattlefieldEntry.Config.MandelBrickIcon[specialInfo.type_id])
      bFinish = specialInfo.bFinish
    else
      loginfo("ActivityMainPage:SetMandelInfo normal")
      title = StringUtil.SequentialFormat(Module.BattlefieldEntry.Config.Loc.GetMandelText, Module.BattlefieldEntry.Config.Loc.NormalMandelText, normalInfo.weight, normalInfo.total_weight)
      self:SetImage(Module.BattlefieldEntry.Config.MandelBrickIcon[normalInfo.type_id])
      bFinish = normalInfo.bFinish
    end
  elseif normalInfo then
    self:SelfHitTestInvisible()
    loginfo("ActivityMainPage:SetMandelInfo normal only")
    title = StringUtil.SequentialFormat(Module.BattlefieldEntry.Config.Loc.GetMandelText, Module.BattlefieldEntry.Config.Loc.NormalMandelText, normalInfo.weight, normalInfo.total_weight)
    self:SetImage(Module.BattlefieldEntry.Config.MandelBrickIcon[normalInfo.type_id])
    bFinish = normalInfo.bFinish
  elseif specialInfo then
    self:SelfHitTestInvisible()
    loginfo("ActivityMainPage:SetMandelInfo special only")
    title = StringUtil.SequentialFormat(Module.BattlefieldEntry.Config.Loc.GetMandelText, Module.BattlefieldEntry.Config.Loc.SpecialMandelText, specialInfo.weight, specialInfo.total_weight)
    self:SetImage(Module.BattlefieldEntry.Config.MandelBrickIcon[specialInfo.type_id])
    bFinish = specialInfo.bFinish
  else
    loginfo("ActivityMainPage:HideMandeBrickBtn")
    self:Collapsed()
  end
  if self.WBP_Hall_ActivityTasks_loop and self:IsAnimationPlaying(self.WBP_Hall_ActivityTasks_loop) then
    self:StopAnimation(self.WBP_Hall_ActivityTasks_loop)
  end
  local tipRecordServer = Server.TipsRecordServer
  if bFinish then
    if self._wtMandelGetPanel then
      self._wtMandelGetPanel:SelfHitTestInvisible()
    end
    if self.WBP_Hall_ActivityTasks_complete and not tipRecordServer:GetBoolean(tipRecordServer.keys.MPMandelBrickIsPlayGetAnim) then
      tipRecordServer:SetBoolean(tipRecordServer.keys.MPMandelBrickIsPlayGetAnim, true)
      self:PlayAnimation(self.WBP_Hall_ActivityTasks_complete, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
    end
  else
    if self._wtMandelGetPanel then
      self._wtMandelGetPanel:Collapsed()
    end
    tipRecordServer:SetBoolean(tipRecordServer.keys.MPMandelBrickIsPlayGetAnim, false)
    if self.WBP_Hall_ActivityTasks_loop then
      self:PlayAnimation(self.WBP_Hall_ActivityTasks_loop, 0, 0, EUMGSequencePlayMode.Forward, 1, false)
    end
  end
  local active = normalInfo and specialInfo and (normalInfo.bFinish and specialInfo or normalInfo) or normalInfo or specialInfo
  self:_ApplyActivityTitle(title, active)
end

-- Original source @ActivityMainPage.lua, lines 145-168.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Activity<truncated>][string:SetImage]
Activity_truncated.SetImage = function(self, imagePath)
  if not self._wtMandelImage then
    return
  end
  local imageAssetCache = Facade.UIManager.stubUIImageRes:TryGetResByPath(imagePath)
  if imageAssetCache == nil or not isvalid(imageAssetCache) then
    local function fOnImageLoadFinished(mapPath2ResIns)
      local _, asset = next(mapPath2ResIns)
      
      if asset and isvalid(asset) then
        local MatIns = self._wtMandelImage:GetDynamicMaterial()
        if MatIns then
          MatIns:SetTextureParameterValue("Texture_Main", asset)
        end
      end
    end
    
    Facade.ResourceManager:AsyncLoadResource(Facade.UIManager.stubUIImageRes, imagePath, fOnImageLoadFinished)
  else
    local MatIns = self._wtMandelImage:GetDynamicMaterial()
    if MatIns then
      MatIns:SetTextureParameterValue("Texture_Main", imageAssetCache)
    end
  end
end

-- Original source @ActivityMainPage.lua, lines 171-173.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Activity<truncated>][string:OnMandelBtnClick]
Activity_truncated.OnMandelBtnClick = function(self)
  Facade.UIManager:AsyncShowUI(UIName2ID.MandelPopWindow, nil, nil)
end

-- Original source @ActivityMainPage.lua, lines 183-197.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Activity<truncated>][string:SetNavGroup]
Activity_truncated.SetNavGroup = function(self, navMgr)
  navMgr:CreateGroup({
    id = "ActivityMainPage",
    rootWidget = self,
    members = {self},
    customBoundaryGroupRuleCaller = navMgr,
    customBoundaryGroupRule = navMgr:MakeStaticCustomBoundaryGroupRule({
      {
        dir = EUINavigation.Left,
        id = "SideBarGamepad1"
      }
    })
  })
end

-- Original source @ActivityMainPage.lua, lines 199-203.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Activity<truncated>][string:_RemoveShortcutEventMandel]
Activity_truncated.RemoveShortcutEventMandel = function(self)
  if not IsHD() then
    return
  end
end

-- Original source @ActivityMainPage.lua, lines 205-211.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Activity<truncated>][string:_ShortcutEventMandel]
Activity_truncated.ShortcutEventMandel = function(self)
  if not IsHD() then
    return
  end
  self:OnMandelBtnClick()
end

-- Original source @ActivityMainPage.lua, lines 213-229.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Activity<truncated>][string:ObserveInputTypeChange]
Activity_truncated.ObserveInputTypeChange = function(self, valid)
  if self._OnNotifyInputTypeChangedHandle then
    UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Remove(self._OnNotifyInputTypeChangedHandle)
    self._OnNotifyInputTypeChangedHandle = nil
  end
  if valid == false then
    return
  end
  if not self._OnNotifyInputTypeChangedHandle then
    self._OnNotifyInputTypeChangedHandle = UGPInputDelegates.Get(GetGameInstance()).OnInputTypeChanged:Add(CreateCPlusCallBack(self._OnInputTypeChanged, self))
    local curInputType = WidgetUtil.GetCurrentInputType()
    self:_OnInputTypeChanged(curInputType)
  end
end

-- Original source @ActivityMainPage.lua, lines 231-238.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Activity<truncated>][string:_OnInputTypeChanged]
Activity_truncated.OnInputTypeChanged = function(self, InputType)
  local isGamepad = InputType == EGPInputType.Gamepad
  if isGamepad then
  else
  end
end

-- Original source @ActivityMainPage.lua, lines 242-244.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Activity<truncated>][string:_BindActivityTitle]
Activity_truncated.BindActivityTitle = function(self)
  self._wtActivityTitle = self:Wnd("DFTextBlock_98", UITextBlock)
end

-- Original source @ActivityMainPage.lua, lines 248-252.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Activity<truncated>][string:_ApplyActivityTitle]
Activity_truncated.ApplyActivityTitle = function(self, title, active)
  if self._wtActivityTitle and title then
    self._wtActivityTitle:SetText(string.format("<customstyle color=\"C001\">%s</>", title))
  end
end

-- Original source @ActivityMainPage.lua, lines 255-257.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.BattlefieldEntryModule.UI.BattlefieldEntryMainPanel.Activity<truncated>][string:_RefreshUIWithoutMandelBrick]
Activity_truncated.RefreshUIWithoutMandelBrick = function(self, _activityConfig)
  self:Collapsed()
end

return Activity_truncated
