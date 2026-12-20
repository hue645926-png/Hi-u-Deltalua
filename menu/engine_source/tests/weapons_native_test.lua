package.path='./?.lua;'..package.path
local e=dofile('tests/game_fixture.lua')()
local app=require('nvhmod.app').new(e,{})
app:start()
assert(e.waitReady(app),app.lastError)

local w=app.weapons
local cfg=app.config.values

-- 1. findAttributeSet uses StaticClass() and SpawnedAttributes fallback
local fakeSet={FireRecoilVerticalScale=1.0,GetClass=function()return{GetName=function()return'GPAttributeSetOther'end}end}
local rawClass={StaticClass=function()return'UCLASS_OTHER'end}
e.GPAttributeSetOther=rawClass
e.character.Blackboard={GPASC={
    FindAttributeSetByClass=function(self,cls)
        if cls=='UCLASS_OTHER' then return fakeSet end
        return nil
    end,
}}
local found=w:findAttributeSet(e.character)
assert(found==fakeSet,'findAttributeSet must pass StaticClass()')

e.character.Blackboard.GPASC={SpawnedAttributes={fakeSet}}
assert(w:findAttributeSet(e.character)==fakeSet,'findAttributeSet SpawnedAttributes fallback')

-- 2. Dynamic *Cache getters + ActorComponent discovery + *Method null/restore (FireSpreadMethod sibling pattern!)
local recoilMethod=function()end
local shakeMethod=function()end
local customComp={
    FireRecoilMethod=recoilMethod,
    FireShakeMethod=shakeMethod,
    EnableSpringGunKick=true,
    bEnableCameraShake=true,
    RecoilShakeScale=1.5,
    GetClass=function()return{GetName=function()return'CustomRecoilShakeComp'end}end,
}
e.ActorComponent={StaticClass=function()return'UCLASS_COMP'end}
local origComps=e.weapon.GetComponentsByClass
e.weapon.GetComponentsByClass=function()return{customComp}end
w.nativeWeapon=nil; w.nativeAt=0
cfg.no_recoil=true; cfg.anti_shake=true
w:update(app.snapshot,cfg,.016)
assert(customComp.FireRecoilMethod==nil,'FireRecoilMethod nulled on dynamic recoil comp')
assert(customComp.FireShakeMethod==nil,'FireShakeMethod nulled on dynamic shake comp')
assert(customComp.EnableSpringGunKick==false and customComp.bEnableCameraShake==false and customComp.RecoilShakeScale==0,
    'direct scalar flags enforced per frame')
assert(w.recoilEffective==true,'recoilEffective true when direct/method applied')

-- 3. Disable restores original *Method pointers and scalar fields cleanly
cfg.no_recoil=false; cfg.anti_shake=false
w:update(app.snapshot,cfg,.016)
assert(customComp.FireRecoilMethod==recoilMethod,'FireRecoilMethod restored')
assert(customComp.FireShakeMethod==shakeMethod,'FireShakeMethod restored')
assert(customComp.EnableSpringGunKick==true and customComp.bEnableCameraShake==true and customComp.RecoilShakeScale==1.5,
    'direct scalar fields restored')
assert(w.recoilEffective==false,'recoilEffective cleared on disable')

-- 4. SetFireRecoilVerticalScale fallback (without Simple suffix) works
local plainScale={
    val=2.0,
    GetFireRecoilVerticalScale=function(self)return self.val end,
    SetFireRecoilVerticalScale=function(self,v)self.val=v;return true end,
    GetClass=function()return{GetName=function()return'PlainRecoilComp'end}end,
}
e.weapon.GetComponentsByClass=function()return{plainScale}end
w.nativeWeapon=nil; w.nativeAt=0
cfg.no_recoil=true
w:update(app.snapshot,cfg,.016)
assert(plainScale.val==0,'SetFireRecoilVerticalScale fallback zeroed scale')
cfg.no_recoil=false
w:update(app.snapshot,cfg,.016)
assert(plainScale.val==2.0,'SetFireRecoilVerticalScale fallback restored original value')

e.weapon.GetComponentsByClass=origComps
app:stop()
print('Weapons native PASS')
