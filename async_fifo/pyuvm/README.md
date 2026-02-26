# PyUVM — Python UVM for Async FIFO

Python-based UVM verification using [PyUVM](https://github.com/pyuvm/pyuvm) + [cocotb](https://www.cocotb.org/).

## Architecture

- **Python testbench** (`tb/testbench.py`): UVM components (driver, monitor, scoreboard, coverage) in Python
- **BFM utilities** (`tb/async_fifo_utils.py`): `AsyncFifo` and `Async_fifo_Bfm` classes
- **SV wrapper** (`tb/simple_demo_tb_4_pyuvm.sv`): top-level module for cocotb integration
- **Coverage**: `input_Coverage` checking all-zero, all-one, one-hot patterns

## Key Differences from SV UVM

- No compilation step — Python is interpreted
- Uses cocotb for signal-level interaction
- Constraints expressed as Python code instead of SV `constraint` blocks
- Faster iteration cycle

## Run

```bash
pip install -r requirements.txt
make
```

## Prerequisites

- Verilator v5.x+
- Python 3.8+
- cocotb >= 1.8.0
- pyuvm >= 2.9.0
