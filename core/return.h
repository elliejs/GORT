#ifndef GORT_RETURN_H
#define GORT_RETURN_H

typedef
enum return_e {
	SUCCESS  =   00  ,
	NOEFFECT = 1 << 0,
	NONFATAL = 1 << 1,
	FATAL    = ~ 00  ,
}
return_t;

#endif /* end of include guard: GORT_RETURN_H */
