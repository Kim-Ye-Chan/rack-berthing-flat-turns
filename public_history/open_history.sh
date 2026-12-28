#!/bin/bash
# Rebuilds a bare repository from history.pack; git recomputes every hash while indexing.
set -e; cd "$(dirname "$0")"; git init -q --bare history.git
git -C history.git index-pack --stdin < history.pack > /dev/null
git -C history.git update-ref refs/heads/master 519fd7719613a1a0f5702679faf0057e7dab4b62
git -C history.git symbolic-ref HEAD refs/heads/master
[ "$(git -C history.git rev-list --count master)" = 32 ] && echo "OK: 32 commits"
