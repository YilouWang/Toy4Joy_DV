# SystemVerilog Best Practices

Common coding pitfalls and recommendations for writing clean, portable
SystemVerilog for both simulation and Verilator.

---

## 1. `always_comb` vs `always @*`

**Prefer `always_comb`.**

```systemverilog
// BAD: legacy Verilog style
always @* begin
    out = a & b;
end

// GOOD: SystemVerilog style
always_comb begin
    out = a & b;
end
```

Key differences:

- `always_comb` fires once at time 0 even if no inputs change, ensuring
  outputs are initialized.
- `always_comb` disallows latches -- the compiler checks that every branch
  assigns every output. `always @*` silently infers latches.
- `always_comb` cannot contain blocking event controls (`@`, `wait`),
  making intent clear.
- Verilator treats both similarly but will warn on `always @*` with
  `--Wall`.

Also use `always_ff` for sequential logic and `always_latch` when a latch
is intentional:

```systemverilog
always_ff @(posedge clk or negedge reset_n) begin
    if (!reset_n)
        q <= '0;
    else
        q <= d;
end
```

---

## 2. Blocking vs Non-Blocking Assignments

| Context              | Use          | Operator |
|----------------------|--------------|----------|
| Combinational logic  | Blocking     | `=`      |
| Sequential logic     | Non-blocking | `<=`     |

```systemverilog
// Combinational -- blocking
always_comb begin
    sum = a + b;
    carry = (a & b) | (sum[WIDTH] & cin);
end

// Sequential -- non-blocking
always_ff @(posedge clk) begin
    q <= d;
    q_delayed <= q;
end
```

**Pitfall**: mixing blocking assignments in `always_ff` causes simulation
race conditions where the result depends on execution order.

```systemverilog
// BAD: race between q and q_delayed
always_ff @(posedge clk) begin
    q = d;              // q updates immediately
    q_delayed = q;      // gets new q, not old q
end
```

---

## 3. Packed vs Unpacked Arrays

```systemverilog
// Packed: contiguous bits, can be sliced as a vector
logic [3:0][7:0] packed_data;   // 32 bits total
assign byte0 = packed_data[0];  // OK: 8-bit slice

// Unpacked: array of independent elements
logic [7:0] unpacked_data [4];  // 4 separate 8-bit elements
// assign all_bits = unpacked_data; // ERROR: cannot treat as flat vector
```

**When to use which:**

| Use packed when...                     | Use unpacked when...                  |
|----------------------------------------|---------------------------------------|
| You need bit-slicing / casting         | Elements are independent              |
| Mapping to a bus or register           | You need a memory / RAM array         |
| Passing across module ports as vectors | Using associative or dynamic arrays   |

**Pitfall**: Verilator has stricter type checking than commercial simulators.
Mixing packed/unpacked in assignments or port connections often compiles in
VCS/Questa but fails in Verilator.

```systemverilog
// BAD: implicit packed-to-unpacked conversion
logic [31:0] flat;
logic [7:0] mem [4];
assign mem = flat;  // Works in some simulators, fails in Verilator

// GOOD: explicit conversion
always_comb begin
    for (int i = 0; i < 4; i++)
        mem[i] = flat[i*8 +: 8];
end
```

---

## 4. Interface and Modport Usage

Interfaces group related signals and reduce port-list boilerplate:

```systemverilog
interface axi_if (input logic clk, input logic reset_n);
    logic [31:0] awaddr;
    logic        awvalid;
    logic        awready;
    // ...

    modport master (
        output awaddr, awvalid,
        input  awready
    );

    modport slave (
        input  awaddr, awvalid,
        output awready
    );

    modport monitor (
        input awaddr, awvalid, awready
    );
endinterface
```

**Best practices:**

- Always define `modport`s to enforce signal direction at each port.
- Use a separate `monitor` modport (all inputs) for passive observation.
- In UVM testbenches, pass the interface via `uvm_config_db` as a virtual
  interface:

  ```systemverilog
  virtual axi_if axi_vif;
  uvm_config_db#(virtual axi_if)::set(null, "*", "axi_vif", axi_if_inst);
  ```

