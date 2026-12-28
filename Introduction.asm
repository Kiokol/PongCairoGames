;--------------------------------------------------------
; File Created by SDCC : free open source ISO C Compiler
; Version 4.5.1 #15267 (Linux)
;--------------------------------------------------------
	.module Introduction
	
;--------------------------------------------------------
; Public variables in this module
;--------------------------------------------------------
	.globl _set_bkg_tiles
	.globl _set_bkg_data
	.globl _wait_vbl_done
	.globl _load
;--------------------------------------------------------
; special function registers
;--------------------------------------------------------
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _DATA
;--------------------------------------------------------
; ram data
;--------------------------------------------------------
	.area _INITIALIZED
FIntroduction$frames_counter$0_0$0==.
_frames_counter:
	.ds 2
;--------------------------------------------------------
; absolute external ram data
;--------------------------------------------------------
	.area _DABS (ABS)
;--------------------------------------------------------
; global & static initialisations
;--------------------------------------------------------
	.area _HOME
	.area _GSINIT
	.area _GSFINAL
	.area _GSINIT
;--------------------------------------------------------
; Home
;--------------------------------------------------------
	.area _HOME
	.area _HOME
;--------------------------------------------------------
; code
;--------------------------------------------------------
	.area _CODE
	G$load$0$0	= .
	.globl	G$load$0$0
	C$Introduction.c$29$0_0$128	= .
	.globl	C$Introduction.c$29$0_0$128
