rm -f PongCairoGames.gb PongCairoGames.ihx PongCairoGames.map *.asm *.lst *.o *.sym *.cdb *.adb

lcc -Wl-y -Wf--debug -c -o main.o main.c
lcc -Wl-y -Wf--debug -c -o Introduction.o Introduction.c
lcc -Wl-y -Wf--debug -c -o mapIntroduction.o mapIntroduction.c
lcc -Wl-y -Wf--debug -c -o setAnimation.o setAnimation.c

lcc -Wl-m -Wl-y -Wl-yt0x03 -Wl-yo32 -Wl-ya1 -Wf--debug -o PongCairoGames.gb \
  main.o \
  Introduction.o \
  mapIntroduction.o \
  setAnimation.o

