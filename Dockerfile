FROM node:24-slim
WORKDIR /app
COPY . .
ENV HOST=0.0.0.0 PORT=8787 PIT_DATA_DIR=/data
VOLUME /data
EXPOSE 8787
CMD ["node","server/portable.mjs"]
