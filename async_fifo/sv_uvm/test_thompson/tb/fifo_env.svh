// Toy4Joy_DV — Educational verification example
// Source: "Getting Started with UVM" by Michael Thompson / Verilab
// Author: Yilou Wang
// License: MIT

class fifo_env extends uvm_env;

   fifo_agent      agent;
   fifo_scoreboard sb;

   `uvm_component_utils(fifo_env)

   function new(string name, uvm_component parent);
      super.new(name, parent);
   endfunction: new

   function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      agent = fifo_agent::type_id::create("agent", this);
      sb    = fifo_scoreboard::type_id::create("sb",    this);
      `uvm_info(get_full_name(), "Build stage complete.", UVM_LOW)
   endfunction: build_phase

   function void connect_phase(uvm_phase phase);
      // Write monitor -> scoreboard write port
      agent.wr_monitor.item_collected_port.connect(sb.wr_packets_collected.analysis_export);
      // Read monitor  -> scoreboard read port
      agent.rd_monitor.item_collected_port.connect(sb.rd_packets_collected.analysis_export);
      `uvm_info(get_full_name(), "Connect phase complete.", UVM_LOW)
   endfunction: connect_phase

endclass: fifo_env
