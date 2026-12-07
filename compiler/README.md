# Lua source compiler

The private compiler is Lua 5.3.6 built as a static WASI WebAssembly module. `luaL_loadbufferx(..., "t")` parses source; `lua_dump(..., strip=1)` emits bytecode. Uploaded Lua is never executed on the server. The conversion in src/compiler/codec.mjs maps stock opcode order to the game's custom order, keeps 64-bit integers/doubles, emits 32-bit size_t and removes debug records. Independent tests compare it with the native Lua compiler.

Each compile uses a fresh WASM instance, a 64 MiB Lua allocator and 8 MiB dump cap. Only compiler entry points are exported. No filesystem, network or OS libraries are opened. The minimal WASI imports return errors for file access. Parser failures use a custom error trap with a bounded copied message; they are caught in JavaScript and recorded as failed versions. There is no WebAssembly dynamic compilation in production: Cloudflare imports the compiled module statically.

`lua53/` contains the upstream Lua 5.3.6 C/header source and its MIT license in lua.h. The local ldo.c setjmp include is guarded because errors use the compile-only trap. `trap.h`, compile.c and build.py document the changes and build inputs. WASI SDK 34 is used; the developer SDK is not included in the owner ZIP.

To rebuild the server compiler:

```
python3 compiler/build.py --sdk /path/to/wasi-sdk-34.0-x86_64-linux
```

The deployed MenuCompiler Durable Object supplies a separate compilation CPU budget; the main Worker authenticates the owner before forwarding uploads. Source and artifacts are saved in private D1 rows split into chunks. Client downloads concatenate stored base64 chunks without re-decoding the whole binary in the front Worker. A base64 envelope is transport encoding, not encryption.
