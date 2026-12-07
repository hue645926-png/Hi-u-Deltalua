-- UI-only bindings supplied by build-menu-source.py to the existing native HUD closures.
return function(hud,state,env,facade,skin)
 local function update()
  if not hud.humanText then return end
  local function count(value)
   if env.type(value)~='number'then return '—'end
   return env.tostring(env.math.max(0,env.math.floor(value)))
  end
  local human='NGƯỜI: '..count(state.custom_esp_humans)
  local bot='BOT: '..count(state.custom_esp_bots)
  if hud.humanLabel~=human then facade.set_alive_title(hud.humanText,human);hud.humanLabel=human end
  if hud.botLabel~=bot then facade.set_alive_title(hud.botText,bot);hud.botLabel=bot end
  env.NVHMOD_LAUNCHER_STATE=hud
 end
 local function layout(progress)
  if not hud.slot then return end
  local width,height=500+24*progress,76
  local function call(object,name,...)
   if not object then return end
   local args=env.table.pack(...)
   env.pcall(function()return object[name](object,env.table.unpack(args,1,args.n))end)
  end
  local function paint(parts,x,y,w,h,tint)
   if not parts then return end
   if parts.skin then
    skin.layout(parts,x,y,w,h)
    for _,image in env.ipairs(parts.images or {})do call(image,'SetColorAndOpacity',tint)end
   else
    for i,slot in env.ipairs(parts)do
     call(slot,'SetPosition',env.FVector2D(x,y+(i-1)*h/#parts));call(slot,'SetSize',env.FVector2D(w,h/#parts+.2))
     local content=slot.Content;call(content,'SetBrushColor',tint)
    end
   end
  end
  call(hud.slot,'SetSize',env.FVector2D(width,height))
  call(hud.hitSlot,'SetSize',env.FVector2D(width,height))
  paint(hud.outer,0,0,width,height,env.FLinearColor(1,.57,.10,1))
  paint(hud.inner,2,2,width-4,height-4,env.FLinearColor(.012,.003,.006,1))
  for _,parts in env.ipairs({hud.redDot or {},hud.greenDot or {}})do
   for _,image in env.ipairs(parts.images or {})do call(image,'SetVisibility',env.ESlateVisibility.Collapsed)end
   for _,slot in env.ipairs(parts.slots or parts)do call(slot,'SetSize',env.FVector2D(0,0))end
  end
  call(hud.logoSlot,'SetPosition',env.FVector2D(16,14));call(hud.logoSlot,'SetSize',env.FVector2D(48,48))
  for _,item in env.ipairs({{hud.humanSlot,80,220},{hud.botSlot,318,width-334}})do
   call(item[1],'SetAutoSize',false);call(item[1],'SetAlignment',env.FVector2D(0,.5))
   call(item[1],'SetPosition',env.FVector2D(item[2],height/2));call(item[1],'SetSize',env.FVector2D(item[3],36))
  end
  if not hud.cyberStyled then
   env.pcall(function()
    if hud.box then
     local accent=env.import('Border')();accent:SetPadding(env.FMargin(0,0,0,0));accent:SetBrushColor(env.FLinearColor(.86,.009,.035,1))
     accent:SetVisibility(env.ESlateVisibility.HitTestInvisible)
     local slot=hud.box:AddChildToCanvas(accent);slot:SetPosition(env.FVector2D(68,16));slot:SetSize(env.FVector2D(3,44));slot:SetZOrder(2)
     hud.cyberAccent=accent
    end
   end)
   for _,owner in env.ipairs({hud.humanText,hud.botText})do
    local text=owner.wtDFTextBlockTitle
    if not text and owner.GetWidgetFromName then text=owner:GetWidgetFromName('wtDFTextBlockTitle')end
    text=text or owner
    call(text,'SetRenderScale',env.FVector2D(1,1));call(text,'SetJustification',0);call(text,'SetAutoWrapText',false)
    local ok=env.pcall(function()text:SetFontSize(24)end)
    if not ok then env.pcall(function()local font=text.Font;font.Size=24;text:SetFont(font)end)end
    call(text,'SetColorAndOpacity',env.FLinearColor(1,.57,.10,1))
   end
   hud.cyberStyled=true
  end
  hud.width=width;hud.height=height;hud.progress=progress
  env.NVHMOD_LAUNCHER_STATE=hud
 end
 return update,layout
end
