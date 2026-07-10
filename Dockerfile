FROM archlinux:base

RUN pacman -Syu --noconfirm --needed \
        pipewire-jack \
        sc3-plugins \
        supercollider \
    && pacman -Scc --noconfirm

WORKDIR /workspace

ENV HOME=/tmp/supercollider-home \
    QT_QPA_PLATFORM=offscreen \
    XDG_RUNTIME_DIR=/run/user/1000

RUN mkdir -p /tmp/supercollider-home /run/user/1000 \
    && chmod 1777 /tmp/supercollider-home /run/user/1000

CMD ["sclang", "scripts/audio-test.scd"]
