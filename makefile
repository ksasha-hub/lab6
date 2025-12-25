CXX = g++
CXXFLAGS = -std=c++17 -Wall -I/usr/local/include -I/usr/local/opt/libpq/include

# Находим пути к библиотекам
PQXX_LIB = $(shell find /usr/local/lib -name "libpqxx.*" 2>/dev/null | head -1)
PQ_LIB = $(shell find /usr/local -name "libpq.*" 2>/dev/null | grep -E "(dylib|a)$$" | head -1)

ifeq ($(PQ_LIB),)
    # Если не нашли, пробуем стандартные пути
    LIBPQ_PATH = -L/usr/local/opt/libpq/lib -lpq
else
    # Используем найденный путь
    LIBPQ_PATH = $(PQ_LIB)
endif

LDFLAGS = -L/usr/local/lib -lpqxx $(LIBPQ_PATH)

TARGET = tech_store_app
SRCS = main.cpp database.cpp queries.cpp
OBJS = $(SRCS:.cpp=.o)

all: $(TARGET)

$(TARGET): $(OBJS)
	$(CXX) $(OBJS) -o $(TARGET) $(LDFLAGS)

%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

clean:
	rm -f $(OBJS) $(TARGET)

run: $(TARGET)
	./$(TARGET)

.PHONY: all clean run