# col

Daddy told me about cool MD5 hash collision today. I wanna do something like that too!

## Remote

Interactive terminal: `socat STDIO,raw,echo=0,opost,onlcr TCP:pwnable.kr:10002`

## Local run

Run `./run.sh`, then connect with:

`socat STDIO,raw,echo=0,opost,onlcr TCP:127.0.0.1:10002`

# What's MD5 collision?

MD5 is a hash function that takes any length of data to 128bit fixed length value.

Collision, in terms of hash function, means finding another value that generates exact same hash value.

Unlike other hash functions, we can easily find collision in MD5.

# Let's read the code

```c
#include <stdio.h>
#include <string.h>
unsigned long hashcode = 0x21DD09EC;
unsigned long check_password(const char* p){
	int* ip = (int*)p;
	int i;
	int res=0;
	for(i=0; i<5; i++){
		res += ip[i];
	}
	return res;
}

int main(int argc, char* argv[]){
	if(argc<2){
		printf("usage : %s [passcode]\n", argv[0]);
		return 0;
	}
	if(strlen(argv[1]) != 20){
		printf("passcode length should be 20 bytes\n");
		return 0;
	}

	if(hashcode == check_password( argv[1] )){
		setregid(getegid(), getegid());
		system("/bin/cat flag");
		return 0;
	}
	else
		printf("wrong passcode.\n");
	return 0;
}
```


So, we want the hashcode to be equal to check_password( argv\[1\] ). 

Length of argv\[1\] is 20bytes.

check_password function is a simple checksum function, that casts char* to int*, spliting 20 bytes to 5 integers, 4 bytes each. Then accumulates 5 int values to return value

We can represent from 0x20 SPACE to 0x7E ~ in ASCII code, so 

Given the hashcode = 0x21DD09EC, even if we choose smallest 0x20 to be first byte, 0x20 * 5 > 0x21. That means we need to use overflow.

Starting from last byte 0xEC, 0x1EC = 0x62 * 5 + 2.
0x09 - 1 = 0x08, 0x108 = 0x34 * 5 + 4
0xDD - 1 = 0xDC, 0x1DC = 0x5F * 5 + 1
0x21 - 1 = 0x20, 0x120 = 0x39 * 5 + 3

Considering little endian, we want four

0x395F3462 = b4_9

and one 

0x3C603864 = d8`<

Let's try.

```bash
$ ./col b4_9b4_9b4_9b4_9d8`<
>
> ^C
```

Oops. We have backtic.

```bash
$ ./col 'b4_9b4_9b4_9b4_9d8`<'
Two_hash_collision_Nicely
```
 


