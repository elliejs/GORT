# Programming Guidelines for GORT

- Macros are `ALL_CAPS`
- all variables, functions, etc are `lowercase_snake_case`
- types end in `_t`, structs end in `_s`, unions end in `_u`, and enums end in `_e`
- practice const correctness!
- Tabs Are Tabs.
- const belongs to the right of the part of the type it specifies. This makes reading consts uniform and easy
- UNIX line-endings



## Whitespace Guidelines

Beauty guides understanding. You may break whitespace guidelines at any time, that's one of the good parts of C, but you should have a good reason.


### Spaces belong on both sides of a pointer `*`.

[ssh/server.h](ssh/server.h)
```
ssh_server_t * server;
```

[aa_tree/aa_tree.h](aa_tree/aa_tree.h)
```
void * const * match;
```


### `typedef` `static`, `extern`, `inline`, `volatile` all get their own line, but share a line if used together

This keeps the result type of functions on the left column, as well as the core type of any newly defined `struct`, `union` or `enum`. The result type name from a typedef also gets its own line, unless it's a function pointer typedef. This is because function pointers don't end in the type name, so there's no ability to separate the type name from the implementation.

[`core/return.h`](core/return.h)
```
typedef
enum return_e {
	SUCCESS  =   00  ,
	NOEFFECT = 1 << 0,
	NONFATAL = 1 << 1,
	FATAL    = 1 << 2,
}
return_t;
```

This increases readiblity by visually separating the newly created type name which will be used other places from the body of the implementation.

Example: Two keywords sharing a line. Since they both describe storage types, they belong grouped together.

[core/thread.c](core/thread.c)
```
extern inline
int SEM_POST(int S, unsigned short N);
```


Example: function pointer

[aa_tree/aa_tree.h](aa_tree/aa_tree.h)
```
typedef
compare_t (* comparator_t) (void * a, void * b);
```

There's no way to visually break out the core `comparator_t` type name, so no newlines are required anywhere.


### Include ordering

Included headers should be ordered from more specific to less specific. Additionally:

- One newline between local includes and system includes
- UNIX includes ordered alphabetically

[core/observer.h](core/observer.h)
```
#include "return.h"

#include <stdarg.h>
```




##  Control Structure Formatting

- Opening braces do not deserve their own lines, but ending braces do, if terminating a control structure completely
- Parentheses deserve spaces around them, but not inside

[ssh/server.c](ssh/server.c)
```
if (client->session) {
	ssh_free(client->session);
	client->session = NULL;
}
```

[ssh/server.c](ssh/server.c)
```
	do {
		if (ssh_event_dopoll(client->event, -1) == SSH_ERROR) {
			o->log(o, FATAL, "[ssh_server - Client %u]: %s", client->id, ssh_get_error(client->session));
			o->log(o, SUCCESS, "C");
			return;
		}
	} while (
		(ssh_channel_is_open(client->channel) || client->pre_channel)
		&& !client->please_kill
		&& (client->authenticated || client->auth_attempts < MAX_AUTH_ATTEMPTS)
	);
```



## Reusable Class Concepts

When naming class functions, use the format `[class]_[functionality]`.

Commonly reused functionalities:
- create / destroy
- import / export

DO NOT use synonyms if at all avoidable.



## Namespace Pollution

Is generally overthought. If writing a new functionality, it's not always necessary to use a class_name prefix. Use your best judgement. Example: [`delta_E`](colors/oklab.h) only ever means "distance between two colors". However, `rebase` is a common verb, so prefixing with [`aa_tree_rebase`](aa_tree/aa_tree.h) is prudent.



## Breaking Changes

Can happen at any time. This is a bespoke library, not a released product. Don't hesitate to break existing functionality completely in favor of a new idea or standard.



## Include Guards

Should be of the format:

```
#ifndef [LIBRARY]_[MODULE]_H
#define [LIBRARY]_[MODULE]_H

// one separating whitespace line
// code
// one separating whitespace line

#endif  /* end of include guard: [LIBRARY]_[MODULE]_H */
```

eg:

[core.h](core.h)
```
#ifndef GORT_CORE_H
#define GORT_CORE_H

#include "core/return.h"
#include "core/observer.h"
#include "core/thread.h"
#include "core/types.h"

#endif /* end of include guard: GORT_CORE_H */
```



## Documentation

- `##` headers use Title Case
- Three newlines before a `##` header
- `###` headers use Sentence case
- Two newlines before a `###` header
- Cite the header or source file of a code example on the line directly preceding it, unless reduntant
- Always use blocks, not inline, code snippets when citing source
- Bullet points need not end in periods
- Every module deserves a README. These should document every public facing function