**Verilator consideration**: Verilator supports interfaces and modports but
does not support all dynamic features inside interfaces (e.g., tasks with
delays, clocking blocks). Keep interface definitions synthesizable.

---

## 5. Constraint Randomization Gotchas

### 5.1 Constraint Solver Ambiguity

```systemverilog
class my_txn_c extends uvm_sequence_item;
    rand bit [7:0] addr;
    rand bit [7:0] data;

    // BAD: solver may not distribute uniformly
    constraint c_addr { addr inside {[0:15]}; }

    // BETTER: explicit distribution when uniformity matters
    constraint c_addr_dist {
        addr dist { [0:3] := 1, [4:15] := 1 };
    }
endclass
```

### 5.2 Constraint Conflicts

```systemverilog
// BAD: conflicting constraints cause randomization failure
constraint c1 { x > 10; }
constraint c2 { x < 5; }
// randomize() returns 0, but often unchecked

// GOOD: always check randomization result
if (!txn.randomize())
    `uvm_fatal("RAND_FAIL", "Randomization failed for txn")
```

### 5.3 `rand` vs `randc`

- `rand`: standard random, may repeat values.
- `randc`: cyclic random, exhausts all values before repeating.
- `randc` has higher solver cost; use only when cycling is needed.

### 5.4 Soft Constraints

```systemverilog
// In the base class
constraint c_default { soft mode == NORMAL; }

// In the test -- overrides soft constraint without conflict
constraint c_test { mode == ERROR_INJECT; }
```

### 5.5 `pre_randomize()` and `post_randomize()`

Use these hooks for setup and fixup, but avoid side effects that make
debugging difficult:

```systemverilog
function void post_randomize();
    // Calculate derived fields after randomization
    parity = ^data;
endfunction
```

---

## 6. Verilator-Specific Considerations

### 6.1 Lint Warnings

Enable all warnings during development:

```bash
verilator --Wall -Wno-fatal ...
```

Common warnings to address (not suppress):

| Warning          | Meaning                                    |
|------------------|--------------------------------------------|
| `UNUSED`         | Unused signal or variable                  |
| `UNDRIVEN`       | Signal never driven                        |
| `WIDTH`          | Bit-width mismatch in expression           |
| `CASEINCOMPLETE` | `case` without `default`                   |
| `BLKSEQ`         | Blocking assignment in sequential block    |

### 6.2 Two-State vs Four-State

Verilator is a two-state simulator (`0`/`1` only, no `X`/`Z`).

- Do not rely on `X`-propagation for detecting uninitialized signals.
- Initialize all registers explicitly in reset logic.
- Use `bit` instead of `logic` for two-state intent (purely stylistic in
  Verilator but documents intent).

### 6.3 Unsupported Constructs

Verilator does not support some SystemVerilog constructs:

- **UDP** (User-Defined Primitives)
- **Deassign / force** (partial support)
- **Specify blocks / timing checks**
- **Some dynamic array methods** in certain contexts

Check the [Verilator manual](https://verilator.org/verilator_doc.html) for
the current support matrix.

### 6.4 `verilator public` Pragma

Use sparingly to expose internal signals for testbench access:

```systemverilog
logic [31:0] internal_counter /*verilator public*/;
```

Prefer structured DPI-C or trace-based approaches over widespread use of
`verilator public`.

---

## Quick Checklist

- [ ] Use `always_comb` / `always_ff` / `always_latch` (not `always @*`)
- [ ] Blocking (`=`) in combinational, non-blocking (`<=`) in sequential
- [ ] Explicit packed/unpacked conversions
- [ ] `modport` on every interface port connection
- [ ] `if (!obj.randomize()) \`uvm_fatal(...)` on every randomize call
- [ ] No reliance on `X`-propagation for correctness
- [ ] All registers initialized in reset
- [ ] `--Wall` clean in Verilator
