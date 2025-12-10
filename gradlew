#!/usr/bin/env sh

# Gradle startup script for Unix

APP_NAME="Gradle"
APP_HOME="$(cd "$(dirname "$0")" && pwd)"

exec "$APP_HOME/gradle/wrapper/gradle-wrapper.jar" "$@"
