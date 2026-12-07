-- Canonical reconstruction from live Delta Slua closures.
-- Package module: (global/shared closures)
-- Debug sources: @SoundManager.lua
-- Original top-level statements, comments, and formatting were not retained.
-- Generic L*_1 names indicate local debug names stripped from bytecode.

local SoundManager = {}

-- Original source @SoundManager.lua, lines 372-382.
-- First live path: PRIMARY.debug.registry[number:108]
SoundManager.SoundManager = function(self, evtName)
  loginfo("SoundManager:_OnAudioPlayEnd()", evtName)
  local tempEvt = self._playendCallbacks[evtName]
  if tempEvt == nil then
    logwarning("Could not find evt callback listener!", evtName)
    return
  end
  self._playendCallbacks[evtName] = nil
  tempEvt:Invoke(evtName)
end

-- Original source @SoundManager.lua, lines 817-822.
-- First live path: PRIMARY.debug.registry[number:105]
SoundManager.SoundManager__L817_822 = function(self, musicPath)
  loginfo("SoundManager:_OnMainMusicPlayBegin", musicPath and musicPath.AssetPathName or "nil")
  if self._mainMusicPlayBeginCallback then
    self._mainMusicPlayBeginCallback:Invoke(musicPath)
  end
end

return SoundManager
