FLAGS=-m32 -Os -flto=auto -ffast-math -fPIC -shared -Wl,--gc-sections -Wl,--no-undefined -Wl,-z,noexecstack
LIBS=-lm

gamei386.so: *.c *.h navlib/*.o makefile
	$(CC) $(FLAGS) *.c navlib/*.o $(LIBS) -o $@
	strip -g $@
	
clean:
	rm -f gamei386.so
