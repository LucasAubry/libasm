#include <stdio.h>

char    *ft_strcpy(char *dst, char *src);

int main(void)
{
    char    src[] = "Hello 42!";
    char    dst[50];

    ft_strcpy(dst, src);
    printf("src : %s\n", src);
    printf("dst : %s\n", dst);
    return (0);
}
