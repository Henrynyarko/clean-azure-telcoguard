#!/bin/bash

set -e

IMAGE_NAME="ghcr.io/${GITHUB_REPOSITORY}:${GIT_COMMIT}"

echo "📦 Building Docker image: $IMAGE_NAME"
docker build -t "$IMAGE_NAME" .

echo "📤 Pushing Docker image to GHCR"
echo "${GITHUB_TOKEN}" | docker login ghcr.io -u "${GITHUB_USERNAME}" --password-stdin
docker push "$IMAGE_NAME"
