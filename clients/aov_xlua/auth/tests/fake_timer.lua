-- Native-measured timer model: callbacks may append entries to the current list.
-- count=0 becomes -1; callbacks do not receive catch-up calls in the same entry.
local T={}
function T.new()
 local manager={entries={},registrations=0,callbacks=0}
 function manager:AddTimer(ms,count,fn)
  assert(ms>0)
  self.registrations=self.registrations+1
  local id=#self.entries+1
  self.entries[id]={delay=ms,left=count==0 and -1 or count,elapsed=0,fn=fn,id=id}
  return id
 end
 function manager:RemoveTimer(id)
  if self.entries[id]then self.entries[id].removed=true end
 end
 function manager:frame(ms,limit)
  local index,calls=1,0
  while index<=#self.entries do
   local entry=self.entries[index]
   if not entry.removed and entry.left~=0 then
    entry.elapsed=entry.elapsed+ms
    if entry.elapsed>=entry.delay then
     calls=calls+1;self.callbacks=self.callbacks+1
     assert(calls<=(limit or 1000),'SAME_FRAME_TIMER_CHAIN')
     entry.fn(entry.id);entry.elapsed=0;entry.left=entry.left-1
    end
   end
   index=index+1
  end
  return calls
 end
 function manager:active()
  local count=0
  for _,entry in ipairs(self.entries)do if not entry.removed and entry.left~=0 then count=count+1 end end
  return count
 end
 return manager
end
return T
