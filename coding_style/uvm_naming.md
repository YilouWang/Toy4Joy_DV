# UVM Naming Conventions

Naming conventions based on the
[core-v-verif](https://github.com/openhwgroup/core-v-verif) project style.

---

## 1. File Naming

| Layer       | Prefix   | Examples                                   |
|-------------|----------|--------------------------------------------|
| Agent       | `uvma_`  | `uvma_axi_pkg.sv`, `uvma_axi_drv.svh`     |
| Environment | `uvme_`  | `uvme_cv32e40x_pkg.sv`, `uvme_cv32e40x_env.svh` |
| Testbench   | `uvmt_`  | `uvmt_cv32e40x_tb.sv`, `uvmt_cv32e40x_base_test.svh` |

- Package entry files use `_pkg.sv` (compiled as a compilation unit).
- Include files use `.svh` (included inside a package).
- Interface and module files use `.sv`.
- File list manifests use `_pkg.flist`.

---

## 2. Class Naming

All UVM class names end with the `_c` suffix:

```systemverilog
class uvma_axi_agent_c extends uvm_agent;
class uvme_cv32e40x_env_c extends uvm_env;
class uvmt_cv32e40x_base_test_c extends uvm_test;
```

### Component Classes

| Role            | Pattern                        | Example                        |
|-----------------|--------------------------------|--------------------------------|
| Agent           | `uvma_<proto>_agent_c`         | `uvma_axi_agent_c`            |
| Driver          | `uvma_<proto>_drv_c`           | `uvma_axi_drv_c`              |
| Monitor         | `uvma_<proto>_mon_c`           | `uvma_axi_mon_c`              |
| Sequencer       | `uvma_<proto>_sqr_c`           | `uvma_axi_sqr_c`              |
| Coverage Model  | `uvma_<proto>_cov_model_c`     | `uvma_axi_cov_model_c`        |
| Logger          | `uvma_<proto>_logger_c`        | `uvma_axi_logger_c`           |
| Environment     | `uvme_<dut>_env_c`             | `uvme_cv32e40x_env_c`         |
| V-Sequencer     | `uvme_<dut>_vsqr_c`            | `uvme_cv32e40x_vsqr_c`        |
| Predictor       | `uvme_<dut>_prdr_c`            | `uvme_cv32e40x_prdr_c`        |
| Scoreboard      | `uvme_<dut>_sb_c`              | `uvme_cv32e40x_sb_c`          |
| Test            | `uvmt_<dut>_<name>_test_c`     | `uvmt_cv32e40x_compliance_test_c` |

### Object Classes

| Role            | Pattern                        | Example                        |
|-----------------|--------------------------------|--------------------------------|
| Config          | `uvma_<proto>_cfg_c`           | `uvma_axi_cfg_c`              |
| Context         | `uvma_<proto>_cntxt_c`         | `uvma_axi_cntxt_c`            |
| Sequence Item   | `uvma_<proto>_seq_item_c`      | `uvma_axi_seq_item_c`         |
| Transaction     | `uvma_<proto>_trn_c`           | `uvma_axi_trn_c`              |
| Random Vars     | `uvmt_<dut>_randvars_c`        | `uvmt_cv32e40x_randvars_c`    |
| Test Config     | `uvmt_<dut>_cfg_c`             | `uvmt_cv32e40x_cfg_c`         |

### Sequence Classes

| Scope     | Pattern                              | Example                              |
|-----------|--------------------------------------|--------------------------------------|
| Agent     | `uvma_<proto>_<name>_seq_c`          | `uvma_axi_random_seq_c`             |
| Env       | `uvme_<dut>_<name>_vseq_c`          | `uvme_cv32e40x_random_vseq_c`       |

---

## 3. Signal and Variable Naming

### RTL Signals (in interfaces)

```systemverilog
logic        clk;
logic        reset_n;        // Active-low reset
logic [31:0] addr;
logic [31:0] wdata;
logic [31:0] rdata;
logic        valid;
logic        ready;
```

- Use `snake_case` for all signals.
- Active-low signals use the `_n` suffix.
- Clock signals: `clk` or `<domain>_clk`.
- Reset signals: `reset_n` or `rst_n`.

### Class Members

```systemverilog
// Configuration and context objects
uvma_axi_cfg_c    cfg;
uvma_axi_cntxt_c  cntxt;

// Component handles
uvma_axi_drv_c    driver;
uvma_axi_mon_c    monitor;
uvma_axi_sqr_c    sequencer;

// TLM ports
uvm_analysis_port #(uvma_axi_trn_c)  mon_ap;
```

- Use descriptive `snake_case` names.
- Config object: `cfg`. Context object: `cntxt`.
- Virtual interface handles: `vif` or `<name>_vif`.

---

## 4. Package and Include Guard Naming

```systemverilog
// Package guard
`ifndef __UVMA_AXI_PKG_SV__
`define __UVMA_AXI_PKG_SV__
// ...
`endif // __UVMA_AXI_PKG_SV__

// Class guard
`ifndef __UVMA_AXI_AGENT_SVH__
`define __UVMA_AXI_AGENT_SVH__
// ...
`endif // __UVMA_AXI_AGENT_SVH__
```

- Double underscore prefix and suffix.
- All uppercase, matching the file name.

---

## 5. Directory and Path Naming

```
agents/
  axi_agent/          # One directory per protocol agent
    uvma_axi_pkg.sv
    uvma_axi_pkg.flist
    seq/               # Sequences subdirectory
    cov/               # Coverage subdirectory
env/
  uvme_cv32e40x_pkg.sv
  uvme_cv32e40x_pkg.flist
  vseq/                # Virtual sequences
  cov/                 # Environment-level coverage
tb/
  uvmt_cv32e40x_tb.sv
test/
  uvmt_cv32e40x_base_test.svh
```

- Environment variable for paths: `DV_UVMA_AXI_PATH`, `DV_UVME_PATH`.
- File lists reference these variables for portability.

---

## Quick Reference

```
uvma_  = agent-level (reusable)
uvme_  = environment-level (DUT-specific)
uvmt_  = testbench/test-level (DUT-specific)
_c     = class suffix
_pkg   = package file
_if    = interface
_vif   = virtual interface handle
_ap    = analysis port
_cfg   = configuration object
_cntxt = context object
_drv   = driver
_mon   = monitor
_sqr   = sequencer
_sb    = scoreboard
_prdr  = predictor
_vsqr  = virtual sequencer
_seq   = sequence
_vseq  = virtual sequence
```
