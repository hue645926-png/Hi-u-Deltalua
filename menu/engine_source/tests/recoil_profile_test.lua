package.path='./?.lua;'..package.path
local e=dofile('tests/game_fixture.lua')()
local app=require('nvhmod.app').new(e,{})
app:start()
assert(e.waitReady(app),app.lastError)

local RecoilProfile=require('nvhmod.features.recoil_profile')
local rp=RecoilProfile.new(app.engine)
local attrs={}
e.WeaponHelperTool={
    GetWeaponDataAttribute=function(struct,desc) return attrs[desc.tag] end,
    GetWeaponAttributeConfig=function(id) return attrs['cfg_'..tostring(id)] end,
}
e.package={loaded={WeaponHelperTool=e.WeaponHelperTool}}
local function makeWeapon(id,parts,tag)
    return {
        GetWeaponID=function() return id end,
        WeaponDesc={tag=tag,GetPartIds=function() return parts end},
    }
end
attrs.low={RecoilControl=20,WeaponStability=15}
attrs.high={RecoilControl=85,WeaponStability=80}
attrs.cfg_2002={RecoilControl=40,WeaponStability=40}

local cfg={aim_recoil=true,aim_recoil_strength=100,aim_recoil_degrees=1.5}
local snap1={weapon=makeWeapon(1001,{301,302},'low'),weaponId=1001}
local pLow,yLow,stLow=rp:compute(snap1,cfg,true,true,30,.05,0,0)
assert(pLow>0.4 and rp.partCount==2 and rp.control==20, 'low control weapon baseline: '..tostring(stLow))

-- Same weapon, upgraded attachments -> distinct profile key & lower compensation!
local snap2={weapon=makeWeapon(1001,{301,302,303,304},'high'),weaponId=1001}
local pHigh,_,stHigh=rp:compute(snap2,cfg,true,true,30,.05,0,0)
assert(rp.currentKey~='1001|301,302' and rp.partCount==4 and pHigh<pLow, 'high control attachments reduce recoil: '..tostring(stHigh))

-- Hipfire vs ADS scaling
local pHip=rp:compute(snap2,cfg,true,false,29,.05,0,0)
assert(pHip>pHigh and rp.shotIndex==2, 'hipfire scales higher than ADS and shotIndex increments on ammo drop')

-- Reload resets shotIndex
rp:compute(snap2,cfg,true,true,30,.05,0,0)
assert(rp.shotIndex==0, 'reload resets shotIndex')

-- Fallback to GetWeaponAttributeConfig when GetWeaponDataAttribute unavailable
local snapCfg={weapon={GetWeaponID=function() return 2002 end},weaponId=2002}
local pCfg=rp:compute(snapCfg,cfg,true,true,25,.05,0,0)
assert(pCfg>0 and rp.attrSource=='base_cfg', 'fallback to base config')

-- Closed-loop auto-calibration learns upward kick and horizontal drift
local pBefore=rp:compute(snap1,cfg,true,true,30,.05,0,0)
rp:recordApplied(rp.currentKey,0,0)
rp:compute(snap1,cfg,true,true,29,.05,0.6,0.12)
rp:recordApplied(rp.currentKey,0,0)
local pAfter,yAfter=rp:compute(snap1,cfg,true,true,28,.05,0.7,0.14)
assert(rp.profiles[rp.currentKey].samples==2, 'closed-loop records 2 samples')
assert(pAfter>pBefore and yAfter>0, 'closed-loop adapts pitch and yaw compensation')

-- Spike rejection (>3.5 deg flick does not corrupt learned profile)
local learnedBefore=rp.profiles[rp.currentKey].learnedPitch
rp:recordApplied(rp.currentKey,0,0)
rp:compute(snap1,cfg,true,true,27,.05,12.0,9.0)
assert(rp.profiles[rp.currentKey].learnedPitch==learnedBefore, 'flick spike rejected')

-- Aim:recoilOffset runs when no_recoil=true if weapons.recoilEffective is false, pauses only when true
local aim=app.aim
aim.weapons={recoilEffective=false}
aim.firing=true; aim.aiming=true; aim.fireSource='native'
local s=app.config.values
s.aim_recoil=true; s.aim_recoil_auto=true; s.no_recoil=true; s.aim_recoil_strength=100; s.aim_recoil_degrees=1.5
local cp,cy=aim:recoilOffset(s,snap1,.05,0,0)
assert(cp>0 and type(cy)=='number', 'auto recoil compensates when native no_recoil is ineffective')
aim.weapons.recoilEffective=true
local cp2,cy2=aim:recoilOffset(s,snap1,.05,0,0)
assert(cp2==0 and cy2==0, 'auto recoil pauses when native no_recoil actually zeroed scale')

-- Weapons: short WeaponRecoilTable path prioritized and current weapon row hit first
local tableHit=nil
local origGameTable=app.engine.gameTable
app.engine.gameTable=function(self,path)
    if path=='WeaponRecoilTable' then
        tableHit={ ['9999']={RecoilPitch=12.5,RecoilYaw=3.2} }
        return tableHit
    end
    return nil
end
local updated=app.weapons:applyTable('no_recoil',{paths={'WeaponBase/WeaponRecoilTable','WeaponRecoilTable'},fields={RecoilPitch=0,RecoilYaw=0}},9999)
app.engine.gameTable=origGameTable
assert(updated>=2 and tableHit['9999'].RecoilPitch==0 and tableHit['9999'].RecoilYaw==0,'short WeaponRecoilTable path patched')

app:stop()
print('Recoil profile PASS')