;Introduction.c:29: void load(void) {
;	---------------------------------
; Function load
; ---------------------------------
_load::
	C$Introduction.c$30$1_0$128	= .
	.globl	C$Introduction.c$30$1_0$128
;Introduction.c:30: set_bkg_tiles(0, 0, 20, 18, Intromap);
	ld	de, #_Intromap
	push	de
	ld	hl, #0x1214
	push	hl
	xor	a, a
	rrca
	push	af
	call	_set_bkg_tiles
	add	sp, #6
	C$Introduction.c$31$1_0$128	= .
	.globl	C$Introduction.c$31$1_0$128
;Introduction.c:31: DISPLAY_ON;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x80
	ldh	(_LCDC_REG + 0), a
	C$Introduction.c$32$1_0$128	= .
	.globl	C$Introduction.c$32$1_0$128
;Introduction.c:32: SHOW_BKG;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x01
	ldh	(_LCDC_REG + 0), a
	C$Introduction.c$33$1_0$128	= .
	.globl	C$Introduction.c$33$1_0$128
;Introduction.c:33: while (true) {
00152$:
	C$Introduction.c$34$2_0$129	= .
	.globl	C$Introduction.c$34$2_0$129
;Introduction.c:34: wait_vbl_done();
	call	_wait_vbl_done
	C$Introduction.c$35$3_0$130	= .
	.globl	C$Introduction.c$35$3_0$130
;Introduction.c:35: if (frames_counter == 0) {
	ld	hl, #_frames_counter + 1
	ld	a, (hl-)
	or	a, (hl)
	jr	NZ, 00146$
	C$Introduction.c$36$4_0$131	= .
	.globl	C$Introduction.c$36$4_0$131
;Introduction.c:36: set_bkg_data(0, 77, set00);
	ld	de, #_set00
	push	de
	ld	hl, #0x4d00
	push	hl
	call	_set_bkg_data
	add	sp, #4
	jp	00147$
00146$:
	C$Introduction.c$37$4_0$132	= .
	.globl	C$Introduction.c$37$4_0$132
;Introduction.c:37: }else if (frames_counter == 30) {
	ld	a, (_frames_counter)
	ld	c, a
	ld	hl, #_frames_counter + 1
	ld	b, (hl)
	ld	a, c
	sub	a, #0x1e
	or	a, b
	jr	NZ, 00143$
	C$Introduction.c$38$5_0$133	= .
	.globl	C$Introduction.c$38$5_0$133
;Introduction.c:38: set_bkg_data(0, 77, set01);
	ld	de, #_set01
	push	de
	ld	hl, #0x4d00
	push	hl
	call	_set_bkg_data
	add	sp, #4
	jp	00147$
00143$:
	C$Introduction.c$39$5_0$134	= .
	.globl	C$Introduction.c$39$5_0$134
;Introduction.c:39: }else if (frames_counter == 60) {
	ld	a, c
	sub	a, #0x3c
	or	a, b
	jr	NZ, 00140$
	C$Introduction.c$40$6_0$135	= .
	.globl	C$Introduction.c$40$6_0$135
;Introduction.c:40: set_bkg_data(0, 77, set02);
	ld	de, #_set02
	push	de
	ld	hl, #0x4d00
	push	hl
	call	_set_bkg_data
	add	sp, #4
	jp	00147$
00140$:
	C$Introduction.c$41$6_0$136	= .
	.globl	C$Introduction.c$41$6_0$136
;Introduction.c:41: }else if (frames_counter == 90) {
	ld	a, c
	sub	a, #0x5a
	or	a, b
	jr	NZ, 00137$
	C$Introduction.c$42$7_0$137	= .
	.globl	C$Introduction.c$42$7_0$137
;Introduction.c:42: set_bkg_data(0, 77, set03);
	ld	de, #_set03
	push	de
	ld	hl, #0x4d00
	push	hl
	call	_set_bkg_data
	add	sp, #4
	jp	00147$
00137$:
	C$Introduction.c$43$7_0$138	= .
	.globl	C$Introduction.c$43$7_0$138
;Introduction.c:43: }else if (frames_counter == 120) {
	ld	a, c
	sub	a, #0x78
	or	a, b
	jr	NZ, 00134$
	C$Introduction.c$44$8_0$139	= .
	.globl	C$Introduction.c$44$8_0$139
;Introduction.c:44: set_bkg_data(0, 77, set04);
	ld	bc, #_set04
	push	bc
	ld	hl, #0x4d00
	push	hl
	call	_set_bkg_data
	add	sp, #4
	jp	00147$
00134$:
	C$Introduction.c$45$8_0$140	= .
	.globl	C$Introduction.c$45$8_0$140
;Introduction.c:45: }else if (frames_counter == 150) {
	ld	a, c
	sub	a, #0x96
	or	a, b
	jr	NZ, 00131$
	C$Introduction.c$46$9_0$141	= .
	.globl	C$Introduction.c$46$9_0$141
;Introduction.c:46: set_bkg_data(0, 77, set05);
	ld	de, #_set05
	push	de
	ld	hl, #0x4d00
	push	hl
	call	_set_bkg_data
	add	sp, #4
	jp	00147$
00131$:
	C$Introduction.c$47$9_0$142	= .
	.globl	C$Introduction.c$47$9_0$142
;Introduction.c:47: }else if (frames_counter == 180) {
	ld	a, c
	sub	a, #0xb4
	or	a, b
	jr	NZ, 00128$
	C$Introduction.c$48$10_0$143	= .
	.globl	C$Introduction.c$48$10_0$143
;Introduction.c:48: set_bkg_data(0, 77, set06);
	ld	de, #_set06
	push	de
	ld	hl, #0x4d00
	push	hl
	call	_set_bkg_data
	add	sp, #4
	jp	00147$
00128$:
	C$Introduction.c$49$10_0$144	= .
	.globl	C$Introduction.c$49$10_0$144
;Introduction.c:49: }else if (frames_counter == 210) {
	ld	a, c
	sub	a, #0xd2
	or	a, b
	jr	NZ, 00125$
	C$Introduction.c$50$11_0$145	= .
	.globl	C$Introduction.c$50$11_0$145
;Introduction.c:50: set_bkg_data(0, 77, set07);
	ld	de, #_set07
	push	de
	ld	hl, #0x4d00
	push	hl
	call	_set_bkg_data
	add	sp, #4
	jp	00147$
00125$:
	C$Introduction.c$51$11_0$146	= .
	.globl	C$Introduction.c$51$11_0$146
;Introduction.c:51: }else if (frames_counter == 240) {
	ld	a, c
	sub	a, #0xf0
	or	a, b
	jr	NZ, 00122$
	C$Introduction.c$52$12_0$147	= .
	.globl	C$Introduction.c$52$12_0$147
;Introduction.c:52: set_bkg_data(0, 77, set08);
	ld	de, #_set08
	push	de
	ld	hl, #0x4d00
	push	hl
	call	_set_bkg_data
	add	sp, #4
	jp	00147$
00122$:
	C$Introduction.c$53$12_0$148	= .
	.globl	C$Introduction.c$53$12_0$148
;Introduction.c:53: }else if (frames_counter == 270) {
	ld	a, c
	sub	a, #0x0e
	jr	NZ, 00119$
	ld	a, b
	dec	a
	jr	NZ, 00119$
	C$Introduction.c$54$13_0$149	= .
	.globl	C$Introduction.c$54$13_0$149
;Introduction.c:54: set_bkg_data(0, 77, set09);
	ld	de, #_set09
	push	de
	ld	hl, #0x4d00
	push	hl
	call	_set_bkg_data
	add	sp, #4
	jp	00147$
00119$:
	C$Introduction.c$55$13_0$150	= .
	.globl	C$Introduction.c$55$13_0$150
;Introduction.c:55: }else if (frames_counter == 300) {
	ld	a, c
	sub	a, #0x2c
	jr	NZ, 00116$
	ld	a, b
	dec	a
	jr	NZ, 00116$
	C$Introduction.c$56$14_0$151	= .
	.globl	C$Introduction.c$56$14_0$151
;Introduction.c:56: set_bkg_data(0, 77, set10);
	ld	de, #_set10
	push	de
	ld	hl, #0x4d00
	push	hl
	call	_set_bkg_data
	add	sp, #4
	jr	00147$
00116$:
	C$Introduction.c$57$14_0$152	= .
	.globl	C$Introduction.c$57$14_0$152
;Introduction.c:57: }else if (frames_counter == 330) {
	ld	a, c
	sub	a, #0x4a
	jr	NZ, 00113$
	ld	a, b
	dec	a
	jr	NZ, 00113$
	C$Introduction.c$58$15_0$153	= .
	.globl	C$Introduction.c$58$15_0$153
;Introduction.c:58: set_bkg_data(0, 77, set11);
	ld	de, #_set11
	push	de
	ld	hl, #0x4d00
	push	hl
	call	_set_bkg_data
	add	sp, #4
	jr	00147$
00113$:
	C$Introduction.c$59$15_0$154	= .
	.globl	C$Introduction.c$59$15_0$154
;Introduction.c:59: }else if (frames_counter == 360) {
	ld	a, c
	sub	a, #0x68
	jr	NZ, 00110$
	ld	a, b
	dec	a
	jr	NZ, 00110$
	C$Introduction.c$60$16_0$155	= .
	.globl	C$Introduction.c$60$16_0$155
;Introduction.c:60: set_bkg_data(0, 77, set12);
	ld	de, #_set12
	push	de
	ld	hl, #0x4d00
	push	hl
	call	_set_bkg_data
	add	sp, #4
	jr	00147$
00110$:
	C$Introduction.c$61$16_0$156	= .
	.globl	C$Introduction.c$61$16_0$156
;Introduction.c:61: }else if (frames_counter == 390) {
	ld	a, c
	sub	a, #0x86
	jr	NZ, 00107$
	ld	a, b
	dec	a
	jr	NZ, 00107$
	C$Introduction.c$62$17_0$157	= .
	.globl	C$Introduction.c$62$17_0$157
;Introduction.c:62: set_bkg_data(0, 77, set13);
	ld	de, #_set13
	push	de
	ld	hl, #0x4d00
	push	hl
	call	_set_bkg_data
	add	sp, #4
	jr	00147$
00107$:
	C$Introduction.c$63$17_0$158	= .
	.globl	C$Introduction.c$63$17_0$158
;Introduction.c:63: }else if (frames_counter == 420) {
	ld	a, c
	sub	a, #0xa4
	jr	NZ, 00104$
	ld	a, b
	dec	a
	jr	NZ, 00104$
	C$Introduction.c$64$18_0$159	= .
	.globl	C$Introduction.c$64$18_0$159
;Introduction.c:64: set_bkg_data(0, 77, set14);
	ld	de, #_set14
	push	de
	ld	hl, #0x4d00
	push	hl
	call	_set_bkg_data
	add	sp, #4
	jr	00147$
00104$:
	C$Introduction.c$65$18_0$160	= .
	.globl	C$Introduction.c$65$18_0$160
;Introduction.c:65: }else if (frames_counter == 450) {
	ld	a, c
	sub	a, #0xc2
	jr	NZ, 00147$
	dec	b
	jr	NZ, 00147$
	C$Introduction.c$66$19_0$161	= .
	.globl	C$Introduction.c$66$19_0$161
;Introduction.c:66: set_bkg_data(0, 77, set15);
	ld	de, #_set15
	push	de
	ld	hl, #0x4d00
	push	hl
	call	_set_bkg_data
	add	sp, #4
00147$:
	C$Introduction.c$68$3_0$162	= .
	.globl	C$Introduction.c$68$3_0$162
;Introduction.c:68: if (frames_counter == 479) {
	ld	a, (_frames_counter)
	ld	c, a
	ld	hl, #_frames_counter + 1
	ld	b, (hl)
	ld	a, c
	sub	a, #0xdf
	jr	NZ, 00149$
	dec	b
	jr	NZ, 00149$
	C$Introduction.c$69$4_0$163	= .
	.globl	C$Introduction.c$69$4_0$163
;Introduction.c:69: frames_counter = 0;
	dec	hl
	xor	a, a
	ld	(hl+), a
	ld	(hl), a
	jp	00152$
00149$:
	C$Introduction.c$71$4_0$164	= .
	.globl	C$Introduction.c$71$4_0$164
;Introduction.c:71: frames_counter++;
	ld	hl, #_frames_counter
	inc	(hl)
	jp	NZ, 00152$
	inc	hl
	inc	(hl)
	C$Introduction.c$74$1_0$128	= .
	.globl	C$Introduction.c$74$1_0$128
;Introduction.c:74: }
	C$Introduction.c$74$1_0$128	= .
	.globl	C$Introduction.c$74$1_0$128
	XG$load$0$0	= .
	.globl	XG$load$0$0
	jp	00152$
	.area _CODE
	.area _INITIALIZER
FIntroduction$__xinit_frames_counter$0_0$0 == .
__xinit__frames_counter:
	.dw #0x0000
	.area _CABS (ABS)
