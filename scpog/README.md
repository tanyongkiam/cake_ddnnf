# cake_scpog

The `cake_scpog` tool is a verified checker for SCPOG proofs.

An SCPOG file contains a circuit and a proof that the circuit represents all projected models of the input CNF.
See [scpog](https://github.com/rebryant/scpog) for the format and other tools.
The version of `cake_scpog` here is updated against the latest CakeML developments, and is significantly faster than the version in that (older) repo.
It may get upstreamed later.

## News

**Under development**

## Instructions

Running `make` will build `cake_scpog` for the host machine: `cake_scpog.S` on x64 machines and `cake_scpog_arm8.S` on ARMv8 machines (e.g., Apple silicon Macs).

Running `cake_scpog` with no arguments will print its help string (including provenance).

```
cake_scpog

Version details:
Fri Dec 25 16:56:39 2026 UTC

CakeML: 6ec64aac6083fbeb6a98b624601a2ddc118e6f93
HOL4:   b92a6db59ff2b41870fb3481adec0323bdb8803f
PolyML: Poly/ML 5.9.2 Release    RTS version: X86_64-5.9.2 (Git version v5.9.2-1-gccd3e371)

Usage:  cake_scpog <projected CNF formula file> <SCPOG file>

Run SCPOG proof checking
```

The input formula should be in DIMACS format with `c p show ... 0` lines for the set of variables to be kept (union over all lines).
For formulas without such lines, all variables are considered to be in the projection set.

One of these is printed to stdout if the proof is accepted:

- `s VERIFIED CPOG REPRESENTATION`: with its Skolem nodes read as true, the circuit has the same models as the formula on the shown variables, contains no other variables, and is decomposable and deterministic, so its models can be counted in one pass.
- `s VERIFIED UNSAT`: the formula is unsatisfiable.

Errors are printed to stderr (in which case nothing will appear in stdout).

## Memory Configuration

See analogous instructions in the parent directory.
