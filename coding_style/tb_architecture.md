# UVM Testbench Architecture

A practical guide to structuring UVM testbenches using the agent-based
architecture pattern from the
[core-v-verif](https://github.com/openhwgroup/core-v-verif) project.

Reference implementation: [`uvm_template/`](uvm_template/)

---

## 1. Agent-Based Architecture

The testbench is organized into three layers, each with a clear
responsibility boundary:

```
+-----------------------------------------------------+
|  Test Layer (uvmt_)                                  |
|  - Test configuration & constraints                  |
|  - Top-level stimulus orchestration                  |
+-----------------------------------------------------+
|  Environment Layer (uvme_)                           |
|  - Virtual sequencer, predictor, scoreboard          |
|  - Instantiates and connects agents                  |
+-----------------------------------------------------+
|  Agent Layer (uvma_)                                 |
|  - Driver, monitor, sequencer, coverage, logger      |
|  - One agent per protocol / interface                |
+-----------------------------------------------------+
|  DUT + Testbench Module (uvmt_ .sv)                  |
|  - RTL instantiation, clock/reset generation         |
|  - Interface binding                                 |
+-----------------------------------------------------+
```

### Why Agent-Based?

- **Reusability**: Agents are protocol-specific, not DUT-specific. An AXI
  agent written for one project works on any DUT with an AXI port.
- **Composability**: The environment assembles agents like building blocks.
  Adding a new interface means adding one more agent instantiation.
- **Separation of concerns**: Stimulus generation (sequences) is decoupled
  from checking (scoreboard) and coverage collection.

---

## 2. Layered Stimulus Flow

```
Sequence  --->  Sequencer  --->  Driver  --->  DUT
                                                |
                                             Monitor
                                                |
                            Predictor  <--------+-------->  Scoreboard
                               |                               ^
                               +-------------------------------+
                                   (expected vs actual)
```

### Step by step:

1. **Sequence** generates `seq_item` transactions and sends them to the
   sequencer via `start_item()` / `finish_item()`.
2. **Sequencer** arbitrates between sequences and feeds items to the driver.
3. **Driver** converts abstract transactions into pin-level activity on the
   virtual interface.
4. **Monitor** observes the interface (passively) and broadcasts observed
   transactions through an analysis port.
5. **Predictor** receives monitor transactions, computes the expected DUT
   output using a reference model.
6. **Scoreboard** compares actual monitor output against predictor
   expectations.

### Template Reference

See the agent structure in
[`uvm_template/agents/xx_agent/uvma_xx_agent.svh`](uvm_template/agents/xx_agent/uvma_xx_agent.svh):

```systemverilog
class uvma_xx_agent_c extends uvm_agent;
    // Components: driver, monitor, sequencer, cov_model, logger
    // TLM ports:  drv_ap, mon_ap

    // Build phase: create components, retrieve config and vif
    // Connect phase: wire driver<->sequencer, connect analysis ports
endclass
```

---

## 3. Reusable vs Project-Specific Components

| Component         | Reusable? | Prefix   | Location              |
|-------------------|-----------|----------|-----------------------|
| Agent             | Yes       | `uvma_`  | `agents/<proto>/`     |
| Agent sequences   | Yes       | `uvma_`  | `agents/<proto>/seq/` |
| Environment       | No        | `uvme_`  | `env/`                |
| Virtual sequences | No        | `uvme_`  | `env/vseq/`           |
| Predictor         | No        | `uvme_`  | `env/`                |
| Scoreboard        | No        | `uvme_`  | `env/`                |
| Tests             | No        | `uvmt_`  | `test/`               |
| TB top module     | No        | `uvmt_`  | `tb/`                 |

**Guideline**: If a component only knows about a protocol (e.g., AXI, UART),
it belongs in the agent and is reusable. If it knows about the DUT (e.g.,
the expected behavior of a specific core), it belongs in the environment or
test layer.

---

## 4. Configuration Pattern

Each layer has its own configuration object that flows top-down:

```
uvmt_dutxx_cfg_c      (test-level knobs)
    |
    v
uvme_dutxx_cfg_c      (env-level config, contains agent configs)
    |
    +--> uvma_xx_cfg_c    (agent-level config)
    +--> uvma_yy_cfg_c
```

### Configuration Flow

1. **Test** creates `env_cfg` and `env_cntxt`, constrains them, and places
   them in `uvm_config_db`.
2. **Environment** retrieves `env_cfg`, extracts agent configs, and passes
   them down to agents.
3. **Agent** retrieves its own `cfg` and `cntxt` from the config database.

```systemverilog
// In the test (build_phase):
env_cfg = uvme_dutxx_cfg_c::type_id::create("env_cfg");
env_cfg.xx_agent_cfg.is_active = UVM_ACTIVE;
uvm_config_db#(uvme_dutxx_cfg_c)::set(this, "env", "cfg", env_cfg);

// In the environment (build_phase):
if (!uvm_config_db#(uvme_dutxx_cfg_c)::get(this, "", "cfg", cfg))
    `uvm_fatal("CFG", "Could not get env config")
uvm_config_db#(uvma_xx_cfg_c)::set(this, "xx_agent", "cfg", cfg.xx_agent_cfg);
```

### Template Reference

See
[`uvm_template/test/uvmt_dutxx_base_test.svh`](uvm_template/test/uvmt_dutxx_base_test.svh):

```systemverilog
class uvmt_dutxx_base_test_c extends uvm_test;
    uvmt_dutxx_cfg_c        test_cfg;
    uvme_dutxx_cfg_c        env_cfg;
    uvme_dutxx_cntxt_c      env_cntxt;
    // ...
endclass
```

---

## 5. Factory Pattern

The UVM factory enables test-level customization without modifying reusable
code:

```systemverilog
// Register with factory
class uvma_axi_drv_c extends uvm_driver;
    `uvm_component_utils(uvma_axi_drv_c)
    // ...
endclass

// Override in a test to inject custom behavior
class uvmt_my_test_c extends uvmt_dutxx_base_test_c;
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        // Replace the default AXI driver with a specialized one
        uvma_axi_drv_c::type_id::set_type_override(uvma_axi_err_drv_c::get_type());
    endfunction
endclass
```

**Best practices:**

- Always use `type_id::create()` (never `new`) for objects and components.
- Register every class with `\`uvm_component_utils` or
  `\`uvm_object_utils`.
- Use `set_type_override` for global replacement, `set_inst_override` for
  path-specific replacement.
- The `_begin` / `_end` form allows field automation:

  ```systemverilog
  `uvm_component_utils_begin(uvmt_dutxx_base_test_c)
      `uvm_field_object(test_cfg, UVM_ALL_ON)
  `uvm_component_utils_end
  ```

---

## 6. Virtual Sequencer and Virtual Sequences

The virtual sequencer sits in the environment and holds handles to all agent
sequencers. Virtual sequences run on the virtual sequencer and coordinate
stimulus across multiple agents:

```systemverilog
class uvme_dutxx_vsqr_c extends uvm_sequencer;
    uvma_xx_sqr_c  xx_sqr;
    uvma_yy_sqr_c  yy_sqr;
    // Assembled in env connect_phase
endclass

class uvme_dutxx_smoke_vseq_c extends uvm_sequence;
    `uvm_object_utils(uvme_dutxx_smoke_vseq_c)
    `uvm_declare_p_sequencer(uvme_dutxx_vsqr_c)

    task body();
        uvma_xx_write_seq_c  xx_seq;
        xx_seq = uvma_xx_write_seq_c::type_id::create("xx_seq");
        xx_seq.start(p_sequencer.xx_sqr);
    endtask
endclass
```

### Template Reference

See
[`uvm_template/env/uvme_dutxx_env.svh`](uvm_template/env/uvme_dutxx_env.svh)
where the virtual sequencer, predictor, and scoreboard are declared alongside
agent instances.

---

## 7. Putting It All Together

A minimal testbench brings everything together in the top-level module:

```systemverilog
module uvmt_dut_tb;
    // Clock and reset
    logic clk, reset_n;
    initial begin
        clk = 0;
        forever #5ns clk = ~clk;
    end

    // Interface instances
    axi_if  axi_if_inst (.clk(clk), .reset_n(reset_n));

    // DUT wrapper
    uvmt_dut_wrapper  dut_wrapper (
        .clk      (clk),
        .reset_n  (reset_n),
        .axi      (axi_if_inst)
    );

    // Pass interfaces to UVM
    initial begin
        uvm_config_db#(virtual axi_if)::set(null, "*", "axi_vif", axi_if_inst);
        run_test();
    end
endmodule
```

The testbench module files are in
[`uvm_template/tb/`](uvm_template/tb/).

---

## Summary Diagram

```
uvmt_dutxx_base_test_c
  |-- env_cfg, env_cntxt, test_cfg, test_randvars
  |-- default_vseq (runs on vsqr)
  |
  +-- uvme_dutxx_env_c
        |-- cfg, cntxt
        |-- vsqr  (virtual sequencer)
        |-- prdr  (predictor / reference model)
        |-- sb    (scoreboard)
        |-- cov   (environment-level coverage)
        |
        +-- uvma_xx_agent_c
        |     |-- cfg, cntxt, vif
        |     |-- driver, monitor, sequencer
        |     |-- cov_model, logger
        |     +-- mon_ap, drv_ap
        |
        +-- uvma_yy_agent_c
              |-- (same structure)
```
