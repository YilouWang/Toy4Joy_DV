# SystemC Projects

Toy project to practice SystemC skills.

## Projects

### 1. FIFO Comparison (`fifo_comparison/`)

Including 4 fifos: normal fifo in signal level, FWFT fifo in signal level,
transaction-level fifo with sc_interface, transaction-level fifo with TLM.
In the testbench, you can easily see the advantages of TLM and high level communication.

- `ex_1a/` - Signal-level data generator and policer
- `ex_1b/` - Signal-level counter with BCD decoder
- `ex_2a/` - Signal-level FIFO with producer/consumer
- `ex_2b/` - Signal-level FWFT FIFO with producer/consumer
- `ex_3/` - Transaction-level FIFO with sc_interface
- `ex_4/` - Transaction-level FIFO with TLM
- `ex_5/` - Combined testbench comparing all FIFO implementations

### 2. NPU Modeling (`npu/`)

Model a NPU framework based on IPv4, consisting of CPU, IO, Memory, DMA,
and an accelerator.

- `ex_9_10/` - Main NPU example with CPU and accelerator
- `npu_common/` - Shared components (bus, memory, DMA, Ethernet, routing table, etc.)
- `config/` - Configuration files (LUT entries)
- `PCAP_samples/` - Sample PCAP files for simulation input
