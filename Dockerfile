FROM nvidia/cuda:12.8.1-runtime-ubuntu22.04

ARG BLENDER_SERIES=5.2
ARG BLENDER_VERSION=5.2.6
ENV DEBIAN_FRONTEND=noninteractive \
    BLENDER_BIN=/opt/blender/blender \
    PATH="/opt/blender:${PATH}"

RUN apt-get update -qq \
    && apt-get install -y -qq --no-install-recommends \
        ca-certificates curl xz-utils ffmpeg python3 openssh-server \
        libxrender1 libxi6 libxxf86vm1 libxfixes3 libxkbcommon0 libsm6 libgl1 libegl1 \
    && rm -rf /var/lib/apt/lists/* \
    && mkdir -p /opt/blender \
    && curl -fSL --retry 3 "https://download.blender.org/release/Blender${BLENDER_SERIES}/blender-${BLENDER_VERSION}-linux-x64.tar.xz" -o /tmp/blender.tar.xz \
    && tar -xf /tmp/blender.tar.xz --strip-components=1 -C /opt/blender \
    && rm -f /tmp/blender.tar.xz \
    && /opt/blender/blender --version

WORKDIR /workspace
