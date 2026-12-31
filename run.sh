#!/bin/bash

# Run podman with the chosen tag and other options
exec podman run -it --rm \
	"--mount=type=bind,src=/u/wk/lwust/Repositories/agent-containers/home,dst=/home,relabel=private" \
	"--mount=type=bind,src=/u/wk/lwust/Repositories/agent-containers/tmp,dst=/tmp,relabel=private" \
	--read-only=false \
	--security-opt=no-new-privileges \
	--userns=host \
	--network=host \
	--env-file=$HOME/.config/api-keys.env \
	--env VISUAL=vim \
	--workdir /home/agent/workspace/ess-autodocs \
	localhost/open-code:latest
