-- AOV-only wire adapter. Crosses XLua using strings; native owns all requests.
local H={}
function H.new(J,cs,clock,C)
 local pp=assert(cs.UnityEngine.PlayerPrefs);local requests={}
 local traceSlot,errorSlot='NVHMOD.AOV.http.trace','NVHMOD.AOV.http.error'
 local function bridge(operation,payload)
  rawset(_G,'NVH_AOV_RESULT',nil);pp.SetString(traceSlot,'LUA-CALL');pp.DeleteKey(errorSlot)
  local ok,reason=pcall(function()
   local cls=cs.Assets.Scripts.GameSystem.CChatController
   local cc=cls.instance or(cls.GetInstance and cls.GetInstance());assert(cc,'NVH_NO_CHAT_BRIDGE')
   cc:CChatNetUT_Send_Lobby_Chat('/__nvh_aov_v1:'..operation..':'..payload)
  end)
  local r=rawget(_G,'NVH_AOV_RESULT');rawset(_G,'NVH_AOV_RESULT',nil)
  local trace,nativeError=pp.GetString(traceSlot,'NO-TRACE'),pp.GetString(errorSlot,'')
  pp.DeleteKey(traceSlot);pp.DeleteKey(errorSlot)
  if nativeError~=''then return{code=0,error=nativeError}end
  if not ok or type(r)~='table'then
   local kind=not ok and(tostring(reason):match('([A-Za-z_][A-Za-z0-9_.]*Exception)')or 'CALL-FAILED')or 'NO-RESULT'
   return{code=0,error='NVH-AOV-BRIDGE/'..trace..'/'..kind}
  end
  if type(r.code)~='number'or r.code%1~=0 or type(r.id)~='string'or type(r.text)~='string'or type(r.error)~='string'then return{code=0,error='NVH-AOV-RESULT'}end
  return r
 end
 local function cancel(item)
  item.payload=nil
  if item.id then bridge('cancel',item.id);item.id=nil end
 end
 local h={}
 function h.cancelRequests()local old=requests;requests={};for _,item in ipairs(old)do cancel(item)end end
 function h.transport(path,data,done)
  local operation=path:match('^/api/auth/(%a+)$')
  assert(operation=='install'or operation=='challenge'or operation=='login'or operation=='refresh','NVH_AOV_ROUTE')
  assert(#requests<1,'NVH_AOV_BUSY')
  local body=J.encode(data);assert(#body<=8192,'NVH_AOV_REQUEST_SIZE')
  requests[#requests+1]={operation=operation,payload=C.b64encode(body),began=clock(),done=done}
 end
 function h.pump()
  local old=requests;requests={}
  for _,item in ipairs(old)do
   if clock()-item.began>=18 then cancel(item);item.done(0,{message='NVH-AOV-TIMEOUT'})
   else
    local r
    if item.id then r=bridge('poll',item.id)else r=bridge(item.operation,item.payload);item.payload=nil end
    if r.code==-1 and #r.id==32 and not r.id:find('[^a-f0-9]')then
     item.id=r.id;requests[#requests+1]=item
    else
     if r.code==0 and r.error and r.error:find('NVH-AOV-BRIDGE',1,true)then cancel(item)else item.id=nil end
     if r.code>0 and type(r.text)=='string'and #r.text<=131072 then
      local ok,value=pcall(J.decode,r.text)
      if ok and type(value)=='table'then item.done(r.code,value)else item.done(0,{message='NVH-AOV-JSON'})end
     else item.done(0,{message='Lỗi đăng nhập Liên Quân. '..(r.error or 'NVH-AOV-RESPONSE')})end
    end
   end
  end
 end
 return h
end
return H
