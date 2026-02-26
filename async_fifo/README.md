# Async FIFO — DUT + Verification

A parameterized asynchronous FIFO with gray-code pointer synchronization, verified using multiple UVM methodologies.

## Design

The DUT (`dut/`) implements a classic dual-clock FIFO:

| Module | Purpose |
|--------|---------|
| `async_fifo.sv` | Top-level: wires all submodules |
| `fifo_mem.sv` | Dual-port RAM (async read, sync write) |
| `sync_2ff.sv` | 2-FF synchronizer for CDC |
| `empty_checker.sv` | Read-side empty flag (gray-code comparison) |
| `full_checker.sv` | Write-side full flag (gray-code comparison) |
| `simple_demo_tb.sv` | Wrapper module used by UVM testbenches |

**Parameters**: `DATA_SIZE=8`, `ADDR_SIZE=4` (16-deep FIFO)

## Verification Approaches

| Directory | Methodology | Source |
|-----------|-------------|--------|
| [sv_uvm/test_zhangqiang/](sv_uvm/test_zhangqiang/) | SV UVM — separate W/R agents | "UVM Practice" by Zhang Qiang |
| [sv_uvm/test_salami/](sv_uvm/test_salami/) | SV UVM — BFM-based | "The UVM Primer" by Ray Salami |
| [sv_uvm/test_thompson/](sv_uvm/test_thompson/) | SV UVM — clean modular | "Getting Started with UVM" by Michael Thompson / Verilab |
| [sv_uvm/test_cvv/](sv_uvm/test_cvv/) | SV UVM — CVV production style | Core-V-Verif TB architecture |
| [pyuvm/](pyuvm/) | PyUVM + cocotb | Python-based UVM |

All SV UVM tests run on **Verilator** (not commercial simulators).

## How to Run

```bash
# Set UVM library path
export UVM_ROOT=/path/to/uvm-library

# Pick any test and run
cd sv_uvm/test_zhangqiang && make run
cd sv_uvm/test_salami && make run
cd sv_uvm/test_thompson && make run
cd sv_uvm/test_cvv/sim/veri-sim && make all DV_SIMULATOR=verilator

# PyUVM
cd pyuvm && pip install -r requirements.txt && make
```
