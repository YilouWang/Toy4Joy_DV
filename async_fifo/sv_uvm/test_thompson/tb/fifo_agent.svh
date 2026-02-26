// Toy4Joy_DV — Educational verification example
// Source: "Getting Started with UVM" by Michael Thompson / Verilab
// Author: Yilou Wang
// License: MIT
//
// Contains one driver (write+read), one write-side monitor, one read-side monitor.

class fifo_agent extends uvm_agent;

   fifo_sequencer sequencer;
   fifo_driver    driver;
   fifo_monitor   wr_monitor;
   fifo_monitor   rd_monitor;

   `uvm_component_utils(fifo_agent)

   function new(string name, uvm_component parent);
      super.new(name, parent);
   endfunction: new

   function void build_phase(uvm_phase phase);
      super.build_phase(phase);

      // Configure monitors before creating them
      uvm_config_db#(string)::set(this, "wr_monitor", "monitor_mode", "write");
      uvm_config_db#(string)::set(this, "rd_monitor", "monitor_mode", "read");

      sequencer  = fifo_sequencer::type_id::create("sequencer",  this);
      driver     = fifo_driver::type_id::create("driver",        this);
      wr_monitor = fifo_monitor::type_id::create("wr_monitor",   this);
      rd_monitor = fifo_monitor::type_id::create("rd_monitor",   this);

      `uvm_info(get_full_name(), "Build stage complete.", UVM_LOW)
   endfunction: build_phase

   function void connect_phase(uvm_phase phase);
      driver.seq_item_port.connect(sequencer.seq_item_export);
      `uvm_info(get_full_name(), "Connect stage complete.", UVM_LOW)
   endfunction: connect_phase

endclass: fifo_agent
