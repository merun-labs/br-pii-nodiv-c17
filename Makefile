CC ?= cc
CFLAGS ?= -O2 -std=c17 -Wall -Wextra

all: pii_scanner

pii_scanner: pii_scanner.c
	$(CC) $(CFLAGS) pii_scanner.c -o pii_scanner

test: pii_scanner
	./pii_scanner

clean:
	rm -f pii_scanner pii_scanner.exe pii_scanner.obj

.PHONY: all test clean
