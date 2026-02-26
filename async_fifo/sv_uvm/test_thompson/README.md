# test_thompson — Getting Started with UVM

Clean, modular UVM testbench adapted from Michael Thompson's "Getting Started with UVM" (Verilab repo).

## Architecture

- **Unified interface** (`fifo_if`): single interface handling both write and read operations
- **Single agent**: `fifo_agent` with driver, monitor, sequencer
- **Sequence library**: `fifo_sequence_lib.svh` with multiple sequence types
- **Test library**: `fifo_test_lib.svh` with `base_test`, `many_random_test`, etc.

## Key Files

| File | Description |
|------|-------------|
| `tb/top.sv` | Top module: dual-clock generation, DUT instantiation |
| `tb/fifo_if.sv` | Unified FIFO interface |
| `tb/fifo_pkg.sv` | Package with parameters and includes |
| `tb/fifo_sequence_lib.svh` | Sequence library (random, directed) |
| `tb/fifo_test_lib.svh` | Test library with multiple test types |

## Run

```bash
export UVM_ROOT=/path/to/uvm-library
make run                               # runs many_random_test
make run UVM_TEST=base_test
make clean
```

## Source

Adapted from "Getting Started with UVM" by Michael Thompson, originally from the [GettingStartedWithUVM](https://github.com/michael-thompson-verilab/GettingStartedWithUVM) Verilab repository.
