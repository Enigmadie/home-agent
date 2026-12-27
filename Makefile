.PHONY: install dev build start typecheck check db-generate db-migrate sync-notes clean

HOMELAB_NOTES_SOURCE ?= $(HOME)/_dev/wiki/Projects/Homelab
PI_NOTES_PROJECTS_DIR ?= /home/godo/notes/homelab-vault/Projects

install:
	npm install

dev:
	npm run dev

build:
	npm run build

start:
	npm start

typecheck:
	npm run typecheck

check: typecheck build

db-generate:
	npm run db:generate

db-migrate:
	npm run db:migrate

sync-notes:
	@test -n "$(PI_NOTES_REMOTE)" || (printf 'Set PI_NOTES_REMOTE, for example: make sync-notes PI_NOTES_REMOTE=user@host\n' >&2; exit 1)
	@test -s "$(HOMELAB_NOTES_SOURCE)/Overview.md" && test ! -L "$(HOMELAB_NOTES_SOURCE)/Overview.md"
	ssh "$(PI_NOTES_REMOTE)" "umask 077; mkdir -p '$(PI_NOTES_PROJECTS_DIR)/Homelab'"
	rsync -tz --checksum --itemize-changes \
		"$(HOMELAB_NOTES_SOURCE)/Overview.md" \
		"$(PI_NOTES_REMOTE):$(PI_NOTES_PROJECTS_DIR)/Homelab/"

clean:
	rm -rf dist
