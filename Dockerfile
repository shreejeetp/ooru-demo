# syntax=docker/dockerfile:1
#
# Builds the Ooru web app and serves it with nginx.
#   docker compose up --build     → http://localhost:3000
#
# Flutter is installed from its git tag because the project needs
# Flutter >= 3.47 (package:material_ui), newer than the public Flutter images.

ARG FLUTTER_VERSION=3.50.1

# ---------------------------------------------------------------------------
# 1. Build
# ---------------------------------------------------------------------------
FROM debian:bookworm-slim AS build

ARG FLUTTER_VERSION
# mock = demo with the simulated backend; real = Real* stubs (not implemented yet)
ARG BACKEND=mock
# Keep the answer-simulator switch and Settings → Debug in the release build.
ARG DEMO_TOOLS=true

RUN apt-get update \
 && apt-get install -y --no-install-recommends ca-certificates curl git unzip xz-utils \
 && rm -rf /var/lib/apt/lists/*

RUN git clone --depth 1 --branch "${FLUTTER_VERSION}" https://github.com/flutter/flutter.git /opt/flutter
ENV PATH="/opt/flutter/bin:/opt/flutter/bin/cache/dart-sdk/bin:${PATH}" \
    PUB_CACHE=/opt/pub-cache \
    FLUTTER_SUPPRESS_ANALYTICS=true
RUN flutter config --no-analytics --enable-web >/dev/null \
 && flutter precache --web

WORKDIR /app

# Dependencies first so they're cached between code changes.
COPY pubspec.yaml pubspec.lock ./
RUN flutter pub get

COPY . .
# Generated *.freezed.dart / *.g.dart files are committed, so no build_runner.
RUN flutter build web --release --no-wasm-dry-run \
      --dart-define=BACKEND="${BACKEND}" \
      --dart-define=DEMO_TOOLS="${DEMO_TOOLS}"

# ---------------------------------------------------------------------------
# 2. Serve
# ---------------------------------------------------------------------------
FROM nginx:1.27-alpine

COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/build/web /usr/share/nginx/html

EXPOSE 3000
HEALTHCHECK --interval=30s --timeout=3s --retries=3 \
  CMD wget -q -O /dev/null http://127.0.0.1:3000/ || exit 1
