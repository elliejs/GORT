# GORT_CORE

- [observer.h](observer.h)
- [return.h](return.h)
- [thread.h](thread.h)
- [types.h](types.h)



## Observer

[observer.h](observer.h)

The observer is a logging tool. After it is constructed with a name and alerting level, the observer will provide log messages for anything it passes through that triggers the severity of its set alerting level, letting the user know which component triggered the downstream error, via the passed in tag.

```
observer_t observer_create(char const * const tag, return_t const alert_level);
```

Logging to the observer is reminiscent of a `printf` call, with a few additional preceding arguments

```
void       observer_log(struct observer_s * const o, return_t const alert_level, char const * const fmt, ...);
```

Cloning is supported, but not described.

```
observer_t observer_clone(observer_t const * const o);
```



## Return

[return.h](return.h)

Return codifies common GORT specific return values as enums. This enhances readibility at little to no cost.

```
typedef
enum return_e {
	SUCCESS  =   00  ,
	NOEFFECT = 1 << 0,
	NONFATAL = 1 << 1,
	FATAL    = ~ 00  ,
}
return_t;
```



## Thread

[thread.c](thread.c)

GORT wraps the UNIX pthread library to abstract a little bit of boiler-plate. Threading is also notoriously difficult to properly wrangle, so in debug builds, all return codes are checked and errors logged if possible. It's worth noting this was built before the observer logger model and does not make use of it. This is considered fine since it's such a low-level abstraction, it shouldn't bear the burden of the library layer.

Thread is an inline function library, so the C source and H header file are playing inverted roles.

Functions not documented here because they cover many components of the pthread library. Please see the source for more information.



## Types

[types.h](types.h)

The C library provides authoritative answers on which types should be used for a few arcane operations, but it's not worth polluting a good application with these idioms, so a few abstractions have been made with GORT's C Type Wrapper to ease readiblity at the application layer.

```
typedef size_t    uidx_t;
typedef ptrdiff_t sidx_t;
```

These types stand for unsigned index storage and signed index storage. A value of this type will always be able to index any array in absolute and relative terms, respectively.
