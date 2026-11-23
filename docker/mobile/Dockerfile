FROM debian:trixie-slim

ARG USERNAME=dev
ARG USER_UID=1000
ARG USER_GID=1000
ARG FLUTTER_VERSION=3.47.0
ARG ANDROID_CMDLINE_BUILD=13114758
ARG ANDROID_PLATFORM=36
ARG ANDROID_BUILD_TOOLS=36.0.0

ENV ANDROID_HOME=/opt/android-sdk \
    FLUTTER_HOME=/opt/flutter

ENV PATH="${FLUTTER_HOME}/bin:${ANDROID_HOME}/cmdline-tools/latest/bin:${ANDROID_HOME}/platform-tools:${PATH}"

RUN apt-get update \
    && apt-get install -y --no-install-recommends ca-certificates curl git unzip xz-utils zip sudo openjdk-21-jdk-headless \
    && rm -rf /var/lib/apt/lists/* \
    && groupadd --gid ${USER_GID} ${USERNAME} \
    && useradd --uid ${USER_UID} --gid ${USER_GID} -m -s /bin/bash ${USERNAME} \
    && echo "${USERNAME} ALL=(root) NOPASSWD:ALL" > /etc/sudoers.d/${USERNAME} \
    && chmod 0440 /etc/sudoers.d/${USERNAME} \
    && mkdir -p ${ANDROID_HOME} ${FLUTTER_HOME} \
    && chown ${USERNAME}:${USERNAME} ${ANDROID_HOME} ${FLUTTER_HOME}

USER ${USERNAME}

RUN curl -fsSL -o /tmp/clt.zip https://dl.google.com/android/repository/commandlinetools-linux-${ANDROID_CMDLINE_BUILD}_latest.zip \
    && unzip -q /tmp/clt.zip -d /tmp/clt \
    && yes | /tmp/clt/cmdline-tools/bin/sdkmanager --sdk_root=${ANDROID_HOME} --licenses > /dev/null \
    && /tmp/clt/cmdline-tools/bin/sdkmanager --sdk_root=${ANDROID_HOME} \
        "cmdline-tools;latest" "platform-tools" \
        "platforms;android-${ANDROID_PLATFORM}" "build-tools;${ANDROID_BUILD_TOOLS}" \
    && rm -rf /tmp/clt /tmp/clt.zip

RUN curl -fsSL https://storage.googleapis.com/flutter_infra_release/releases/stable/linux/flutter_linux_${FLUTTER_VERSION}-stable.tar.xz \
    | tar -xJ --strip-components=1 -C ${FLUTTER_HOME} \
    && flutter config --no-analytics \
    && flutter config --no-enable-web --no-enable-linux-desktop \
    && dart --disable-analytics \
    && flutter precache --android \
    && yes | flutter doctor --android-licenses > /dev/null \
    && mkdir -p /home/${USERNAME}/.gradle /home/${USERNAME}/.pub-cache /home/${USERNAME}/.android
