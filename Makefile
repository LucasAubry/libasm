NAME = libasm.a

SRCS = ft_strlen/ft_strlen.s \
       ft_strcpy/ft_strcpy.s \
       ft_strcmp/ft_strcmp.s \
       ft_write/ft_write.s \
       ft_read/ft_read.s \
       ft_strdup/ft_strdup.s

OBJS = $(SRCS:.s=.o)

TESTS = ft_strlen/test \
        ft_strcpy/test \
        ft_strcmp/test \
        ft_write/test \
        ft_read/test \
        ft_strdup/test

AS = nasm
ASFLAGS = -f elf64

CC = gcc
CFLAGS = -Wall -Wextra -Werror

RM = rm -f

%.o: %.s
	$(AS) $(ASFLAGS) $< -o $@

%/test: %/main.c $(NAME)
	$(CC) $(CFLAGS) $< -L. -lasm -o $@

all: $(NAME) $(TESTS)

$(NAME): $(OBJS)
	ar rcs $(NAME) $(OBJS)

clean:
	$(RM) $(OBJS)
	$(RM) $(TESTS)

fclean: clean
	$(RM) $(NAME)

re: fclean all

.PHONY: all clean fclean re
