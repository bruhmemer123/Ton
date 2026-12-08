CC=gcc
CFLAGS = -Wall -Wextra -pedantic -std=c99 -g
PREFIX = $(HOME)/.local

ton: ton.c
	$(CC) ton.c -o ton $(CFLAGS)

install: ton
	mkdir -p $(PREFIX)/bin
	cp ton $(PREFIX)/bin/ton

uninstall:
	rm -f $(PREFIX)/bin/ton

clean:
	rm -f ton
