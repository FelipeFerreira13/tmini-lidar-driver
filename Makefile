CXX = g++
CXXFLAGS = -Wall -Wextra -std=c++17

TARGET = tmini_lidar

SRC = main.cpp lidar.cpp

OBJ = $(SRC:.cpp=.o)

all: $(TARGET)

$(TARGET): $(OBJ)
	$(CXX) $(CXXFLAGS) -o $(TARGET) $(OBJ)

main.o: main.cpp lidar.h
	$(CXX) $(CXXFLAGS) -c main.cpp

lidar.o: lidar.cpp lidar.h
	$(CXX) $(CXXFLAGS) -c lidar.cpp

clean:
	rm -f $(OBJ) $(TARGET)