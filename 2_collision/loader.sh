#!/bin/sh

secret_dir=`mktemp -d --tmpdir=/tmp`

mount -n -o size=50m -t tmpfs tmpfs $secret_dir
cp /col `echo $secret_dir`
cp /col.c `echo $secret_dir`
cp /home/col/flag `echo $secret_dir`
chown -R col_pwn:col_pwn `echo $secret_dir`
chmod 111 /tmp
chmod 777 `echo $secret_dir`
chmod 2755 `echo $secret_dir`/col
chmod 440 `echo $secret_dir`/flag
cd `echo $secret_dir`

timeout --preserve-status -k 5s 500s su col -c "HOME=\"$secret_dir\" PWNDBG_NO_AUTOUPDATE=1 TERM=xterm-256color script -qefc 'stty sane rows 40 cols 120; exec /bin/sh -i' /dev/null"

cd /
umount -f $secret_dir 2>/dev/null
rm -rf $secret_dir 2>/dev/null
