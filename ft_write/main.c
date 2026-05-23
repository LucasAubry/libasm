#include <unistd.h>

int ft_write(int fd, char *str, int size);

int main(void)
{
    ft_write(1, "Hello\n", 6);
    return (0);
}
