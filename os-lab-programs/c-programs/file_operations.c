#include <stdio.h>
#include <stdlib.h>
#include <fcntl.h>
#include <unistd.h>

int main()
{
	int fd;
	char buffer[100];
	ssize_t bytesRead;

	fd = open("sample.txt", O_WRONLY | O_CREAT | O_TRUNC, 0644);
	if (fd < 0)
	{
		perror("error opening file");
		exit(1);
	}

	char message[] = "hello! this is a file system call demo in linux.\n";

	if (write(fd, message, sizeof(message) - 1) < 0)
	{
		perror("error writing file");
		close(fd);
		exit(1);
	}
	printf("data written successfully.\n");

	close(fd);

	fd = open("sample.txt", O_RDONLY);
	if (fd < 0)
	{
		perror("error opening the file for reading");
		exit(1);
	}

	bytesRead = read(fd, buffer, sizeof(buffer) - 1);
	if (bytesRead < 0)
	{
		perror("error reading file");
		close(fd);
		exit(1);
	}

	buffer[bytesRead] = '\0';

	printf("\nContents of the file:\n");
	write(STDOUT_FILENO, buffer, bytesRead);

	close(fd);

	return 0;
}
