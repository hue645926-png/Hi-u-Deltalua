local M=dofile(arg[1]..'/menu_lifecycle.lua')
local t,world,prefs,commands=0,{},{},{}
local reply=true
local function object(name)
 local g={name=name,activeInHierarchy=true}
 function g:SetActive(v)self.activeInHierarchy=v end
 function g:GetComponent()return self.text end
 if name=='__nvhHeaderTx'then g.text={font='fixture font',text='NVHMOD'}end
 world[name]=g;return g
end
_G.typeof=function(v)return v end
local cs={UnityEngine={UI={Text='Text'},GameObject={Find=function(name)local g=world[name];return g and g.activeInHierarchy and g or nil end},
 Object={Destroy=function(g)g.activeInHierarchy=false;world[g.name]=nil end},
 PlayerPrefs={SetInt=function(k,v)prefs[k]=v end,GetInt=function(k,d)return prefs[k]or d end,GetString=function(k,d)return prefs[k]or d end,DeleteKey=function(k)prefs[k]=nil end}},
 Assets={Scripts={GameSystem={CChatController={instance={CChatNetUT_Send_Lobby_Chat=function(_,command)
  if command=='/__nvh_aov_menu_v1:paint'then return end
  commands[#commands+1]=command
  rawset(_G,'NVH_AOV_MENU_RESULT',{ok=reply,error=reply and''or'NVH-MENU-FIXTURE-FAIL'})
 end}}}}}}
local menu=M.new(cs,function()return t end)
assert(menu.start());assert(#commands==0,'Mount must be deferred until the next timer callback')
menu.pump();assert(#commands==1 and not menu.state().ready)
object('__nvhMenuCanvas');menu.pump();assert(not menu.state().ready,'An empty canvas is insufficient')
for _,name in ipairs({'__nvhPanel','__nvhHeaderTx','__nvhClose','__nvhTab0','__nvhSw0'})do object(name)end
menu.pump();assert(menu.state().ready)
assert(menu.stop());assert(not world.__nvhMenuCanvas and #commands==2)
world={};assert(menu.start());menu.pump();object('__nvhMenuCanvas');t=16;menu.pump()
assert(not menu.state().ready and menu.state().error:find('UI%-TIMEOUT'))
assert(not world.__nvhMenuCanvas and #commands==4)
reply=false;assert(menu.start());menu.pump()
assert(not menu.state().ready and menu.state().error=='NVH-MENU-FIXTURE-FAIL')
print('Menu lifecycle passed: deferred mount, real widget requirement, cleanup, timeout and native error (Unity mocked)')
