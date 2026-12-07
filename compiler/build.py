from pathlib import Path
import argparse,subprocess
p=argparse.ArgumentParser();p.add_argument('--sdk',type=Path,required=True);a=p.parse_args();root=Path(__file__).resolve().parents[1];sdk=a.sdk.resolve();src=root/'compiler/lua53'
files='lapi lcode lctype ldebug ldo ldump lfunc lgc llex lmem lobject lopcodes lparser lstate lstring ltable ltm lundump lvm lzio lauxlib'.split()
cmd=[str(sdk/'bin/clang'),'--sysroot='+str(sdk/'share/wasi-sysroot'),'--target=wasm32-wasip1','-O2','-include',str(root/'compiler/trap.h'),'-I'+str(src),str(root/'compiler/compile.c'),*[str(src/(f+'.c'))for f in files],'-lm','-Wl,--no-entry',*['-Wl,--export='+f for f in ['malloc','free','nvh_compile','nvh_output','nvh_output_size','nvh_error']],'-Wl,-z,stack-size=2097152','-Wl,--max-memory=134217728','-o',str(root/'src/compiler/lua53.wasm')]
subprocess.run(cmd,check=True)
