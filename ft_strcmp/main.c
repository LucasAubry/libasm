#include <stdio.h>

int     ft_strcmp(char *s1, char *s2);

int main(void)
{
    printf("%d\n", ft_strcmp("Hello", "Hello"));  // attendu : 0
    printf("%d\n", ft_strcmp("Hello", "Hella"));  // attendu : > +14
    printf("%d\n", ft_strcmp("Hella", "Hello"));  // attendu : < -14
    return (0);
}
