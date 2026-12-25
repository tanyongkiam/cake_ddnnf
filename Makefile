CFLAGS ?= -O2

# Pick the build for the host machine: x64 or ARMv8
UNAME_M := $(shell uname -m)
ifeq ($(UNAME_M),x86_64)
CAKE_DDNNF = cake_ddnnf.S
else ifeq ($(UNAME_M),arm64)
CAKE_DDNNF = cake_ddnnf_arm8.S
else ifeq ($(UNAME_M),aarch64)
CAKE_DDNNF = cake_ddnnf_arm8.S
else
$(error Unsupported architecture $(UNAME_M): only x64 and ARMv8 are available)
endif

.PHONY: all clean

all: cake_ddnnf

cake_ddnnf: basis_ffi.c $(CAKE_DDNNF)
	$(CC) $(CFLAGS) basis_ffi.c $(CAKE_DDNNF) -o cake_ddnnf

clean:
	rm -fv cake_ddnnf
