//
// Created by andres on 12/10/26.
//

#include "Introduction.h"

#include <stdbool.h>
#include <gb/gb.h>
#include "mapIntroduction.h"
#include "setAnimation.h"

// Parámetro de velocidad de animación:
// Número de frames (a ~60 fps en Game Boy) que se muestra cada set de tiles.
// - Reducir este valor para acelerar la animación (ej. 10, 15).
// - Aumentar este valor para ralentizar la animación (ej. 45, 60).
// - Valor original: 30 frames (0.5 segundos por fotograma).
#define FRAME_DELAY 10

#define TOTAL_SETS TOTAL_ANIMATION_FRAMES

typedef struct {
    uint8_t start;
    uint8_t count;
} TileRange;

// Rangos de tiles comunes identificados en setAnimation.c (18 tiles en total)
#define NUM_COMMON_RANGES 17
static const TileRange common_ranges[NUM_COMMON_RANGES] = {
    {4, 1},
    {8, 1},
    {14, 1},
    {31, 1},
    {33, 1},
    {38, 1},
    {48, 1},
    {53, 1},
    {60, 1},
    {65, 1},
    {68, 1},
    {75, 1},
    {78, 1},
    {81, 1},
    {85, 1},
    {88, 1},
    {92, 2}
};

// Rangos de tiles cambiantes en cada frame de setAnimation.c (87 tiles en total)
#define NUM_CHANGING_RANGES 18
static const TileRange changing_ranges[NUM_CHANGING_RANGES] = {
    {0, 4},
    {5, 3},
    {9, 5},
    {15, 16},
    {32, 1},
    {34, 4},
    {39, 9},
    {49, 4},
    {54, 6},
    {61, 4},
    {66, 2},
    {69, 6},
    {76, 2},
    {79, 2},
    {82, 3},
    {86, 2},
    {89, 3},
    {94, 11}
};

static uint8_t current_set = 0;
static uint8_t timer = 0;

static void load_common_tiles(void) {
    uint8_t offset_tiles = 0;
    for (uint8_t i = 0; i < NUM_COMMON_RANGES; i++) {
        set_bkg_data(common_ranges[i].start, common_ranges[i].count, setCommon + ((uint16_t)offset_tiles << 4));
        offset_tiles += common_ranges[i].count;
    }
}

static void load_set_tiles(uint8_t set_index) {
    const unsigned char * const set_data = setAnimation[set_index];
    uint8_t offset_tiles = 0;
    for (uint8_t i = 0; i < NUM_CHANGING_RANGES; i++) {
        uint8_t start = changing_ranges[i].start;
        uint8_t count = changing_ranges[i].count;
        set_bkg_data(start, count, set_data + ((uint16_t)offset_tiles << 4));
        offset_tiles += count;
    }
}

void load(void) {
    set_bkg_tiles(0, 0, mapIntroductionWidth, mapIntroductionHeight, mapIntroduction);
    DISPLAY_ON;
    SHOW_BKG;

    load_common_tiles();
    load_set_tiles(0);
    current_set = 0;
    timer = 0;

    while (true) {
        wait_vbl_done();
        timer++;
        if (timer >= FRAME_DELAY) {
            timer = 0;
            current_set++;
            if (current_set >= TOTAL_SETS) {
                current_set = 0;
            }
            load_set_tiles(current_set);
        }
    }
}