FROM ubuntu:22.04

ENV USER col
ENV FLAG flag
ENV TERM xterm-256color

RUN sed -i "s/http:\/\/archive.ubuntu.com/http:\/\/kr.archive.ubuntu.com/g" /etc/apt/sources.list
RUN sed -i "s/http:\/\/security.ubuntu.com/http:\/\/kr.archive.ubuntu.com/g" /etc/apt/sources.list
RUN dpkg --add-architecture i386
RUN apt-get update && \
    apt-get install -y libc6:i386 python3 python2 git socat vim-tiny nano && \
    rm -rf /var/lib/apt/lists/*

# Add users
RUN useradd -u 1002 -m col
RUN useradd -u 1102 -m col_pwn

# Copy binary
ADD col /col
ADD col.c /col.c
ADD loader.sh /loader.sh

# Set flag
ADD flag /home/$USER/$FLAG

# Set privileges
RUN chown -R root:col_pwn /home/$USER
RUN chmod 551 /home
RUN chmod 440 /home/$USER/$FLAG

# Copy start script
ADD ./super.pl /

WORKDIR /home/$USER
CMD ["perl", "/super.pl"]

EXPOSE 10002
