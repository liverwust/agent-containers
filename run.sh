#!/bin/bash

# Run podman with the chosen tag and other options
exec podman run -it --rm \
	"--mount=type=bind,src=/u/wk/lwust/Repositories/agent-containers/home,dst=/home,relabel=private" \
	--read-only=false \
	--security-opt=no-new-privileges \
	--userns=host \
	localhost/open-code:latest
