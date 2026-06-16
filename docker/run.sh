#!/usr/bin/env bash

IMAGE="${IMAGE:-rvizweb}"

docker run -it --privileged --rm --network="host" "${IMAGE}"
