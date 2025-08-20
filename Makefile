LIBRARY_PATH = /usr/local/lib
INCLUDE_PATH = /usr/local/include

C_DEBUG = -g -v -D GORT_DEBUG
C_OPT = -O3 -ffast-math
C_FLAGS := -Wall -I${INCLUDE_PATH}

AR_FLAGS = rcs

OBJECT_FLAGS = -c -fPIC
SHLIB_FLAGS = -shared -L${LIBRARY_PATH} -lssh -lm -lpthread

NAME=libgort

CC = gcc
AR = ar


.PHONY: all header-only install debug-install clean deinstall objects

all: library

header-only:
	mkdir -p ${INCLUDE_PATH}/${NAME}
	find * -type f -name "*.h" | xargs -I% dirname % | sort | uniq | xargs -I% mkdir -p "${INCLUDE_PATH}/${NAME}/%"
	find * -type f -name "*.h" | xargs -I% cp "%" "${INCLUDE_PATH}/${NAME}/%"

# --- OPTIMIZED
objects:
	find . -type f -name '*.c' | xargs ${CC} ${C_FLAGS} ${C_OPT} ${OBJECT_FLAGS}

library: objects
	find . -type f -name '*.o' | xargs ${CC} ${C_FLAGS} ${C_OPT} ${SHLIB_FLAGS} -o ${NAME}.so
	find . -type f -name '*.o' | xargs ${AR} ${AR_FLAGS} ${NAME}.a

install: library header-only
	cp ${NAME}.so ${LIBRARY_PATH}
	cp ${NAME}.a  ${LIBRARY_PATH}

# --- DEBUG
debug-objects:
	find . -type f -name '*.c' | xargs ${CC} ${C_FLAGS} ${C_DEBUG} ${OBJECT_FLAGS}

debug-library: debug-objects
	find . -type f -name '*.o' | xargs ${CC} ${C_FLAGS} ${C_DEBUG} ${SHLIB_FLAGS} -o ${NAME}.so

debug-install: debug-library header-only
	cp ${NAME}.so ${LIBRARY_PATH}



clean:
	rm -f *.o *.a *.so

deinstall: clean
	rm -f ${LIBRARY_PATH}/${NAME}.so
	rm -rf ${INCLUDE_PATH}/${NAME}
