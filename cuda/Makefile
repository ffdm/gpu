PROGRAMS := $(basename $(wildcard *.cu))

.PHONY: all run clean

all: $(PROGRAMS)

%: %.cu
	nvcc $< -o $@

run: $(PROGRAMS)
	@for program in $(PROGRAMS); do ./$$program; done

%.run: %
	./$<

clean:
	rm -f $(PROGRAMS)
