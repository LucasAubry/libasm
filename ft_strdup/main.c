#include <stdio.h>
#include <stdlib.h>

char *ft_strdup(const char *s1);

int main(void)
{
    char *dup;

    dup = ft_strdup("hello");
    printf("%s\n", dup);
    free(dup);

    dup = ft_strdup("");
    printf("%s\n", dup);
    free(dup);

    dup = ft_strdup("aaaaaaaaaaaaaaaaaaaa");
    printf("%s\n", dup);
    free(dup);

    return 0;
}
