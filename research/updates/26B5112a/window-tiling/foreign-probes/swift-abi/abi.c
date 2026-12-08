#include <stdint.h>
typedef void * __attribute__((swiftcall)) (*Getter)(void);
typedef void __attribute__((swiftcall)) (*Init)(void * __attribute__((swift_indirect_result)), const void *, const void *);
typedef void __attribute__((swiftcall)) (*Tile)(const void *, void * __attribute__((swift_context)), void ** __attribute__((swift_error_result)));
void *acquire(Getter g) { return g(); }
void construct(Init f,const void *t,const void *p,void *o) { f(o,t,p); }
void invoke(Tile f,const void *r,void *s,void **e) { f(r,s,e); }
