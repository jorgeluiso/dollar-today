FROM oven/bun:1.4.5-alpine

# Take Alpine's security fixes before the upstream Bun image is rebuilt.
# Once Bun ships a rebuilt image, this upgrades nothing.
RUN apk upgrade --no-cache

WORKDIR /app

COPY package.json ./

COPY src ./src

EXPOSE 3051

CMD ["bun", "src/index.js"]
