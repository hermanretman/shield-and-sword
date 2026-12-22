@echo off
chcp 65001 >nul
rem Shield and sword — збирання (MinGW-w64 / w64devkit, GCC 10+).
rem Використання: build.bat [шлях до теки bin компілятора]
setlocal
if not "%~1"=="" set "PATH=%~1;%PATH%"
if exist "D:\dev\w64devkit\bin\g++.exe" set "PATH=D:\dev\w64devkit\bin;%PATH%"
cd /d "%~dp0"
if not exist build mkdir build
set SRC=src\main.cpp src\app.cpp src\panels.cpp src\mapview.cpp src\symbols.cpp src\ui.cpp src\gfx.cpp src\world.cpp src\terrain.cpp src\oob.cpp src\control.cpp src\sim.cpp src\logistics.cpp src\lines.cpp src\ai.cpp src\air.cpp src\airdef.cpp src\navy.cpp src\insignia.cpp src\logo.cpp src\save.cpp src\i18n.cpp
windres -O coff -i res\rubizh.rc -o build\rubizh.res || goto :err
g++ -std=c++17 -O2 -municode -mwindows -static -s -Isrc %SRC% build\rubizh.res -o Shield-and-sword.exe ^
    -ld2d1 -ldwrite -lwindowscodecs -lole32 -luuid -lshell32 -luser32 -lgdi32 || goto :err
echo Готово: Shield-and-sword.exe
exit /b 0
:err
echo Помилка збирання.
exit /b 1