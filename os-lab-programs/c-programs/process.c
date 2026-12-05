#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/wait.h>

int main()
{
	pid_t pid;
	pid = fork();
	if (pid < 0)
	{
		perror("fork failed");
		exit(1);
	}
	else if (pid == 0)
	{
		printf("child process created.\n");
		printf("child PID: %d\n", getpid());

		printf("child process executing ls command:\n");
		execlp("ls", "ls", "-l", NULL);

		perror("Exec failed");
		exit(1);
	}
	else
	{
		printf("parent Process.\n");
		printf("parent PID: %d\n", getpid());

		wait(NULL);

		printf("child process completed.\n");
		printf("parent process resumes execution.\n");
	}

	return 0;
}
