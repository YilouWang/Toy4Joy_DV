# test_zhangqiang — UVM Practice by Zhang Qiang

UVM testbench with separate write and read agents, adapted from examples in "UVM Practice" (UVM实战).

## Architecture

- **Dual agents**: `w_agent` (write) + `r_agent` (read), each with driver/monitor/sequencer
- **Virtual sequencer**: coordinates W/R sequences
- **Scoreboard**: compares write data against read data
- **Tests**: `case0_test` (directed), `fifo_random_test` (random)

## Key Files

| File | Description |
|------|-------------|
| `tb/sv_tb_top.sv` | Top module: clock gen, DUT instantiation, interface binding |
| `tb/sv_fifo_interface.sv` | `fifo_w_if` and `fifo_r_if` interface definitions |
| `tb/sv_fifo_pkg.sv` | Package including all UVM class files |
| `tb/sv_base_test.svh` | Base test with build/connect/run phases |
| `tb/sv_fifo_agent.svh` | Write and read agent classes |

## Run

```bash
export UVM_ROOT=/path/to/uvm-2017
make run                          # runs case0_test
make run UVM_TEST=fifo_random_test  # runs random test
make clean
```

## Source

Adapted from "UVM Practice" (UVM实战) by Zhang Qiang, Chapter examples on agent-based testbench architecture.
