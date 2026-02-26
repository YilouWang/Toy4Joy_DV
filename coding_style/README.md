# Coding Style Guide

Guidelines and templates for writing UVM testbenches and SystemVerilog code
in the Toy4Joy_DV project. The conventions follow the
[core-v-verif](https://github.com/openhwgroup/core-v-verif) industry-standard
verification methodology.

---

## Contents

### Reference Documents

- **[UVM Naming Conventions](uvm_naming.md)** --
  File, class, signal, and directory naming rules. Covers the `uvma_` /
  `uvme_` / `uvmt_` prefix system and the `_c` class suffix convention.

- **[SystemVerilog Best Practices](sv_best_practices.md)** --
  Common coding pitfalls including `always_comb` vs `always @*`, blocking
  vs non-blocking assignments, packed/unpacked arrays, interface modports,
  constraint randomization gotchas, and Verilator-specific considerations.

- **[TB Architecture Guide](tb_architecture.md)** --
  UVM testbench architecture patterns: agent-based design, layered stimulus
  flow, configuration and factory patterns, virtual sequencers, and how the
  layers connect end-to-end.

### Template Code

- **[`uvm_template/`](uvm_template/)** --
  Skeleton UVM testbench code demonstrating the naming and structural
  conventions. Includes template agent, environment, testbench module, and
  test classes.

  ```
  uvm_template/
    agents/xx_agent/   -- Reusable protocol agent
    env/               -- DUT-specific environment
    tb/                -- Top-level testbench modules
    test/              -- UVM tests and configurations
  ```

  See [`uvm_template/README.md`](uvm_template/README.md) for details.

---

## Quick Start

1. Read [uvm_naming.md](uvm_naming.md) to understand the naming system.
2. Read [tb_architecture.md](tb_architecture.md) for the structural patterns.
3. Copy files from `uvm_template/` as a starting point for new agents or
   environments.
4. Consult [sv_best_practices.md](sv_best_practices.md) during code review
   or when debugging subtle issues.
