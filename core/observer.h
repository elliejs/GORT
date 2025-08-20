#ifndef GORT_OBSERVER_H
#define GORT_OBSERVER_H

#include "return.h"

#include <stdarg.h>

typedef
struct observer_s {
	char const * tag;
	return_t status;
	return_t const alert_level;
}
observer_t;

void       observer_log(struct observer_s * const o, return_t const alert_level, char const * const fmt, ...);
observer_t observer_create(char const * const tag, return_t const alert_level);
observer_t observer_clone(observer_t const * const o);

#endif /* end of include guard: GORT_OBSERVER_H */

