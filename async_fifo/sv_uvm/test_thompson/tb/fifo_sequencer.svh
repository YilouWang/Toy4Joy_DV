// Toy4Joy_DV — Educational verification example
// Source: "Getting Started with UVM" by Michael Thompson / Verilab
// Author: Yilou Wang
// License: MIT

// Two type params needed under Verilator (IEEE 1800.2 only needs one)
`ifndef VERILATOR
class fifo_sequencer extends uvm_sequencer #(fifo_packet);
`else
class fifo_sequencer extends uvm_sequencer #(fifo_packet, fifo_packet);
`endif

   `uvm_component_utils(fifo_sequencer)

   function new(string name, uvm_component parent);
      super.new(name, parent);
   endfunction: new

endclass: fifo_sequencer
