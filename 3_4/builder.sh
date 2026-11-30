#!/bin/sh

if [ "$#" -ne 2 ]; then
  echo "Usage: $0 <github-repository> <dockerhub-image>"
  exit 1
fi

GITHUB_REPO=$1
DOCKERHUB_IMAGE=$2

git clone "https://github.com/${GITHUB_REPO}.git"

REPO_NAME=$(basename "$GITHUB_REPO")

cd "$REPO_NAME" || exit 1

docker build -t "$DOCKERHUB_IMAGE" .

echo "$DOCKER_PWD" | docker login -u "$DOCKER_USER" --password-stdin

docker push "$DOCKERHUB_IMAGE"
