# test_cvv — Core-V-Verif Style

Production-grade UVM testbench following the Core-V-Verif (CVV) methodology, with layered uvma/uvme/uvmt architecture.

## Architecture

This testbench follows the CVV convention of separating verification IP into three layers:

- **uvma** (Agent): reusable `uvma_wr_rd` agent with driver, monitor, sequencer, config, context
- **uvme** (Environment): DUT-specific `uvme_fifo` env with predictor, scoreboard, virtual sequencer, coverage
- **uvmt** (Testbench): top-level TB module, test classes, configuration

## Directory Structure

```
test_cvv/
├── uvma/uvma_wr_rd/     # Reusable write/read agent
│   ├── seq/             # Agent sequences
│   └── *.svh            # Agent components
├── uvme/                # FIFO-specific environment
│   └── vseq/            # Virtual sequences (random, reset)
├── uvmt/                # Testbench layer
│   ├── tb/              # TB module + interface
│   └── tests/           # Test classes
└── sim/                 # Makefiles
    ├── veri-sim/        # Verilator entry point
    ├── uvmt.mk          # Path configuration
    └── verilator.mk     # Verilator build rules
```

## Run

```bash
export UVM_ROOT=/path/to/uvm-library
cd sim/veri-sim
make all DV_SIMULATOR=verilator
make clean
```

## Source

Architecture adapted from [Core-V-Verif](https://github.com/openhwgroup/core-v-verif) cv32e40p testbench (Apache 2.0 license).
