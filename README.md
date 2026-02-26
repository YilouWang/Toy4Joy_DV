<p align="center">
  <h1 align="center">Toy4Joy_DV</h1>
  <p align="center">
    <strong>Toy projects for learning Design Verification</strong>
  </p>
  <p align="center">
    <a href="#async-fifo">Async FIFO</a> &bull;
    <a href="#systemc">SystemC</a> &bull;
    <a href="#coding-style">Coding Style</a> &bull;
    <a href="#quick-start">Quick Start</a>
  </p>
</p>

---

A curated collection of **self-contained, open-source verification examples** — from RTL design to UVM testbenches — all running on [Verilator](https://github.com/verilator/verilator).

One DUT, multiple verification methodologies. Learn by comparing.

## What's Inside

```
Toy4Joy_DV/
├── async_fifo/          Async FIFO — one DUT, five ways to verify
│   ├── dut/                 RTL: gray-code CDC, dual-clock FIFO
│   ├── sv_uvm/              4 UVM testbenches (SV, on Verilator)
│   │   ├── test_zhangqiang/     Zhang Qiang "UVM Practice"
│   │   ├── test_salami/         Ray Salami "The UVM Primer"
│   │   ├── test_thompson/       Michael Thompson / Verilab
│   │   └── test_cvv/            Core-V-Verif production style
│   └── pyuvm/               PyUVM + cocotb (Python)
│
├── systemc/             SystemC modeling exercises
│   ├── fifo_comparison/     Signal-level vs TLM FIFO (5 examples)
│   └── npu/                 NPU framework (CPU, DMA, Ethernet, Accelerator)
│
├── coding_style/        DV coding conventions & templates
│   ├── uvm_template/        CVV-style UVM skeleton (clone & rename)
│   ├── uvm_naming.md        Naming conventions
│   ├── sv_best_practices.md SV coding pitfalls
│   └── tb_architecture.md   TB architecture patterns
│
├── verilator/           [submodule] Verilator (fork)
└── uvm-verilator/       [submodule] UVM library (fork)
```

## Async FIFO

The centerpiece: a parameterized **asynchronous FIFO** with gray-code pointer synchronization, verified five different ways.

| Approach | Style | What You'll Learn |
|----------|-------|-------------------|
| **test_zhangqiang** | Dual W/R agents | Agent architecture, virtual sequencer, separate clock domains |
| **test_salami** | BFM-based | Bus Functional Model pattern, coverage collection |
| **test_thompson** | Unified interface | Clean modular design, sequence library |
| **test_cvv** | CVV layered (uvma/uvme/uvmt) | Production-grade methodology, predictor + scoreboard |
| **pyuvm** | Python UVM | cocotb integration, rapid prototyping, BFM in Python |

### DUT Specs

| Parameter | Value |
|-----------|-------|
| Data width | 8 bits (configurable) |
| Depth | 16 entries (4-bit address) |
| Clock domains | Independent write / read clocks |
| CDC | 2-FF synchronizer + gray-code pointers |
| Modules | `async_fifo` `fifo_mem` `sync_2ff` `empty_checker` `full_checker` |

## SystemC

Two SystemC projects originally from [Toy4Joy_SystemC](https://github.com/YilouWang/Toy4Joy_SystemC):

- **FIFO Comparison** — 5 progressive examples: signal-level FIFO → FWFT FIFO → TLM FIFO → unified testbench
- **NPU Modeling** — IPv4 network processor: CPU, I/O, DMA, memory manager, accelerator, Ethernet links

## Coding Style

UVM coding conventions based on [Core-V-Verif](https://github.com/openhwgroup/core-v-verif) methodology:

- **`uvm_template/`** — Ready-to-clone skeleton: `uvma_xx_agent` → `uvme_dutxx_env` → `uvmt_dutxx_test`
- **`uvm_naming.md`** — File, class, signal naming conventions
- **`sv_best_practices.md`** — Common SystemVerilog pitfalls and Verilator-specific gotchas
- **`tb_architecture.md`** — Layered TB architecture, factory patterns, reusable vs project-specific components

## Quick Start

### Clone

```bash
git clone --recursive https://github.com/YilouWang/Toy4Joy_DV.git
cd Toy4Joy_DV
```

### Build Verilator (first time only)

```bash
cd verilator
autoconf && ./configure && make -j$(nproc)
cd ..
```

### Run a UVM Test

```bash
cd async_fifo/sv_uvm/test_zhangqiang
make run
```

All Makefiles auto-detect submodule paths. Override if needed:

```bash
VERILATOR_ROOT=/your/verilator UVM_ROOT=/your/uvm make run
```

### Run PyUVM

```bash
cd async_fifo/pyuvm
pip install -r requirements.txt
make
```

### Run SystemC

```bash
export SYSTEMC=/usr/local/systemc-2.3.3
cd systemc/fifo_comparison/ex_1a
make
```

## Prerequisites

| Tool | Required For | Version |
|------|-------------|---------|
| GCC (C++20) | Building Verilator | 10+ |
| Verilator | SV UVM tests | v5.x+ (included as submodule) |
| UVM library | SV UVM tests | included as submodule |
| Python 3.8+ | PyUVM tests | 3.8+ |
| cocotb + pyuvm | PyUVM tests | see `requirements.txt` |
| SystemC | SystemC examples | 2.3.3+ |

## References

| Source | Used In |
|--------|---------|
| Zhang Qiang, *UVM Practice* (UVM实战) | `test_zhangqiang` |
| Ray Salami, *The UVM Primer* | `test_salami` |
| Michael Thompson / Verilab, [Getting Started with UVM](https://github.com/michael-thompson-verilab/GettingStartedWithUVM) | `test_thompson` |
| OpenHW Group, [Core-V-Verif](https://github.com/openhwgroup/core-v-verif) | `test_cvv`, `coding_style` |
| CHIPS Alliance, [uvm-verilator](https://github.com/chipsalliance/uvm-verilator) | UVM library |

## License

MIT
