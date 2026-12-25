CFLAGS ?= -O2

# Pick the build for the host machine: x64 or ARMv8
UNAME_M := $(shell uname -m)
ifeq ($(UNAME_M),x86_64)
CAKE_SCPOG = cake_scpog.S
else ifeq ($(UNAME_M),arm64)
CAKE_SCPOG = cake_scpog_arm8.S
else ifeq ($(UNAME_M),aarch64)
CAKE_SCPOG = cake_scpog_arm8.S
else
$(error Unsupported architecture $(UNAME_M): only x64 and ARMv8 are available)
endif

.PHONY: all clean

all: cake_scpog

cake_scpog: ../basis_ffi.c $(CAKE_SCPOG)
	$(CC) $(CFLAGS) ../basis_ffi.c $(CAKE_SCPOG) -o cake_scpog

clean:
	rm -fv cake_scpog
