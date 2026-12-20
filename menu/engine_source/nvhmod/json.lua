-- Bounded JSON parser/encoder; rejects duplicate object keys and executable syntax.
local J={};local null={};J.null=null
function J.decode(source)
 assert(type(source)=='string'and #source<=32768,'JSON_SIZE');local pos=1
 local function skip()local _,last=source:find('^[ \r\n\t]*',pos);pos=(last or pos-1)+1 end
 local function utf(code)
  if code<128 then return string.char(code)elseif code<2048 then return string.char(192|(code>>6),128|(code&63))elseif code<65536 then return string.char(224|(code>>12),128|((code>>6)&63),128|(code&63))end
  return string.char(240|(code>>18),128|((code>>12)&63),128|((code>>6)&63),128|(code&63))
 end
 local function stringValue()
  assert(source:sub(pos,pos)=='"','JSON_STRING');pos=pos+1;local out={}
  while pos<=#source do
   local c=source:sub(pos,pos);pos=pos+1
   if c=='"'then return table.concat(out)end
   if c=='\\'then
    local e=source:sub(pos,pos);pos=pos+1;local map={['"']='"',['\\']='\\',['/']='/',b='\b',f='\f',n='\n',r='\r',t='\t'}
    if e=='u'then
     local h=source:sub(pos,pos+3);assert(h:match('^%x%x%x%x$'),'JSON_UNICODE');local cp=tonumber(h,16);pos=pos+4
     if cp>=0xd800 and cp<=0xdbff then assert(source:sub(pos,pos+1)=='\\u','JSON_SURROGATE');local low=tonumber(source:sub(pos+2,pos+5),16);assert(low and low>=0xdc00 and low<=0xdfff,'JSON_SURROGATE');cp=0x10000+((cp-0xd800)<<10)+(low-0xdc00);pos=pos+6
     else assert(cp<0xdc00 or cp>0xdfff,'JSON_SURROGATE')end
     out[#out+1]=utf(cp)
    else assert(map[e],'JSON_ESCAPE');out[#out+1]=map[e]end
   else assert(c:byte()>=32,'JSON_CONTROL');out[#out+1]=c end
  end;error('JSON_UNCLOSED_STRING')
 end
 local value
 value=function(depth)
  assert(depth<=20,'JSON_DEPTH');skip();local c=source:sub(pos,pos)
  if c=='"'then return stringValue()end
  if c=='{'then
   pos=pos+1;skip();local result={};if source:sub(pos,pos)=='}'then pos=pos+1;return result end
   while true do skip();local key=stringValue();assert(result[key]==nil,'JSON_DUPLICATE_KEY');skip();assert(source:sub(pos,pos)==':','JSON_COLON');pos=pos+1;result[key]=value(depth+1);skip();local nextc=source:sub(pos,pos);pos=pos+1;if nextc=='}'then return result end;assert(nextc==',','JSON_COMMA')end
  elseif c=='['then
   pos=pos+1;skip();local result={};if source:sub(pos,pos)==']'then pos=pos+1;return result end
   while true do result[#result+1]=value(depth+1);skip();local nextc=source:sub(pos,pos);pos=pos+1;if nextc==']'then return result end;assert(nextc==',','JSON_COMMA')end
  end
  for literal,result in pairs({['true']=true,['false']=false,['null']=null})do if source:sub(pos,pos+#literal-1)==literal then pos=pos+#literal;return result end end
  local start=pos;if source:sub(pos,pos)=='-'then pos=pos+1 end
  local digit=source:sub(pos,pos)
  if digit=='0'then pos=pos+1;assert(not source:sub(pos,pos):match('%d'),'JSON_NUMBER')
  else assert(digit:match('[1-9]'),'JSON_VALUE');repeat pos=pos+1 until not source:sub(pos,pos):match('%d')end
  if source:sub(pos,pos)=='.'then pos=pos+1;assert(source:sub(pos,pos):match('%d'),'JSON_NUMBER');repeat pos=pos+1 until not source:sub(pos,pos):match('%d')end
  if source:sub(pos,pos):match('[eE]')then pos=pos+1;if source:sub(pos,pos):match('[+-]')then pos=pos+1 end;assert(source:sub(pos,pos):match('%d'),'JSON_NUMBER');repeat pos=pos+1 until not source:sub(pos,pos):match('%d')end
  local result=tonumber(source:sub(start,pos-1));assert(result and result==result and result~=math.huge and result~=-math.huge,'JSON_NUMBER');return result
 end
 local result=value(0);skip();assert(pos>#source,'JSON_TRAILING');return result
end
local function quote(value)return '"'..value:gsub('[%z\1-\31\\"]',function(c)local simple={['"']='\\"',['\\']='\\\\',['\n']='\\n',['\r']='\\r',['\t']='\\t'};return simple[c]or string.format('\\u%04x',c:byte())end)..'"'end
function J.encode(value)
 local function encode(v,depth)
  assert(depth<20,'JSON_DEPTH');local kind=type(v)
  if v==null or kind=='nil'then return 'null'elseif kind=='boolean'then return v and 'true'or 'false'elseif kind=='number'then assert(v==v and v~=math.huge and v~=-math.huge);return tostring(v)elseif kind=='string'then return quote(v)end
  assert(kind=='table','JSON_TYPE');local out={};local array=#v>0
  if array then for i=1,#v do out[i]=encode(v[i],depth+1)end;return '['..table.concat(out,',')..']'end
  for k,val in pairs(v)do assert(type(k)=='string','JSON_KEY');out[#out+1]=quote(k)..':'..encode(val,depth+1)end;table.sort(out);return '{'..table.concat(out,',')..'}'
 end;return encode(value,0)
end
return J

