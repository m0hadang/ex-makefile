CXX = g++
DIR = src
BUILD_DIR = bin
SRCS = $(shell find src -name '*.cc')
INCLUDE = -Iinclude
LIBS = -std=c++14 -g

all:
	mkdir -p bin
	$(CXX) $(SRCS) example/$(main).cc -o $(BUILD_DIR)/$(main) $(LIBS) $(INCLUDE)
	./bin/$(main)
clean:
	rm -rf bin/*
