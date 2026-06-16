#!/usr/bin/env bash

IMAGE="${IMAGE:-rvizweb}"
DOCKERFILE="${DOCKERFILE:-Dockerfile}"
CONTEXT="${CONTEXT:-..}"

pushd "$( dirname "${BASH_SOURCE[0]}" )"
docker build -t "${IMAGE}" -f "${DOCKERFILE}" "$@" "${CONTEXT}"
popd
