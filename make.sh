rm -f PongCairoGames.gb PongCairoGames.ihx PongCairoGames.map *.asm *.lst *.o *.sym *.cdb *.adb

lcc -Wl-y -Wf--debug -c -o main.o main.c
lcc -Wl-y -Wf--debug -c -o Introduction.o Introduction.c
lcc -Wl-y -Wf--debug -c -o intro.o intro.c
lcc -Wl-y -Wf--debug -c -o set00.o set00.c
lcc -Wl-y -Wf--debug -c -o set01.o set01.c
lcc -Wl-y -Wf--debug -c -o set02.o set02.c
lcc -Wl-y -Wf--debug -c -o set03.o set03.c
lcc -Wl-y -Wf--debug -c -o set04.o set04.c
lcc -Wl-y -Wf--debug -c -o set05.o set05.c
lcc -Wl-y -Wf--debug -c -o set06.o set06.c
lcc -Wl-y -Wf--debug -c -o set07.o set07.c
lcc -Wl-y -Wf--debug -c -o set08.o set08.c
lcc -Wl-y -Wf--debug -c -o set09.o set09.c
lcc -Wl-y -Wf--debug -c -o set10.o set10.c
lcc -Wl-y -Wf--debug -c -o set11.o set11.c
lcc -Wl-y -Wf--debug -c -o set12.o set12.c
lcc -Wl-y -Wf--debug -c -o set13.o set13.c
lcc -Wl-y -Wf--debug -c -o set14.o set14.c
lcc -Wl-y -Wf--debug -c -o set15.o set15.c

lcc -Wl-m -Wl-y -Wl-yt0x03 -Wl-yo32 -Wl-ya1 -Wf--debug -o PongCairoGames.gb \
  main.o \
  Introduction.o \
  intro.o \
  set00.o \
  set01.o \
  set02.o \
  set03.o \
  set04.o \
  set05.o \
  set06.o \
  set07.o \
  set08.o \
  set09.o \
  set10.o \
  set11.o \
  set12.o \
  set13.o \
  set14.o \
  set15.o

