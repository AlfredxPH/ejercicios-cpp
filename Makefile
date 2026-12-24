# Compila cada .cpp de project-euler/ y 99-problemas/ en bin/<carpeta>/<nombre>
#   make                                             → compila todo lo que cambió
#   make run P=project-euler/001-multiplos-de-3-y-5  → compila y ejecuta uno
#   make clean                                       → borra bin/

CXX      := g++
CXXFLAGS := -std=c++20 -Wall -Wextra -Wpedantic -O2 -g

SRC := $(wildcard project-euler/*.cpp 99-problemas/*.cpp)
BIN := $(patsubst %.cpp,bin/%,$(SRC))

# Permite escribir P con o sin la extensión .cpp
override P := $(basename $(P))

.PHONY: all run clean

all: $(BIN)

bin/%: %.cpp
	@mkdir -p $(dir $@)
	$(CXX) $(CXXFLAGS) $< -o $@

run: bin/$(P)
	@./bin/$(P)

clean:
	rm -rf bin
