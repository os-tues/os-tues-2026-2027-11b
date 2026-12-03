FROM alpine:3.23

RUN apk add --no-cache nasm qemu-system-x86_64 qemu-ui-curses

COPY --chmod=755 run.sh /usr/local/bin/boot
WORKDIR /asm
ENV TERM=xterm
ENV LANG=C.UTF-8
CMD ["sh"]
