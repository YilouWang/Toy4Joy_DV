# test_salami — The UVM Primer by Ray Salami

UVM testbench using a Bus Functional Model (BFM) interface pattern, adapted from "The UVM Primer".

## Architecture

- **BFM interface** (`af_bfm`): encapsulates clock generation, reset, push/pop tasks
- **Single agent**: driver interacts through BFM, not raw signals
- **Coverage**: functional coverage collector (disabled under Verilator due to limitations)
- **Scoreboard**: prediction-based comparison
- **DUT wrapper**: Verilator-compatible wrapper (`dut_wrapper.sv`)

## Key Files

| File | Description |
|------|-------------|
| `tb/top.sv` | Top module with BFM instantiation |
| `tb/af_bfm.sv` | Bus Functional Model interface |
| `tb/dut_wrapper.sv` | DUT wrapper for Verilator |
| `tb/af_pkg.sv` | Package with parameters and includes |
| `tb/u_env.svh` | Environment connecting all components |

## Run

```bash
export UVM_ROOT=/path/to/uvm-library
make run                          # runs u_case1_test
make run UVM_TEST=u_case1_test
make clean
```

## Source

Adapted from "The UVM Primer" by Ray Salami, demonstrating BFM-based UVM architecture.
