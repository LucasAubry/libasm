#include <unistd.h>
#include <stdio.h>

int ft_read(int fd, char *buf, int size);

int main(void)
{
    char buf[20];
    int  ret;

    ret = ft_read(0, buf, 20); //lit sur le clavier (0)
    write(1, buf, ret);
    return (0);
}
