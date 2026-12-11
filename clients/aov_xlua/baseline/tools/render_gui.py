#!/usr/bin/env python3
"""Reconstruct the original VM36 Concat result with explicit test arguments."""
from pathlib import Path
import sys
ROOT=Path(__file__).resolve().parents[1]
sys.path.insert(0,str(ROOT/'tools'));sys.path.insert(0,str(ROOT/'reading'))
from ifix_source import assemble_module
from recovered_algorithms import escape_lua_string

def render(message='',key='',delay_ms=0):
 patch,_=assemble_module(ROOT/'source/IFix/HeroSkin_4');s=patch['strings']
 return(s[122]+escape_lua_string(key)+s[123]+(s[124]if message else s[125])+s[126]+escape_lua_string(message)+s[127]+(s[128]if message else s[129])+s[130]+(s[131]if delay_ms<=0 else s[132]+str(delay_ms)+s[133]))

if __name__=='__main__':
 out=ROOT/'build/original-login-gui.lua';out.parent.mkdir(exist_ok=True);out.write_text(render());print(out)
