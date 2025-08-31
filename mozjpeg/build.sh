#!/bin/bash
REPOSITORY="andreromano"

APP_NAME="mozjpeg"
APP_VERSION="v4.1.1"

TEST_COMMAND="cjpeg data/test.jpg"

# Build image
docker build --no-cache \
    --build-arg "MOZJPEG_VERSION=${APP_VERSION}" \
    -t "${REPOSITORY}/${APP_NAME}:${APP_VERSION}" \
    -t "${REPOSITORY}/${APP_NAME}:latest" \
    . &&\
docker run --rm -it \
    -v ./data:/app/data \
    "${REPOSITORY}/${APP_NAME}:${APP_VERSION}" \
    $TEST_COMMAND > /dev/null &&\
docker login -u ${REPOSITORY} &&\
docker push --all-tags "${REPOSITORY}/${APP_NAME}"

EXIT_CODE=$?
echo "Exit code: ${EXIT_CODE}"
exit $EXIT_CODE