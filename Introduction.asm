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
FIntroduction$current_set$0_0$0==.
_current_set:
	.ds 1
FIntroduction$timer$0_0$0==.
_timer:
	.ds 1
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
	FIntroduction$load_common_tiles$0$0	= .
	.globl	FIntroduction$load_common_tiles$0$0
	C$Introduction.c$74$0_0$129	= .
	.globl	C$Introduction.c$74$0_0$129
;Introduction.c:74: static void load_common_tiles(void) {
;	---------------------------------
; Function load_common_tiles
; ---------------------------------
_load_common_tiles:
	add	sp, #-3
	C$Introduction.c$75$2_0$129	= .
	.globl	C$Introduction.c$75$2_0$129
;Introduction.c:75: uint8_t offset_tiles = 0;
	C$Introduction.c$76$3_0$130	= .
	.globl	C$Introduction.c$76$3_0$130
;Introduction.c:76: for (uint8_t i = 0; i < NUM_COMMON_RANGES; i++) {
	ld	bc, #0x0
00103$:
	ld	a, b
	sub	a, #0x11
	jr	NC, 00105$
	C$Introduction.c$77$3_0$130	= .
	.globl	C$Introduction.c$77$3_0$130
;Introduction.c:77: set_bkg_data(common_ranges[i].start, common_ranges[i].count, setCommon + ((uint16_t)offset_tiles << 4));
	ld	l, c
	xor	a, a
	ld	h, a
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	a, l
	add	a, #<(_setCommon)
	ld	e, a
	ld	a, h
	adc	a, #>(_setCommon)
	ldhl	sp,	#0
	ld	(hl), e
	inc	hl
	ld	(hl), a
	ld	l, b
	xor	a, a
	ld	h, a
	add	hl, hl
	ld	de, #_common_ranges
	add	hl, de
	ld	e, l
	ld	d, h
	inc	de
	ld	a, (de)
	push	hl
	ldhl	sp,	#4
	ld	(hl), a
	pop	hl
	ld	a, (hl)
	push	de
	push	af
	ldhl	sp,	#4
	ld	a, (hl+)
	ld	h, (hl)
	ld	l, a
	pop	af
	push	hl
	ldhl	sp,	#6
	ld	h, (hl)
	push	hl
	inc	sp
	push	af
	inc	sp
	call	_set_bkg_data
	add	sp, #4
	pop	de
	C$Introduction.c$78$3_0$130	= .
	.globl	C$Introduction.c$78$3_0$130
;Introduction.c:78: offset_tiles += common_ranges[i].count;
	ld	a, (de)
	add	a, c
	ld	c, a
	C$Introduction.c$76$2_0$129	= .
	.globl	C$Introduction.c$76$2_0$129
;Introduction.c:76: for (uint8_t i = 0; i < NUM_COMMON_RANGES; i++) {
	inc	b
	jr	00103$
00105$:
	C$Introduction.c$80$2_0$129	= .
	.globl	C$Introduction.c$80$2_0$129
;Introduction.c:80: }
	add	sp, #3
	C$Introduction.c$80$2_0$129	= .
	.globl	C$Introduction.c$80$2_0$129
	XFIntroduction$load_common_tiles$0$0	= .
	.globl	XFIntroduction$load_common_tiles$0$0
	ret
FIntroduction$common_ranges$0_0$0 == .
_common_ranges:
	.db #0x04	; 4
	.db #0x01	; 1
	.db #0x08	; 8
	.db #0x01	; 1
	.db #0x0e	; 14
	.db #0x01	; 1
	.db #0x1f	; 31
	.db #0x01	; 1
	.db #0x21	; 33
	.db #0x01	; 1
	.db #0x26	; 38
	.db #0x01	; 1
	.db #0x30	; 48	'0'
	.db #0x01	; 1
	.db #0x35	; 53	'5'
	.db #0x01	; 1
	.db #0x3c	; 60
	.db #0x01	; 1
	.db #0x41	; 65	'A'
	.db #0x01	; 1
	.db #0x44	; 68	'D'
	.db #0x01	; 1
	.db #0x4b	; 75	'K'
	.db #0x01	; 1
	.db #0x4e	; 78	'N'
	.db #0x01	; 1
	.db #0x51	; 81	'Q'
	.db #0x01	; 1
	.db #0x55	; 85	'U'
	.db #0x01	; 1
	.db #0x58	; 88	'X'
	.db #0x01	; 1
	.db #0x5c	; 92
	.db #0x02	; 2
FIntroduction$changing_ranges$0_0$0 == .
_changing_ranges:
	.db #0x00	; 0
	.db #0x04	; 4
	.db #0x05	; 5
	.db #0x03	; 3
	.db #0x09	; 9
	.db #0x05	; 5
	.db #0x0f	; 15
	.db #0x10	; 16
	.db #0x20	; 32
	.db #0x01	; 1
	.db #0x22	; 34
	.db #0x04	; 4
	.db #0x27	; 39
	.db #0x09	; 9
	.db #0x31	; 49	'1'
	.db #0x04	; 4
	.db #0x36	; 54	'6'
	.db #0x06	; 6
	.db #0x3d	; 61
	.db #0x04	; 4
	.db #0x42	; 66	'B'
	.db #0x02	; 2
	.db #0x45	; 69	'E'
	.db #0x06	; 6
	.db #0x4c	; 76	'L'
	.db #0x02	; 2
	.db #0x4f	; 79	'O'
	.db #0x02	; 2
	.db #0x52	; 82	'R'
	.db #0x03	; 3
	.db #0x56	; 86	'V'
	.db #0x02	; 2
	.db #0x59	; 89	'Y'
	.db #0x03	; 3
	.db #0x5e	; 94
	.db #0x0b	; 11
	FIntroduction$load_set_tiles$0$0	= .
	.globl	FIntroduction$load_set_tiles$0$0
	C$Introduction.c$82$2_0$133	= .
	.globl	C$Introduction.c$82$2_0$133
;Introduction.c:82: static void load_set_tiles(uint8_t set_index) {
;	---------------------------------
; Function load_set_tiles
; ---------------------------------
_load_set_tiles:
	dec	sp
	dec	sp
	ld	c, a
	C$Introduction.c$83$1_0$132	= .
	.globl	C$Introduction.c$83$1_0$132
;Introduction.c:83: const unsigned char * const set_data = setAnimation[set_index];
	ld	b, #0x00
	ld	l, c
	ld	h, b
	add	hl, hl
	add	hl, hl
	add	hl, bc
	add	hl, hl
	add	hl, hl
	add	hl, bc
	add	hl, hl
	add	hl, bc
	add	hl, hl
	add	hl, bc
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	ld	de, #_setAnimation
	add	hl, de
	ld	c, l
	ld	b, h
	C$Introduction.c$84$1_0$132	= .
	.globl	C$Introduction.c$84$1_0$132
;Introduction.c:84: uint8_t offset_tiles = 0;
	C$Introduction.c$85$3_0$134	= .
	.globl	C$Introduction.c$85$3_0$134
;Introduction.c:85: for (uint8_t i = 0; i < NUM_CHANGING_RANGES; i++) {
	ld	de, #0x0
00103$:
	ld	a, d
	sub	a, #0x12
	jr	NC, 00105$
	C$Introduction.c$86$3_0$134	= .
	.globl	C$Introduction.c$86$3_0$134
;Introduction.c:86: uint8_t start = changing_ranges[i].start;
	ld	l, d
	xor	a, a
	ld	h, a
	add	hl, hl
	push	de
	ld	de, #_changing_ranges
	add	hl, de
	pop	de
	ld	a, (hl)
	push	hl
	ldhl	sp,	#2
	ld	(hl), a
	pop	hl
	C$Introduction.c$87$3_0$134	= .
	.globl	C$Introduction.c$87$3_0$134
;Introduction.c:87: uint8_t count = changing_ranges[i].count;
	inc	hl
	ld	a, (hl)
	ldhl	sp,	#1
	ld	(hl), a
	C$Introduction.c$88$3_0$134	= .
	.globl	C$Introduction.c$88$3_0$134
;Introduction.c:88: set_bkg_data(start, count, set_data + ((uint16_t)offset_tiles << 4));
	ld	l, e
	xor	a, a
	ld	h, a
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, hl
	add	hl, bc
	push	de
	push	hl
	ldhl	sp,	#5
	ld	a, (hl-)
	ld	d, a
	ld	e, (hl)
	push	de
	call	_set_bkg_data
	add	sp, #4
	pop	de
	C$Introduction.c$89$3_0$134	= .
	.globl	C$Introduction.c$89$3_0$134
;Introduction.c:89: offset_tiles += count;
	ldhl	sp,	#1
	ld	a, (hl)
	add	a, e
	ld	e, a
	C$Introduction.c$85$2_0$133	= .
	.globl	C$Introduction.c$85$2_0$133
;Introduction.c:85: for (uint8_t i = 0; i < NUM_CHANGING_RANGES; i++) {
	inc	d
	jr	00103$
00105$:
	C$Introduction.c$91$2_0$133	= .
	.globl	C$Introduction.c$91$2_0$133
;Introduction.c:91: }
	inc	sp
	inc	sp
	C$Introduction.c$91$2_0$133	= .
	.globl	C$Introduction.c$91$2_0$133
	XFIntroduction$load_set_tiles$0$0	= .
	.globl	XFIntroduction$load_set_tiles$0$0
	ret
	G$load$0$0	= .
	.globl	G$load$0$0
	C$Introduction.c$93$2_0$136	= .
	.globl	C$Introduction.c$93$2_0$136
;Introduction.c:93: void load(void) {
;	---------------------------------
; Function load
; ---------------------------------
_load::
	C$Introduction.c$94$1_0$136	= .
	.globl	C$Introduction.c$94$1_0$136
;Introduction.c:94: set_bkg_tiles(0, 0, mapIntroductionWidth, mapIntroductionHeight, mapIntroduction);
	ld	de, #_mapIntroduction
	push	de
	ld	hl, #0x1214
	push	hl
	xor	a, a
	rrca
	push	af
	call	_set_bkg_tiles
	add	sp, #6
	C$Introduction.c$95$1_0$136	= .
	.globl	C$Introduction.c$95$1_0$136
;Introduction.c:95: DISPLAY_ON;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x80
	ldh	(_LCDC_REG + 0), a
	C$Introduction.c$96$1_0$136	= .
	.globl	C$Introduction.c$96$1_0$136
;Introduction.c:96: SHOW_BKG;
	ldh	a, (_LCDC_REG + 0)
	or	a, #0x01
	ldh	(_LCDC_REG + 0), a
	C$Introduction.c$98$1_0$136	= .
	.globl	C$Introduction.c$98$1_0$136
;Introduction.c:98: load_common_tiles();
	call	_load_common_tiles
	C$Introduction.c$99$1_0$136	= .
	.globl	C$Introduction.c$99$1_0$136
;Introduction.c:99: load_set_tiles(0);
	xor	a, a
	call	_load_set_tiles
	C$Introduction.c$100$1_0$136	= .
	.globl	C$Introduction.c$100$1_0$136
;Introduction.c:100: current_set = 0;
	C$Introduction.c$101$1_0$136	= .
	.globl	C$Introduction.c$101$1_0$136
;Introduction.c:101: timer = 0;
	xor	a, a
	ld	(#_current_set), a
	ld	(#_timer),a
	C$Introduction.c$103$1_0$136	= .
	.globl	C$Introduction.c$103$1_0$136
;Introduction.c:103: while (true) {
00106$:
	C$Introduction.c$104$2_0$137	= .
	.globl	C$Introduction.c$104$2_0$137
;Introduction.c:104: wait_vbl_done();
	call	_wait_vbl_done
	C$Introduction.c$105$2_0$137	= .
	.globl	C$Introduction.c$105$2_0$137
;Introduction.c:105: timer++;
	ld	hl, #_timer
	inc	(hl)
	C$Introduction.c$106$3_0$138	= .
	.globl	C$Introduction.c$106$3_0$138
;Introduction.c:106: if (timer >= FRAME_DELAY) {
	ld	a, (hl)
	sub	a, #0x0a
	jr	C, 00106$
	C$Introduction.c$107$4_0$139	= .
	.globl	C$Introduction.c$107$4_0$139
;Introduction.c:107: timer = 0;
	ld	(hl), #0x00
	C$Introduction.c$108$4_0$139	= .
	.globl	C$Introduction.c$108$4_0$139
;Introduction.c:108: current_set++;
	ld	hl, #_current_set
	inc	(hl)
	C$Introduction.c$109$5_0$140	= .
	.globl	C$Introduction.c$109$5_0$140
;Introduction.c:109: if (current_set >= TOTAL_SETS) {
	ld	a, (hl)
	sub	a, #0x10
	jr	C, 00102$
	C$Introduction.c$110$6_0$141	= .
	.globl	C$Introduction.c$110$6_0$141
;Introduction.c:110: current_set = 0;
	ld	(hl), #0x00
00102$:
	C$Introduction.c$112$4_0$139	= .
	.globl	C$Introduction.c$112$4_0$139
;Introduction.c:112: load_set_tiles(current_set);
	ld	a, (_current_set)
	call	_load_set_tiles
	C$Introduction.c$115$1_0$136	= .
	.globl	C$Introduction.c$115$1_0$136
;Introduction.c:115: }
	C$Introduction.c$115$1_0$136	= .
	.globl	C$Introduction.c$115$1_0$136
	XG$load$0$0	= .
	.globl	XG$load$0$0
	jr	00106$
	.area _CODE
	.area _INITIALIZER
FIntroduction$__xinit_current_set$0_0$0 == .
__xinit__current_set:
	.db #0x00	; 0
FIntroduction$__xinit_timer$0_0$0 == .
__xinit__timer:
	.db #0x00	; 0
	.area _CABS (ABS)
