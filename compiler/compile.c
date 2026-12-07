#include <stdlib.h>
#include <stdint.h>
#include <string.h>
#include "lua.h"
#include "lauxlib.h"
static char message[4096];
static unsigned char *output;
static size_t used,capacity,budget;
__attribute__((noreturn)) void nvh_lua_throw(lua_State *L){
 size_t n=0;const char *s=lua_tolstring(L,-1,&n);if(!s)s="Không đủ bộ nhớ hoặc lỗi biên dịch Lua.";if(n==0)n=strlen(s);if(n>=sizeof(message))n=sizeof(message)-1;memcpy(message,s,n);message[n]=0;__builtin_trap();
}
static void *limited(void *ud,void *ptr,size_t old,size_t next){
 if(!ptr)old=0;if(!next){free(ptr);budget-=old;return NULL;}if(next>old&&budget+next-old>64*1024*1024)return NULL;void *p=realloc(ptr,next);if(p)budget=budget-old+next;return p;
}
static int writer(lua_State *L,const void *data,size_t size,void *ud){
 if(used+size>8*1024*1024)return 1;
 if(used+size>capacity){size_t n=(used+size)*2;void *p=realloc(output,n);if(!p)return 1;output=p;capacity=n;}
 memcpy(output+used,data,size);used+=size;return 0;
}
int nvh_compile(const char *source,size_t size){
 used=0;message[0]=0;budget=0;lua_State *L=lua_newstate(limited,NULL);if(!L){strcpy(message,"LUA_MEMORY_LIMIT");return 1;}
 int status=luaL_loadbufferx(L,source,size,"@menu.lua","t");if(status!=LUA_OK){const char*s=lua_tostring(L,-1);if(s){strncpy(message,s,sizeof(message)-1);message[sizeof(message)-1]=0;}lua_close(L);return 1;}
 status=lua_dump(L,writer,NULL,1);lua_close(L);return status;
}
uintptr_t nvh_output(void){return(uintptr_t)output;}
size_t nvh_output_size(void){return used;}
uintptr_t nvh_error(void){return(uintptr_t)message;}
