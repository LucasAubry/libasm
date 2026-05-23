#include <stdio.h>
#include <stdlib.h>

char *ft_strdup(const char *s1);

int main(void)
{
    char *tests[] = {
        "hello",
        "",
        "aaaaaaaaaaaaaaaaaaaa",
        NULL
    };

    int i = 0;

    while (tests[i])
    {
        char *dup = ft_strdup(tests[i]);

        if (!dup)
        {
            printf("malloc failed\n");
            return (1);
        }

        printf("src : \"%s\"\n", tests[i]);
        printf("dup : \"%s\"\n", dup);

        free(dup);

        printf("--_--------------\n");

        i++;
    }

    return (0);
}
