PREFIX ?= /usr
DESTDIR ?=

install:
	install -Dm644 config/phoc.ini $(DESTDIR)/etc/phosh/phoc.ini
	install -Dm644 config/90_google-oriole.gschema.override \
		$(DESTDIR)$(PREFIX)/share/glib-2.0/schemas/90_google-oriole.gschema.override

check:
	@test -s config/phoc.ini && test -s config/90_google-oriole.gschema.override

.PHONY: install check
