NAME = libasm.a

SRCS = ft_strlen/ft_strlen.s \
       ft_strcpy/ft_strcpy.s \
       ft_strcmp/ft_strcmp.s \
       ft_write/ft_write.s \
       ft_read/ft_read.s \
       ft_strdup/ft_strdup.s

OBJS = $(SRCS:.s=.o)

TEST_DIRS = ft_strlen ft_strcpy ft_strcmp ft_write ft_read ft_strdup

AS = nasm
ASFLAGS = -f elf64

CC = gcc
CFLAGS = -Wall -Wextra -Werror

RM = rm -f

# ---------- compilation asm ----------
%.o: %.s
	$(AS) $(ASFLAGS) $< -o $@

# ---------- lib ----------
$(NAME): $(OBJS)
	ar rcs $(NAME) $(OBJS)

# ---------- tests ----------
%/test: %/main.c $(NAME)
	$(CC) $(CFLAGS) $< -L. -lasm -o $@

tests: $(NAME) $(addsuffix /test, $(TEST_DIRS))

# ---------- all ----------
all: $(NAME) tests

# ---------- clean ----------
clean:
	$(RM) $(OBJS)
	$(RM) $(addsuffix /test, $(TEST_DIRS))

fclean: clean
	$(RM) $(NAME)

re: fclean all

.PHONY: all clean fclean re tests
