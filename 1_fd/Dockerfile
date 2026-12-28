FROM ubuntu:22.04

ENV USER fd
ENV FLAG flag
ENV TERM xterm-256color

RUN sed -i "s/http:\/\/archive.ubuntu.com/http:\/\/kr.archive.ubuntu.com/g" /etc/apt/sources.list
RUN dpkg --add-architecture i386
RUN apt-get update
RUN apt-get update && \
    apt-get install -y libc6:i386 socat vim-tiny nano && \
    rm -rf /var/lib/apt/lists/*

#Adduser
RUN useradd -b /home/fd fd
RUN useradd -b /home/fd_pwn fd_pwn

#Copy Binary
ADD $USER /$USER
ADD $USER.c /$USER.c
ADD loader.sh /loader.sh

#Set Flag
ADD flag /home/$USER/$FLAG


#Set Priviledge
RUN chown -R root:fd_pwn /home/$USER
RUN chmod 551 /home
RUN chmod 440 /home/$USER/$FLAG

#Copy start script
ADD ./super.pl /

WORKDIR /home/$USER
CMD ["perl", "/super.pl"]

EXPOSE 10001 
