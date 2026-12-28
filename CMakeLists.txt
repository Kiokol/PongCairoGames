cmake_minimum_required(VERSION 4.3)
project(27_GB_Pong_Cairogames C)

set(SDCC_PORT sm83)
set(GBDK_ROOT "/home/andres/Applications/gbdk" CACHE PATH "Path to root directory of GBDK-2020")
find_program(SDCC_EXECUTABLE NAMES sdcc PATHS "${GBDK_ROOT}/bin" REQUIRED)

SET(SOURCE_FILES
        main.c
        Introduction.c
        mapIntroduction.c
        setAnimation.c
)

add_executable(${PROJECT_NAME} ${SOURCE_FILES})

target_compile_options(${PROJECT_NAME} PRIVATE
        -mmultithread
        -m${SDCC_PORT}
        -Wl-m -Wl-w
        -Wl-yL${GBDK_ROOT}/lib/gb/sm83
        -I${GBDK_ROOT}/include
        -D_CRT_H
)

target_include_directories(${PROJECT_NAME} PUBLIC
        ${GBDK_ROOT}/include
)
