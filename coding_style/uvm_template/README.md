# UVM Template Code

Template code demonstrating the UVM coding style used in the
[core-v-verif](https://github.com/openhwgroup/core-v-verif) project.

## Directory Structure

```
uvm_template/
  agents/xx_agent/   -- Reusable protocol agent (uvma_ prefix)
  env/               -- DUT-specific environment   (uvme_ prefix)
  tb/                -- Top-level testbench modules (uvmt_ prefix)
  test/              -- UVM tests and configs       (uvmt_ prefix)
```

## Key Concepts

- **Agents** are fully reusable across projects. They encapsulate a driver,
  monitor, sequencer, coverage model, and logger for a single protocol or
  interface.
- **Env** is DUT-specific. It instantiates agents, a predictor, scoreboard,
  coverage model, and a virtual sequencer that orchestrates cross-agent
  sequences.
- **TB** contains the SystemVerilog top-level module, the DUT wrapper, and
  the testbench interface.
- **Test** contains UVM test classes, configuration objects, and random
  variable holders.

## Naming Convention Summary

| Prefix   | Scope           | Example                    |
|----------|-----------------|----------------------------|
| `uvma_`  | Agent           | `uvma_xx_agent_c`          |
| `uvme_`  | Environment     | `uvme_dutxx_env_c`         |
| `uvmt_`  | TB / Test       | `uvmt_dutxx_base_test_c`   |

All class names use the `_c` suffix.

See the parent directory's [uvm_naming.md](../uvm_naming.md) for the full
naming convention guide.
