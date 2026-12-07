-- Canonical reconstruction from live Delta Slua closures.
-- Package module: DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackIconView
-- Debug sources: @SOLKillFeedbackIconView.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SOLKillFeedbackIconView = {}

-- Original source @SOLKillFeedbackIconView.lua, lines 21-23.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackIconView][string:Destroy].<upvalue:log>
SOLKillFeedbackIconView.Destroy = function(...)
end

-- Original source @SOLKillFeedbackIconView.lua, lines 97-118.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackIconView][string:Ctor]
SOLKillFeedbackIconView.Ctor = function(self)
  self.Index = 0
  Config.ShowKeepTime = self.ShowKeepTime
  self.CurrentBehavior = Behavior.Idle
  self.CurrentSubBehavior = SubBehavior.Idle.Entry
  self.BehaviorTimeRecord = {}
  self.SubBehaviorTimeRecord = {}
  self.Icon = self:Wnd("MedalImage", UIImage)
  self.Category = 0
end

-- Original source @SOLKillFeedbackIconView.lua, lines 121-128.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackIconView][string:InitPos]
SOLKillFeedbackIconView.InitPos = function(self, InPosSetting_PC, InPosSetting_Mobile)
  if DFHD_LUA == 1 then
    self.PosSetting = InPosSetting_PC
    self:SetRenderScale(FVector2D(self.PosSetting.ScaleToMobile, self.PosSetting.ScaleToMobile))
  else
    self.PosSetting = InPosSetting_Mobile
  end
end

-- Original source @SOLKillFeedbackIconView.lua, lines 131-158.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackIconView][string:InitUI]
SOLKillFeedbackIconView.InitUI = function(self, category)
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
  self:Visible()
  local itemAnchor = FAnchors()
  itemAnchor.Minimum = FVector2D(0.5, 1)
  itemAnchor.Maximum = FVector2D(0.5, 1)
  self.Slot:SetAnchors(itemAnchor)
  self.Slot:SetAlignment(FVector2D(0.5, 0))
  self.CurrentBehavior = Behavior.Init
  self.CurrentSubBehavior = nil
  self.Category = category
end

-- Original source @SOLKillFeedbackIconView.lua, lines 162-164.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackIconView][string:SetPosX]
SOLKillFeedbackIconView.SetPosX = function(self, posX)
  self.Slot:SetPosition(FVector2D(posX, self.PosSetting.IconYOffset))
end

-- Original source @SOLKillFeedbackIconView.lua, lines 166-169.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackIconView][string:GetPosX]
SOLKillFeedbackIconView.GetPosX = function(self)
  local currentPositionX = self.Slot:GetPosition().X
  return currentPositionX
end

-- Original source @SOLKillFeedbackIconView.lua, lines 171-174.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackIconView][string:SetSprite]
SOLKillFeedbackIconView.SetSprite = function(self, sprite, spriteColor)
  self.Icon:SetColorAndOpacity(spriteColor)
  self.Icon:AsyncSetImageBySoftObjectPath(sprite, true, true)
end

-- Original source @SOLKillFeedbackIconView.lua, lines 179-185.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackIconView][string:Play]
SOLKillFeedbackIconView.Play = function(self, animation, bPlay)
  if bPlay then
    self:PlayAnimation(animation, 0, 1, EUMGSequencePlayMode.Forward, 1, false)
  else
    self:StopAnimation(animation)
  end
end

-- Original source @SOLKillFeedbackIconView.lua, lines 188-194.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackIconView][string:PlayAnimation_FadeIn]
SOLKillFeedbackIconView.PlayAnimation_FadeIn = function(self, bPlay)
  if self.Category == ESOLScoreName.EHeadKill or self.Category == ESOLScoreName.EHeadKnockDown then
    self:Play(self.Anima_HeadShot, bPlay)
  else
    self:Play(self.Anima_Kill, bPlay)
  end
end

-- Original source @SOLKillFeedbackIconView.lua, lines 197-204.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackIconView][string:PlayAnimation_Move]
SOLKillFeedbackIconView.PlayAnimation_Move = function(self, bPlay)
  if bPlay then
    self:Play(self.Anima_MoveRight, true)
  else
    self.MedalImage:SetRenderTranslation(FVector2D(0, 0))
  end
end

-- Original source @SOLKillFeedbackIconView.lua, lines 207-209.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackIconView][string:PlayAnimation_FadeOut]
SOLKillFeedbackIconView.PlayAnimation_FadeOut = function(self, bPlay)
  self:Play(self.Anima_FadeOut, bPlay)
