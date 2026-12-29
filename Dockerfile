FROM debian:bookworm

ARG miniserve_VERSION
ARG BUILD_VERSION
ARG FULL_VERSION
ARG ARCH
ARG MINISERVE_ASSET
ARG MINISERVE_DEPENDS

RUN mkdir -p /output/DEBIAN /output/usr/bin /output/usr/share/doc/miniserve

# Same file layout as Debian's own miniserve package
COPY ${MINISERVE_ASSET} /output/usr/bin/miniserve

# Upstream's systemd template unit (miniserve@<path>.service), as Debian ships
# it: nothing is enabled or started on install.
COPY common/miniserve@.service /output/usr/lib/systemd/system/miniserve@.service

COPY common/miniserve.1 /output/usr/share/man/man1/miniserve.1
RUN gzip -9n /output/usr/share/man/man1/miniserve.1
COPY common/completion.bash /output/usr/share/bash-completion/completions/miniserve
COPY common/completion.zsh /output/usr/share/zsh/vendor-completions/_miniserve
COPY common/completion.fish /output/usr/share/fish/vendor_completions.d/miniserve.fish

COPY output/DEBIAN/control /output/DEBIAN/
COPY output/DEBIAN/postinst /output/DEBIAN/postinst
COPY output/copyright /output/usr/share/doc/miniserve/
COPY output/changelog.Debian /output/usr/share/doc/miniserve/
COPY common/CHANGELOG.md /output/usr/share/doc/miniserve/changelog

RUN sed -i "s/FULL_VERSION/$FULL_VERSION/" /output/usr/share/doc/miniserve/changelog.Debian
RUN gzip -9n /output/usr/share/doc/miniserve/changelog.Debian /output/usr/share/doc/miniserve/changelog
RUN sed -i "s/miniserve_VERSION/$miniserve_VERSION/" /output/DEBIAN/control
RUN sed -i "s/BUILD_VERSION/$BUILD_VERSION/" /output/DEBIAN/control
RUN sed -i "s/SUPPORTED_ARCHITECTURES/$ARCH/" /output/DEBIAN/control
RUN sed -i "s/MINISERVE_DEPENDS/$MINISERVE_DEPENDS/" /output/DEBIAN/control
# A static binary has no dependencies: never leave an empty Depends field
RUN sed -i '/^Depends:[[:space:]]*$/d' /output/DEBIAN/control

# Normalise modes: COPY keeps the build host's (a 002 umask makes files group-writable)
RUN chmod -R u=rwX,go=rX /output && chmod 755 /output/usr/bin/miniserve /output/DEBIAN/postinst

RUN dpkg-deb -Zxz --build /output /miniserve_${FULL_VERSION}.deb
