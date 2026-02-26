// Toy4Joy_DV — Educational verification example
// Source: "Getting Started with UVM" by Michael Thompson / Verilab
// Author: Yilou Wang
// License: MIT
//
// Drives BOTH write side (from sequences) and read side (autonomously).

class fifo_driver extends uvm_driver #(fifo_packet);
   virtual fifo_if vif;

   `uvm_component_utils(fifo_driver)

   function new(string name, uvm_component parent);
      super.new(name, parent);
   endfunction: new

   function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      if(!uvm_config_db#(virtual fifo_if)::get(this, "", "vif", vif))
         `uvm_fatal("NOVIF", {"virtual interface must be set for: ", get_full_name(), ".vif"})
      `uvm_info(get_full_name(), "Build stage complete.", UVM_LOW)
   endfunction: build_phase

   virtual task run_phase(uvm_phase phase);
      // Initialize outputs
      vif.w_en   = 1'b0;
      vif.w_data = '0;
      vif.r_en   = 1'b0;
      fork
         reset_handler();
         write_drive();
         read_drive();
      join
   endtask: run_phase

   // Clears outputs whenever write reset is asserted
   virtual task reset_handler();
      forever begin
         @(negedge vif.w_rst);
         vif.w_en   = 1'b0;
         vif.w_data = '0;
         vif.r_en   = 1'b0;
      end
   endtask: reset_handler

   // Waits for reset, then drives write side from the sequencer
   virtual task write_drive();
      @(posedge vif.w_rst);
      forever begin
         seq_item_port.get_next_item(req);
         drive_write(req);
         seq_item_port.item_done();
      end
   endtask: write_drive

   virtual task drive_write(fifo_packet pkt);
      // Optional inter-transaction delay
      repeat(pkt.delay) @(posedge vif.w_clk);
      // Backpressure: wait if FIFO full
      while (vif.w_full) @(posedge vif.w_clk);
      // Drive at negedge so w_en/w_data are stable before the next posedge,
      // avoiding a race between coroutine and DUT always @(posedge) in
      // --timing (same approach as read_drive).
      @(negedge vif.w_clk);
      vif.w_en   = 1'b1;
      vif.w_data = pkt.data;
      @(negedge vif.w_clk);
      vif.w_en   = 1'b0;
      `uvm_info("DRV_WR", $sformatf("Wrote data = 0x%0h", pkt.data), UVM_HIGH)
   endtask: drive_write

   // Waits for read reset, then autonomously pops whenever FIFO is not empty.
   // Drive r_en at negedge r_clk so it is stable before the next posedge,
   // avoiding a race condition with the DUT's posedge-clocked always block.
   virtual task read_drive();
      @(posedge vif.r_rst);
      forever begin
         @(negedge vif.r_clk);
         vif.r_en = !vif.r_empty;
      end
   endtask: read_drive

endclass: fifo_driver
