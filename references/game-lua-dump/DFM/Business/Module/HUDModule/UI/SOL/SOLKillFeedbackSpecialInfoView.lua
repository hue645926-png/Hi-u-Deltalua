-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView
-- Debug sources: @SOLKillFeedbackSpecialInfoView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLKillFeedbackSpecialInfoView = {}

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 87-120.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:Ctor]
SOLKillFeedbackSpecialInfoView.Ctor = function(self)
  Config.ShowKeepTime = self.ShowKeepTime
  Config.FarKillDis = self.FarKillDis
  self.CurrentBehavior = Behavior.Idle
  self.CurrentSubBehavior = SubBehavior.Idle.Entry
  self.BehaviorTimeRecord = {}
  self.SubBehaviorTimeRecord = {}
  self.DefaultX = 0
  self.NeedMove = 0
  self:_InitInVisibleGameHudState()
  self.DistanceText = self:Wnd("AddScore_1", UITextBlock)
  self.DistanceTextBox = self:Wnd("HorizontalBox_2", UIWidgetBase)
  self.KillTeamText = self:Wnd("DFTextBlock_166", UITextBlock)
  self.SelfRescueText = self:Wnd("DFTextBlock_Self", UITextBlock)
  self.FarDescText = self:Wnd("FarDesc", UITextBlock)
  self.MoveAnimation = nil
  self.FadeOutAnimation = nil
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 123-131.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:InitPos]
SOLKillFeedbackSpecialInfoView.InitPos = function(self, InPosSetting_PC, InPosSetting_Mobile)
  if DFHD_LUA == 1 then
    self.PosSetting = InPosSetting_PC
    local scale = self.PosSetting.ScaleToMobile * self.PosSetting.FontScaleToMobile
    self:SetRenderScale(FVector2D(scale, scale))
  else
    self.PosSetting = InPosSetting_Mobile
  end
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 134-152.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:InitUI]
SOLKillFeedbackSpecialInfoView.InitUI = function(self)
  for _, behavior in pairs(Behavior) do
    self.BehaviorTimeRecord[behavior] = 0
    if SubBehavior[behavior] then
      if self.SubBehaviorTimeRecord[behavior] == nil then
        self.SubBehaviorTimeRecord[behavior] = {}
      end
      for _, subBehavior in pairs(SubBehavior[behavior]) do
        self.SubBehaviorTimeRecord[behavior][subBehavior] = 0
      end
    end
  end
  self.CurrentBehavior = Behavior.Init
  self.CurrentSubBehavior = nil
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 156-188.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:SetContent]
SOLKillFeedbackSpecialInfoView.SetContent = function(self, meter, bKillTeam, bShowSelfRescue)
  if self.SelfRescueText then
    if bShowSelfRescue then
      self.SelfRescueText:Visible()
      self.KillTeamText:Hidden()
      self.DistanceTextBox:Hidden()
      return
    end
    self.SelfRescueText:Hidden()
  end
  if bKillTeam then
    self.DistanceTextBox:Hidden()
    self.KillTeamText:Visible()
    self.KillTeamText:SetColorAndOpacity(self.KillTeamColor)
  else
    self.KillTeamText:Hidden()
    if meter >= Config.FarKillDis then
      self.DistanceTextBox:Visible()
      self.FarDescText:SetColorAndOpacity(self.FarDisColor)
      self.DistanceText:SetText(tostring(meter) .. Module.WeaponAssembly.Config.Loc.Meter)
    else
      self.DistanceTextBox:Hidden()
    end
  end
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 191-198.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:SetNeedMove]
SOLKillFeedbackSpecialInfoView.SetNeedMove = function(self, bNeedMove)
  if bNeedMove then
    self.NeedMove = self.NeedMove + 1
  else
    self.NeedMove = self.NeedMove - 1
    assert(self.NeedMove >= 0)
  end
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 203-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:Play]
SOLKillFeedbackSpecialInfoView.Play = function(self, animation, bPlay)
  if bPlay then
    self:PlayAnimation(animation, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self:StopAnimation(animation)
  end
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 212-214.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:PlayAnimation_FadeIn]
SOLKillFeedbackSpecialInfoView.PlayAnimation_FadeIn = function(self, bPlay)
  self:Play(self.Anima_DistanceMoveIn, bPlay)
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 217-223.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:PlayAnimation_Move]
SOLKillFeedbackSpecialInfoView.PlayAnimation_Move = function(self, bPlay)
  if bPlay then
    self:Play(self.MoveAnimation, true)
  else
    self.HorizontalBox_0:SetRenderTranslation(FVector2D(0, 0))
  end
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 226-228.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:PlayAnimation_FadeOut]
SOLKillFeedbackSpecialInfoView.PlayAnimation_FadeOut = function(self, bPlay)
  self:Play(self.Anima_DistanceFadeOut, bPlay)
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 230-348.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:Update]
SOLKillFeedbackSpecialInfoView.Update = function(self, dt)
  self.BehaviorTimeRecord[self.CurrentBehavior] = (self.BehaviorTimeRecord[self.CurrentBehavior] or 0) + dt
  if self.SubBehaviorTimeRecord[self.CurrentBehavior] then
    self.SubBehaviorTimeRecord[self.CurrentBehavior][self.CurrentSubBehavior] = (self.SubBehaviorTimeRecord[self.CurrentBehavior][self.CurrentSubBehavior] or 0) + dt
  end
  if self.CurrentBehavior == Behavior.Idle then
  end
  if self.CurrentBehavior == Behavior.Init then
    self:Hidden()
    local itemAnchor = FAnchors()
    itemAnchor.Minimum = FVector2D(0.5, 1)
    itemAnchor.Maximum = FVector2D(0.5, 1)
    self.Slot:SetAnchors(itemAnchor)
    self.Slot:SetAlignment(FVector2D(0.5, 0))
    self.Slot:SetPosition(FVector2D(0, self.PosSetting.SpecialInfoYOffset))
    self.CurrentBehavior = Behavior.Wait
  end
  if self.CurrentBehavior == Behavior.Wait and self.BehaviorTimeRecord[Behavior.Wait] >= Config.WaitIconViewTime then
    self.CurrentBehavior = Behavior.FadeIn
    return
  end
  if self.CurrentBehavior == Behavior.FadeIn then
    self:Visible()
    self:PlayAnimation_FadeIn(true)
    self.CurrentBehavior = Behavior.FadeInKeep
  end
  if self.CurrentBehavior == Behavior.FadeInKeep and self.BehaviorTimeRecord[Behavior.FadeInKeep] >= Config.FadeInKeepTime then
    self.CurrentBehavior = Behavior.Show
    self.CurrentSubBehavior = SubBehavior.Show.Entry
  end
  if self.CurrentBehavior == Behavior.Show then
    if self.CurrentSubBehavior == SubBehavior.Show.Entry then
      if 0 < self.NeedMove then
        self.CurrentSubBehavior = SubBehavior.Show.Move
      else
        self.CurrentSubBehavior = SubBehavior.Show.Idle
      end
    end
    if self.CurrentSubBehavior == SubBehavior.Show.Idle then
      if self.BehaviorTimeRecord[Behavior.Show] < Config.ShowKeepTime then
        if 0 < self.NeedMove then
          self.CurrentSubBehavior = SubBehavior.Show.Move
        end
      else
        self.CurrentSubBehavior = SubBehavior.Show.Exit
      end
    end
    if self.CurrentSubBehavior == SubBehavior.Show.Move then
      self.MoveAnimation = self.Anima_DistanceMoveOut
      self:PlayAnimation_Move(true)
      self.CurrentSubBehavior = SubBehavior.Show.MoveKeep
    end
    if self.CurrentSubBehavior == SubBehavior.Show.MoveKeep and self.SubBehaviorTimeRecord[self.CurrentBehavior][self.CurrentSubBehavior] >= Config.MoveTime and self:IsAnimationPlaying(self.MoveAnimation) == false then
      self:PlayAnimation_Move(false)
      local oldPosition = self.Slot:GetPosition()
      self.Slot:SetPosition(FVector2D(oldPosition.X, oldPosition.Y + Config.MoveDistance))
      self:SetNeedMove(false)
      self.CurrentSubBehavior = SubBehavior.Show.DirectlyExit
      self.CurrentBehavior = Behavior.Exit
    end
    if self.CurrentSubBehavior == SubBehavior.Show.Exit then
      self.CurrentBehavior = Behavior.FadeOut
      return
    end
  end
  if self.CurrentBehavior == Behavior.FadeOut then
    self.FadeOutAnimation = self.Anima_DistanceFadeOut
    self:PlayAnimation_FadeOut(true)
    self.CurrentBehavior = Behavior.FadeOutKeep
  end
  if self.CurrentBehavior == Behavior.FadeOutKeep and self.BehaviorTimeRecord[Behavior.FadeOutKeep] >= Config.FadeOutKeepTime then
    self.CurrentBehavior = Behavior.Exit
  end
  if self.CurrentBehavior == Behavior.Exit then
    self:Hidden()
  end
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 350-352.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:IsInFadeInState]
SOLKillFeedbackSpecialInfoView.IsInFadeInState = function(self)
  return self.CurrentBehavior == Behavior.FadeIn
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 355-357.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:IsInShowState]
SOLKillFeedbackSpecialInfoView.IsInShowState = function(self)
  return self.CurrentBehavior == Behavior.Show
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 360-362.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:IsInShowIdleState]
SOLKillFeedbackSpecialInfoView.IsInShowIdleState = function(self)
  return self.CurrentBehavior == Behavior.Show and self.CurrentSubBehavior == SubBehavior.Show.Idle
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 364-367.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:IsInShowIdleOrExitState]
SOLKillFeedbackSpecialInfoView.IsInShowIdleOrExitState = function(self)
  return self.CurrentBehavior == Behavior.Show and self.CurrentSubBehavior == SubBehavior.Show.Idle or self.CurrentBehavior == Behavior.Exit
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 370-372.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:IsInMoveState]
SOLKillFeedbackSpecialInfoView.IsInMoveState = function(self)
  return self.CurrentBehavior == Behavior.Show and (self.CurrentSubBehavior == SubBehavior.Show.Move or self.CurrentSubBehavior == SubBehavior.Show.MoveKeep)
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 375-377.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:Move]
SOLKillFeedbackSpecialInfoView.Move = function(self)
  self:SetNeedMove(true)
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 380-382.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:IsInFadeOutState]
SOLKillFeedbackSpecialInfoView.IsInFadeOutState = function(self)
  return self.CurrentBehavior == Behavior.FadeOut
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 385-387.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:IsInFadeOutKeepState]
SOLKillFeedbackSpecialInfoView.IsInFadeOutKeepState = function(self)
  return self.CurrentBehavior == Behavior.FadeOutKeep
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 390-392.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:IsInExitState]
SOLKillFeedbackSpecialInfoView.IsInExitState = function(self)
  return self.CurrentBehavior == Behavior.Exit
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 398-403.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:_InitCallbacks]
SOLKillFeedbackSpecialInfoView.InitCallbacks = function(self)
  for i = 1, #self.callbacks do
    local callback = self.callbacks[i]
    callback[3] = callback[1]:Add(CreateCallBack(callback[2], self))
  end
end

-- Original source @SOLKillFeedbackSpecialInfoView.lua, lines 405-407.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackSpecialInfoView][string:Destroy]
SOLKillFeedbackSpecialInfoView.Destroy = function(self)
end

return SOLKillFeedbackSpecialInfoView
