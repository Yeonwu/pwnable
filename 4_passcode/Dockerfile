FROM ubuntu:22.04

RUN sed -i "s/http:\/\/archive.ubuntu.com/http:\/\/kr.archive.ubuntu.com/g" /etc/apt/sources.list
RUN sed -i "s/http:\/\/security.ubuntu.com/http:\/\/kr.archive.ubuntu.com/g" /etc/apt/sources.list
RUN dpkg --add-architecture i386
RUN apt-get update && \
    apt-get install -y libc6:i386 gdb socat && \
    rm -rf /var/lib/apt/lists/*

RUN useradd -u 1004 -m passcode_pwn

COPY passcode /home/passcode_pwn/passcode
COPY flag /home/passcode_pwn/flag

RUN chown -R root:passcode_pwn /home/passcode_pwn
RUN chmod 550 /home/passcode_pwn/passcode
RUN chmod 440 /home/passcode_pwn/flag

RUN apt-get update && \
    DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends openssh-server && \
    rm -rf /var/lib/apt/lists/* /etc/ssh/ssh_host_* && \
    usermod -s /bin/bash -p '*' passcode_pwn

COPY sshd_config /etc/ssh/sshd_config
COPY start.sh /usr/local/bin/start-passcode
WORKDIR /home/passcode_pwn
CMD ["/bin/sh", "/usr/local/bin/start-passcode"]
EXPOSE 10004 2224
