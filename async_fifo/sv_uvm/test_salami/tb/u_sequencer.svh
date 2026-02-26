// Toy4Joy_DV — Educational verification example
// Source: "The UVM Primer" by Ray Salami (adapted for Verilator)
// Author: Yilou Wang
// License: MIT

`ifdef VERILATOR
class u_sequencer extends uvm_sequencer #(u_input_flow_sequence_item,u_input_flow_sequence_item);
`else
class u_sequencer extends uvm_sequencer #(u_input_flow_sequence_item);
`endif

    function new(string name, uvm_component parent);
        super.new(name, parent);
    endfunction

    `uvm_component_utils(u_sequencer)

endclass
