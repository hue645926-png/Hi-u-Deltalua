-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @UIMediaImage.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local UIMediaImage = {}

-- Original source @UIMediaImage.lua, lines 14-17.
-- First live path: PRIMARY._G[string:UIMediaImage][string:Ctor]
UIMediaImage.UIMediaImage_Ctor = function(self)
  loginfo("UIMediaImage:Ctor")
  self._cachedRowName = ""
end

-- Original source @UIMediaImage.lua, lines 19-22.
-- First live path: PRIMARY._G[string:UIMediaImage][string:OnClose]
UIMediaImage.UIMediaImage_OnClose = function(self)
  logwarning("UIMediaImage:OnClose()")
  self:StopMedia(false)
end

-- Original source @UIMediaImage.lua, lines 24-27.
-- First live path: PRIMARY._G[string:UIMediaImage][string:Destroy]
UIMediaImage.UIMediaImage_Destroy = function(self)
  logwarning("UIMediaImage:Destroy()")
  self:StopMedia(false)
end

-- Original source @UIMediaImage.lua, lines 33-52.
-- First live path: PRIMARY._G[string:UIMediaImage][string:Play]
UIMediaImage.UIMediaImage_Play = function(self, rowName, fMediaOpenedCb, fMediaPlayEndCb)
  loginfo("UIMediaImage:Play()rowName = " .. tostring(rowName) .. [[
  debug traceback: 
   ]] .. debug.traceback())
  rowName = rowName or ""
  self._cachedRowName = rowName
  if self.__cppinst and self.__cppinst.Play then
    if fMediaOpenedCb and self.__cppinst.OnMediaOpened then
      self.__cppinst.OnMediaOpened:Add(fMediaOpenedCb)
    end
    if fMediaPlayEndCb and self.__cppinst.OnMediaPlayEnd then
      self.__cppinst.OnMediaPlayEnd:Add(fMediaPlayEndCb)
    end
    self.__cppinst:Play(rowName)
  else
    logerror("Invalid Func Called!")
  end
end

-- Original source @UIMediaImage.lua, lines 54-60.
-- First live path: PRIMARY._G[string:UIMediaImage][string:Pause]
UIMediaImage.UIMediaImage_Pause = function(self)
  if self.__cppinst and self.__cppinst.Pause then
    self.__cppinst:Pause()
  else
    logerror("Invalid Func Called!")
  end
end

-- Original source @UIMediaImage.lua, lines 62-68.
-- First live path: PRIMARY._G[string:UIMediaImage][string:Resume]
UIMediaImage.UIMediaImage_Resume = function(self)
  if self.__cppinst and self.__cppinst.Resume then
    self.__cppinst:Resume()
  else
    logerror("Invalid Func Called!")
  end
end

-- Original source @UIMediaImage.lua, lines 72-80.
-- First live path: PRIMARY._G[string:UIMediaImage][string:StopMedia]
UIMediaImage.UIMediaImage_StopMedia = function(self, bIsSkip)
  logwarning("UIMediaImage:StopMedia()")
  bIsSkip = bIsSkip or false
  if self.__cppinst and self.__cppinst.StopMedia then
    self.__cppinst:StopMedia(bIsSkip)
  else
    logerror("Invalid Func Called!")
  end
end

-- Original source @UIMediaImage.lua, lines 82-84.
-- First live path: PRIMARY._G[string:UIMediaImage][string:GetCurRowName]
UIMediaImage.UIMediaImage_GetCurRowName = function(self)
  return self._cachedRowName
end

return UIMediaImage
