//
// Created by andres on 12/10/26.
//

#include "Introduction.h"

#include <stdbool.h>
#include <gb/gb.h>
#include "intro.h"
#include "set00.h"
#include "set01.h"
#include "set02.h"
#include "set03.h"
#include "set04.h"
#include "set05.h"
#include "set06.h"
#include "set07.h"
#include "set08.h"
#include "set09.h"
#include "set10.h"
#include "set11.h"
#include "set12.h"
#include "set13.h"
#include "set14.h"
#include "set15.h"

static uint16_t frames_counter = 0;

void load(void) {
    set_bkg_tiles(0, 0, 20, 18, Intromap);
    DISPLAY_ON;
    SHOW_BKG;
    while (true) {
        wait_vbl_done();
        if (frames_counter == 0) {
            set_bkg_data(0, 77, set00);
        }else if (frames_counter == 30) {
            set_bkg_data(0, 77, set01);
        }else if (frames_counter == 60) {
            set_bkg_data(0, 77, set02);
        }else if (frames_counter == 90) {
            set_bkg_data(0, 77, set03);
        }else if (frames_counter == 120) {
            set_bkg_data(0, 77, set04);
        }else if (frames_counter == 150) {
            set_bkg_data(0, 77, set05);
        }else if (frames_counter == 180) {
            set_bkg_data(0, 77, set06);
        }else if (frames_counter == 210) {
            set_bkg_data(0, 77, set07);
        }else if (frames_counter == 240) {
            set_bkg_data(0, 77, set08);
        }else if (frames_counter == 270) {
            set_bkg_data(0, 77, set09);
        }else if (frames_counter == 300) {
            set_bkg_data(0, 77, set10);
        }else if (frames_counter == 330) {
            set_bkg_data(0, 77, set11);
        }else if (frames_counter == 360) {
            set_bkg_data(0, 77, set12);
        }else if (frames_counter == 390) {
            set_bkg_data(0, 77, set13);
        }else if (frames_counter == 420) {
            set_bkg_data(0, 77, set14);
        }else if (frames_counter == 450) {
            set_bkg_data(0, 77, set15);
        }
        if (frames_counter == 479) {
            frames_counter = 0;
        }else {
            frames_counter++;
        }
    }
}