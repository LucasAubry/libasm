NAME = libasm.a

SRCS = ft_strlen/ft_strlen.s \
       ft_strcpy/ft_strcpy.s \
       ft_strcmp/ft_strcmp.s \
       ft_write/ft_write.s \
       ft_read/ft_read.s \
       ft_strdup/ft_strdup.s

OBJS = $(SRCS:.s=.o)

AS = nasm
ASFLAGS = -f elf64

CC = gcc
CFLAGS = -Wall -Wextra -Werror

RM = rm -f

%.o: %.s
	$(AS) $(ASFLAGS) $< -o $@

all: $(NAME)

$(NAME): $(OBJS)
	ar rcs $(NAME) $(OBJS)

clean:
	$(RM) $(OBJS)

fclean: clean
	$(RM) $(NAME) test

re: fclean all

.PHONY: all clean fclean re
