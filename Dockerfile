FROM alpine:3

RUN apk add --no-cache \
    python3 \
    py3-pip \
    ffmpeg \
    aria2 \
    wget \
    curl \
    git \
    nano

RUN apk add --repository=http://dl-cdn.alpinelinux.org/alpine/edge/testing/ \
    rmlint

RUN pip3 install --break-system-packages --upgrade pip && \
    pip3 install --break-system-packages git+https://github.com/yt-dlp/yt-dlp.git

VOLUME ["/data"]
COPY ./fetch.sh /etc/periodic/weekly/fetch.sh

# Ref: https://mixu.wtf/cron-in-docker-alpine-image/
CMD crond -f
