#include "observer.h"

#include <stdio.h>

static inline
char const * restrict stringify(return_t const ret_code) {
	switch (ret_code) {
		case SUCCESS:
			return "DEBUG";
		case NOEFFECT:
			return "INFO";
		case NONFATAL:
			return "WARNING";
		case FATAL:
			return "ERROR";
	}
	return "";
}


void observer_log(observer_t * const o, return_t const alert_level, char const * const restrict fmt, ...) {
	if (alert_level >= o->alert_level) {
		printf("[%s] %s: ", o->tag, stringify(alert_level));
		va_list args;
		va_start(args, fmt);
			vprintf(fmt, args);
		va_end(args);
		printf("\n");
	}

	if (o->status < alert_level) o->status = alert_level;
}


observer_t observer_create(char const * const restrict tag, return_t const alert_level) {
	return (observer_t) {
		.tag         = tag,
		.status      = SUCCESS,
		.alert_level = alert_level,
	};
}


observer_t observer_clone(observer_t const * const restrict o) {
	return (observer_t) {
		.tag         = o->tag,
		.status      = SUCCESS,
		.alert_level = o->alert_level,
	};
}
