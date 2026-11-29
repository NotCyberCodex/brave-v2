FROM linuxserver/brave:1.99.57-ls146

# Upstream starts Xvfb with a 15360x8640 screen, which pins ~600 MB for the
# framebuffer alone and OOM-kills the desktop on Railway's 512 MB Trial plan.
# 4K is plenty; Selkies still resizes the desktop to the browser window.
ENV MAX_RES=3840x2160 \
    QUAD_PROFILE=true \
    PIXELFLUX_WAYLAND=false

# Install window management and geometry utilities for 2x2 quad profile layout
RUN apt-get update && \
    apt-get install -y --no-install-recommends wmctrl xdotool x11-utils && \
    apt-get clean && \
    rm -rf /var/lib/apt/lists/* /var/tmp/* /tmp/*

# ponytail: one custom-init script adds an unauthenticated /healthcheck
# location for Railway's healthcheck prober; quad-profiles initializes 4 profiles;
# drop-file-cache keeps memory usage down.
COPY root/ /
RUN chmod +x /railway-gate.sh \
             /custom-cont-init.d/* \
             /custom-services.d/* \
             /usr/local/bin/* \
             /usr/bin/wrapped-brave \
             /defaults/autostart*

# Free plan (0.5 GB): serve a "needs 1 GB" page instead of starting the desktop (see railway-gate.sh).
# There the browser opens but every real page is OOM-killed ("Error code 9") while the deploy looks healthy.
ENTRYPOINT ["/railway-gate.sh"]
