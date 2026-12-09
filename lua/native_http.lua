-- Native HTTP completion only copies the response. It never mutates widgets,
-- starts another request, unbinds its own delegate or destroys a live request.
-- poll() dispatches Lua callbacks on the same game tick that updates the UI.
local H={}
function H.new(host,J,opt)
 assert(type(opt.endpoint)=='string'and opt.endpoint:match('^https://[^/]+$'),'HTTPS_REQUIRED')
 local entries={};local sequence=0;local stage,path,lastError='idle','','';local stats={started=0,callbacks=0,delivered=0,timeouts=0,duplicates=0}
 local timeout=opt.timeout or 20;local grace=opt.release_grace or 2;local maximum=opt.max_live or 8
 local allowed={['/api/auth/install']=true,['/api/auth/challenge']=true,['/api/auth/login']=true,['/api/auth/refresh']=true,['/api/runtime/menu']=true}
 local function trace(value,p,id)
  stage=value;path=p or path
  if opt.trace then pcall(opt.trace,value,path,id or 0)end
 end
 local function count()local n=0;for _ in pairs(entries)do n=n+1 end;return n end
 local function complete(entry,code,result)
  if entry.delivered then return end;entry.delivered=true;stats.delivered=stats.delivered+1
  local done=entry.done;entry.done=nil
  trace('dispatch',entry.path,entry.id)
  local ok=pcall(done,code,result);if not ok then lastError='HTTP_CLIENT_CALLBACK_FAILED';trace('client_callback_error',entry.path,entry.id)end
 end
 local function statusOf(result)
  if result.ok==true then return 200 end
  local codes={KEY_INVALID=401,CHALLENGE_INVALID=401,SESSION_REVOKED=401,KEY_BLOCKED=403,KEY_EXPIRED=403,DEVICE_LIMIT=403,DEVICE_MISMATCH=403,RELEASE_DISABLED=403,RATE_LIMITED=429,INTERNAL_ERROR=503,SERVICE_NOT_CONFIGURED=503,INVALID_REQUEST=400}
  if result.ok==false then return codes[result.code]or 400 end
 end
 local api={}
 function api.request(p,data,done)
  assert(allowed[p],'AUTH_PATH_REQUIRED');assert(type(done)=='function','CALLBACK_REQUIRED')
  if count()>=maximum then done(0,{message='Đang chờ các kết nối cũ kết thúc. Vui lòng thử lại sau.'});return end
  local body=J.encode(data);assert(#body<=8192,'REQUEST_TOO_LARGE')
  sequence=sequence+1;local remote=p=='/api/runtime/menu';local entry={id=sequence,path=p,deadline=opt.clock()+timeout,done=done,remote=remote,max=remote and(opt.max_payload_wire or 1398110)or(p=='/api/auth/login'and 131072 or 32768)};entries[entry.id]=entry
  local function received(_,response,success)
   if entry.native_done then stats.duplicates=stats.duplicates+1;return end
   -- Do not call trace/Timer, decode JSON, touch UI or release native references here.
   if success and response then
    local ok,text=pcall(function()return response:GetContentAsString()end)
    if ok and type(text)=='string'and #text<=entry.max then entry.text=text else entry.failure='HTTP_RESPONSE_READ_FAILED'end
   else entry.failure='HTTP_NETWORK_FAILED'end
   entry.native_done=true;stats.callbacks=stats.callbacks+1
  end
  local ok=pcall(function()
   trace('module_get',p,entry.id);local module=assert(opt.resolve('FHttpModule'),'HTTP_UNAVAILABLE');local manager=module.Get()
   trace('request_create',p,entry.id);local request=manager:CreateRequest();entry.request=request
   trace('delegate_bind',p,entry.id);local delegate=request:OnProcessRequestComplete();entry.delegate=delegate;delegate:Bind(received)
   trace('set_url',p,entry.id);request:SetURL(opt.endpoint..p)
   trace('set_verb',p,entry.id);request:SetVerb('POST')
   trace('set_header',p,entry.id);request:SetHeader('Content-Type','application/json')
   if remote then request:SetHeader('Cache-Control','no-store');request:SetHeader('Pragma','no-cache')end
   trace('set_body',p,entry.id);request:SetContentAsString(body)
   trace('process_request',p,entry.id);assert(request:ProcessRequest()~=false,'HTTP_PROCESS_FAILED')
   stats.started=stats.started+1;trace('awaiting_response',p,entry.id)
  end)
  body=nil
  if not ok then entry.failure='HTTP_SETUP_FAILED';entry.native_done=true;lastError=entry.failure;trace('setup_failed',p,entry.id)end
 end
 function api.poll()
  local now=opt.clock();local ids={};for id in pairs(entries)do ids[#ids+1]=id end;table.sort(ids)
  for _,id in ipairs(ids)do
   local entry=entries[id]
   if entry then
    if entry.native_done then
     if not entry.release_at then entry.release_at=now+grace end
     if not entry.delivered then
      if entry.failure then
       lastError=entry.failure
       complete(entry,0,{message=entry.failure=='HTTP_SETUP_FAILED'and 'Không khởi tạo được kết nối HTTPS trong game.'or 'Không nhận được phản hồi từ máy chủ key.'})
      else
       if entry.remote and entry.text and entry.text:sub(1,6)=='NVHR1\n' then complete(entry,200,{ok=true,wire=entry.text})
       else
        local ok,result=pcall(J.decode,entry.text or '');local code=ok and type(result)=='table'and statusOf(result)
        if code then complete(entry,code,result)
        else lastError='HTTP_JSON_INVALID';complete(entry,0,{message='Phản hồi máy chủ key không hợp lệ.'})end
       end
      end
      entry.text=nil
     end
     if now>=entry.release_at then
      -- Keep native references through callback return and multiple game ticks.
      -- The native HTTP manager owns the active request; never manually cancel it.
      entry.request=nil;entry.delegate=nil;entries[id]=nil
     end
    elseif not entry.delivered and now>=entry.deadline then
     stats.timeouts=stats.timeouts+1;lastError='HTTP_TIMEOUT';trace('timeout',entry.path,id)
     complete(entry,0,{message='Kết nối máy chủ quá 20 giây. Kiểm tra mạng rồi thử lại.'})
     -- Retain this request until its native completion arrives, including late callbacks.
    end
   end
  end
 end
 function api.diagnostics()
  return{stage=stage,path=path,error=lastError,live=count(),started=stats.started,callbacks=stats.callbacks,delivered=stats.delivered,timeouts=stats.timeouts,duplicates=stats.duplicates}
 end
 return api
end
return H
