# fd

Mommy! what is a file descriptor in Linux?

## Remote

Interactive terminal: `socat STDIO,raw,echo=0,opost,onlcr TCP:pwnable.kr:10001`

## Local run

Run `./run.sh`, then connect with

`socat STDIO,raw,echo=0,opost,onlcr TCP:127.0.0.1:10001`

# What is a file descriptor?

A file descriptor is integer of 0 or above that represents a file opened by a process.

A process cannot directly access the file, so it handles file using fd, through kernel.

There's some pre-defined, basic fd numbers:

0: stdin
1: stdout
2: stderr

# Let's read the code.

```c

#include <stdio.h>
#include <stdlib.h>
#include <string.h>
char buf[32];
int main(int argc, char* argv[], char* envp[]){
	if(argc<2){
		printf("pass argv[1] a number\n");
		return 0;
	}
	int fd = atoi( argv[1] ) - 0x1234;
	int len = 0;
	len = read(fd, buf, 32);
	if(!strcmp("LETMEWIN\n", buf)){
		printf("good job :)\n");
		setregid(getegid(), getegid());
		system("/bin/cat flag");
		exit(0);
	}
	printf("learn about Linux file IO\n");
	return 0;

}
```

So, what we want from the code is to print the flag. To do so, we want the buf to be equal to "LETMEWIN\n".

buf reads 32 bytes from fd, which is given "argv[1] - 0x1234".

Maybe we can set fd=0, the stdin, then enter "LETMEWIN\n" through the terminal.

Let's try.

0x1234 = 4660.

```bash

$ ./fd 4660
LETMEWIN
good job :)
Mama! Now_I_understand_what_file_descriptors_are!

```

And... yes it worked.
