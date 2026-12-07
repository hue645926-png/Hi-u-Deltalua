struct lua_State;
__attribute__((noreturn)) void nvh_lua_throw(struct lua_State *L);
#define LUAI_THROW(L,c) nvh_lua_throw(L)
#define LUAI_TRY(L,c,a) a
#define luai_jmpbuf int

#define l_signalT int
