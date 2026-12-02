#!/usr/bin/env bash
# Netlify ignore command. Exit 0 = skip the build, exit 1 = build.

# Deploy previews and branch deploys: always build.
[ "$CONTEXT" != "production" ] && exit 1

# Started by a build hook (the hourly GitHub Action): build.
[ -n "$INCOMING_HOOK_TITLE" ] && exit 1

# The pushed commit asks to deploy now: build.
if git log -1 --format=%B "$COMMIT_REF" | grep -qiF "[deploy]"; then
  exit 1
fi

# Any other push (e.g. Sveltia): skip. The hourly Action will deploy it.
exit 0
