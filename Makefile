CC = gcc
CFLAGS = -Wall -Wextra -std=c11
SDL_FLAGS = $(shell pkg-config --cflags --libs sdl3)

TARGET = minesweeper
SOURCE = main.c games/mines.c

all:
	$(CC) $(CFLAGS) $(SOURCE) -o $(TARGET) $(SDL_FLAGS)

debug:
	$(CC) $(CFLAGS) -g -O0 -fsanitize=address,undefined $(SOURCE) -o $(TARGET)_debug $(SDL_FLAGS)

clean:
	rm -f $(TARGET) $(TARGET)_debug

.PHONY: all debug clean