# cake_ddnnf

This repository contains CakeML proof checkers for knowledge compilation.

The `cake_ddnnf` tool here is a **work in progress** and its interface will likely change significantly.

For stability, the [scpog](scpog) folder contains `cake_scpog` which supports the SCPOG format.

## News

**Under development**

## Instructions

Running `make` will build `cake_ddnnf` for the host machine: `cake_ddnnf.S` on x64 machines and `cake_ddnnf_arm8.S` on ARMv8 machines (e.g., Apple silicon Macs).

Running `cake_ddnnf` with no arguments will print its help string (including provenance).

```
cake_ddnnf

Version details:
Fri Dec 25 16:57:33 2026 UTC

CakeML: 6ec64aac6083fbeb6a98b624601a2ddc118e6f93
HOL4:   b92a6db59ff2b41870fb3481adec0323bdb8803f
PolyML: Poly/ML 5.9.2 Release    RTS version: X86_64-5.9.2 (Git version v5.9.2-1-gccd3e371)

Usage:  cake_ddnnf [--] <CNF file> <BDNNF file> <proof file>
        cake_ddnnf --forward [--] <CNF file> <BDNNF file> <proof file>
        cake_ddnnf --backward [--] <CNF file> <BDNNF file>

Checks a d-DNNF circuit in BDNNF format against a CNF formula, projected to
the variables of its "c p show" lines if it has any, and prints the number
of models.

At most one of --forward and --backward can be given:
--forward checks only the proof that the circuit has every model of the
  formula, provided that it is decomposable.
--backward checks only the circuit: that it is a d-DNNF, and that all its
  models are models of the formula. It prints the count of the circuit.
```

The input formula should be in DIMACS format with `c p show ... 0` lines for the set of variables to be kept (union over all lines).
For formulas without such lines, all variables are considered to be in the projection set.
Weights are ignored: the count is always the number of models on the shown variables.

One of these is printed to stdout if the check succeeds:

- `s VERIFIED DDNNF, MODEL COUNT <n>`: the circuit is a d-DNNF (decomposable and deterministic), it has the same models as the formula on the shown variables, and there are `<n>` of them. For an unsatisfiable formula, `<n>` is 0.
- `s VERIFIED FORWARD PASS` (with `--forward`): if the circuit is decomposable, it has every model of the formula on the shown variables. That it is decomposable is not checked.
- `s VERIFIED BACKWARD PASS, CIRCUIT COUNT <n>` (with `--backward`): the circuit is a d-DNNF, all its models are models of the formula, and it has `<n>` models on the shown variables. The formula may have more.

A `--forward` and a `--backward` run that both succeed on the same formula and circuit are together as good as a run without a flag. They can run in parallel.

Errors are printed to stderr (in which case nothing will appear in stdout).

## Memory Configuration

It is possible to configure `cake_ddnnf`'s heap/stack usage.
This is required because CakeML fully manages its own memory in a formally verified way.
To expose these options, run `cake_ddnnf --h`.

```
usage: ./cake_ddnnf [--CML_HEAP_MIN=<n>] [--CML_HEAP_MAX=<n>] [--CML_STACK_SIZE=<n>] [--h] <program arguments ...>

This help message is printed by the C wrapper (basis_ffi.c) hosting the
CakeML program. It documents the wrapper's own flags only; it is NOT the
help for the underlying program itself, which receives all remaining
arguments unchanged.

The CakeML heap has two halves of the same size, which grow and shrink
together between the limits below; the whole heap is twice as large.

  --CML_HEAP_MIN=<n>    start with heap halves of <n> MiB (default: 128)
  --CML_HEAP_MAX=<n>    let the heap halves grow up to <n> MiB (default: 2048)
  --CML_STACK_SIZE=<n>  set the CakeML stack size to <n> MiB (default: 4096)
  --h                   print this wrapper help message and exit
```

The C wrapper `basis_ffi.c` is shared by all checkers in this repository.