end

-- Original source @SOLKillFeedbackIconView.lua, lines 211-287.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackIconView][string:Update]
SOLKillFeedbackIconView.Update = function(self, dt)
  log("Update", self.Index, self.CurrentBehavior, self.CurrentSubBehavior)
  self.BehaviorTimeRecord[self.CurrentBehavior] = (self.BehaviorTimeRecord[self.CurrentBehavior] or 0) + dt
  if self.SubBehaviorTimeRecord[self.CurrentBehavior] then
    self.SubBehaviorTimeRecord[self.CurrentBehavior][self.CurrentSubBehavior] = (self.SubBehaviorTimeRecord[self.CurrentBehavior][self.CurrentSubBehavior] or 0) + dt
  end
  if self.CurrentBehavior == Behavior.Idle then
  end
  if self.CurrentBehavior == Behavior.Init then
    self.CurrentBehavior = Behavior.Wait
  end
  if self.CurrentBehavior == Behavior.Wait then
    self.CurrentBehavior = Behavior.FadeIn
  end
  if self.CurrentBehavior == Behavior.FadeIn then
    self:PlayAnimation_FadeIn(true)
    self.CurrentBehavior = Behavior.FadeInKeep
  end
  if self.CurrentBehavior == Behavior.FadeInKeep and self.BehaviorTimeRecord[Behavior.FadeInKeep] >= Config.FadeInKeepTime then
    self.CurrentBehavior = Behavior.Show
    self.CurrentSubBehavior = SubBehavior.Show.Entry
  end
  if self.CurrentBehavior == Behavior.Show then
    if self.CurrentSubBehavior == SubBehavior.Show.Entry then
      self.CurrentSubBehavior = SubBehavior.Show.Idle
    end
    if self.CurrentSubBehavior == SubBehavior.Show.Idle and self.BehaviorTimeRecord[Behavior.Show] >= Config.ShowKeepTime then
      self.CurrentSubBehavior = SubBehavior.Show.Exit
    end
    if self.CurrentSubBehavior == SubBehavior.Show.Exit then
      self.CurrentBehavior = Behavior.FadeOut
      log("Update", self.Index, "Exit Enter FadeOut")
      return
    end
  end
  if self.CurrentBehavior == Behavior.FadeOut then
    self:PlayAnimation_FadeOut(true)
    self.CurrentBehavior = Behavior.FadeOutKeep
  end
  if self.CurrentBehavior == Behavior.FadeOutKeep and self.BehaviorTimeRecord[Behavior.FadeOutKeep] >= Config.FadeOutKeepTime then
    self.CurrentBehavior = Behavior.Exit
  end
  if self.CurrentBehavior == Behavior.Exit then
    LuaTickController:Get():RemoveTick(self)
    self:Hidden()
  end
end

-- Original source @SOLKillFeedbackIconView.lua, lines 289-296.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackIconView][string:MoveRight]
SOLKillFeedbackIconView.MoveRight = function(self, deltaX)
  local currentPositionX = self.Slot:GetPosition().X
  local newPositionX = currentPositionX + deltaX
  self.Slot:SetPosition(FVector2D(newPositionX, self.PosSetting.IconYOffset))
end

-- Original source @SOLKillFeedbackIconView.lua, lines 299-301.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackIconView][string:IsInFadeOutState]
SOLKillFeedbackIconView.IsInFadeOutState = function(self)
  return self.CurrentBehavior == Behavior.FadeOut
end

-- Original source @SOLKillFeedbackIconView.lua, lines 304-306.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackIconView][string:IsInFadeOutKeepState]
SOLKillFeedbackIconView.IsInFadeOutKeepState = function(self)
  return self.CurrentBehavior == Behavior.FadeOutKeep
end

-- Original source @SOLKillFeedbackIconView.lua, lines 309-311.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackIconView][string:IsInExitState]
SOLKillFeedbackIconView.IsInExitState = function(self)
  return self.CurrentBehavior == Behavior.Exit
end

-- Original source @SOLKillFeedbackIconView.lua, lines 313-316.
-- First live path: PRIMARY.package.loaded[string:DFM.Business.Module.HUDModule.UI.SOL.SOLKillFeedbackIconView][string:Destroy]
SOLKillFeedbackIconView.Destroy__L313_316 = function(self)
  log("Destroy")
  LuaTickController:Get():RemoveTick(self)
end

return SOLKillFeedbackIconView
