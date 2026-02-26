# SV UVM Tests for Async FIFO

Four UVM testbench implementations targeting the same async FIFO DUT, each following a different book/project style. All run on Verilator.

## Test Comparison

| Test | Style | Key Feature | Source |
|------|-------|-------------|--------|
| `test_zhangqiang/` | Separate W/R agents | Dual agent architecture, virtual sequencer | Zhang Qiang "UVM Practice" |
| `test_salami/` | BFM-based | Bus Functional Model interface, coverage | Ray Salami "The UVM Primer" |
| `test_thompson/` | Unified interface | Clean modular design, sequence library | Michael Thompson / Verilab |
| `test_cvv/` | CVV layered (uvma/uvme/uvmt) | Production-grade, predictor + scoreboard | Core-V-Verif |

## Prerequisites

- Verilator v5.x+ with `--timing` support
- UVM library (set `UVM_ROOT` environment variable)

## Usage

```bash
export UVM_ROOT=/path/to/uvm-library

cd test_zhangqiang && make run
# or
cd test_salami && make run UVM_TEST=u_case1_test
# or
cd test_thompson && make run UVM_TEST=many_random_test
# or
cd test_cvv/sim/veri-sim && make all DV_SIMULATOR=verilator
```
