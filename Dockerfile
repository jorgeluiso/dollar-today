FROM oven/bun:1.4.5-alpine

# Take Alpine's security fixes before the upstream Bun image is rebuilt.
# Pin minimum BusyBox/OpenSSL revisions (CVE-2026-38754 fixed in Alpine 3.24's -r33)
# so Docker's build cache invalidates on new fixes and the build guarantees patched packages.
RUN apk upgrade --no-cache && \
    apk add --no-cache --upgrade 'busybox>=1.37.0-r33' 'busybox-binsh>=1.37.0-r33' 'ssl_client>=1.37.0-r33' 'libssl3>=3.5.10-r0' 'libcrypto3>=3.5.10-r0'

WORKDIR /app

COPY package.json ./

COPY src ./src

EXPOSE 3051

CMD ["bun", "src/index.js"]
