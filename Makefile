# Shield and sword — збирання: make -j8 (w64devkit / MinGW-w64)
CXX      = g++
WINDRES  = windres
CXXFLAGS = -std=c++17 -O2 -municode -Wall -Wno-unused-function -Wno-unused-variable -Wno-unused-but-set-variable -Isrc
LDFLAGS  = -municode -mwindows -static -s
LIBS     = -ld2d1 -ldwrite -lwindowscodecs -lole32 -luuid -lshell32 -luser32 -lgdi32

SRCS = main app panels mapview symbols ui gfx world terrain oob control sim logistics lines ai air airdef navy insignia logo save i18n
OBJS = $(addprefix build/,$(addsuffix .o,$(SRCS))) build/rubizh.res

all: Shield-and-sword.exe

build:
	mkdir -p build

build/%.o: src/%.cpp src/*.h src/strings.inc | build
	$(CXX) $(CXXFLAGS) -c $< -o $@

build/rubizh.res: res/rubizh.rc res/rubizh.ico res/logo.svg | build
	$(WINDRES) -O coff -i res/rubizh.rc -o $@

Shield-and-sword.exe: $(OBJS)
	$(CXX) $(LDFLAGS) $(OBJS) -o $@ $(LIBS)

clean:
	rm -f build/*.o build/rubizh.res Shield-and-sword.exe

.PHONY: all clean
