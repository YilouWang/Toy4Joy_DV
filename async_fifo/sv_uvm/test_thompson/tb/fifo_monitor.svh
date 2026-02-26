// Toy4Joy_DV — Educational verification example
// Source: "Getting Started with UVM" by Michael Thompson / Verilab
// Author: Yilou Wang
// License: MIT
//
// Single class configurable for write-side or read-side monitoring.
// Set monitor_mode = "write" or "read" via uvm_config_db before build.

class fifo_monitor extends uvm_monitor;
   virtual fifo_if vif;
   string          monitor_mode;  // "write" or "read"
   int             num_pkts;

   uvm_analysis_port #(fifo_packet) item_collected_port;

   `uvm_component_utils(fifo_monitor)

   function new(string name, uvm_component parent);
      super.new(name, parent);
   endfunction: new

   function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      if(!uvm_config_db#(string)::get(this, "", "monitor_mode", monitor_mode))
         `uvm_fatal("NOMODE", {"Need monitor_mode for: ", get_full_name()})
      if(!uvm_config_db#(virtual fifo_if)::get(this, "", "vif", vif))
         `uvm_fatal("NOVIF", {"virtual interface must be set for: ", get_full_name(), ".vif"})
      item_collected_port = new("item_collected_port", this);
      `uvm_info(get_full_name(), $sformatf("Build stage complete. Mode = %s", monitor_mode), UVM_LOW)
   endfunction: build_phase

   virtual task run_phase(uvm_phase phase);
      if (monitor_mode == "write")
         collect_write_data();
      else
         collect_read_data();
   endtask: run_phase

   // Captures write data at posedge w_clk.
   // The driver asserts w_en/w_data at negedge, so they are stable at posedge
   // and can be sampled directly without delayed-by-one-cycle tricks.
   // w_full is a DUT NBA output; use the PREVIOUS cycle's value (prev_full)
   // to match fifo_mem's pre-NBA view at the same posedge.
   virtual task collect_write_data();
      fifo_packet pkt;
      bit prev_full;
      prev_full = 1'b0;
      forever begin
         @(posedge vif.w_clk);
         if (vif.w_en && !prev_full) begin
            pkt = fifo_packet::type_id::create("pkt");
            pkt.data = vif.w_data;
            item_collected_port.write(pkt);
            num_pkts++;
            `uvm_info("MON_WR", $sformatf("Captured write data = 0x%0h", pkt.data), UVM_HIGH)
         end
         prev_full = vif.w_full;
      end
   endtask: collect_write_data

   // Captures read data on posedge r_clk when r_en && !r_empty.
   // The driver sets r_en at negedge, so it is stable at posedge.
   // At posedge, Verilator coroutines see pre-NBA values: r_data still
   // reflects fifo[current_r_ptr] (the item being consumed), which is
   // the correct value to record.
   virtual task collect_read_data();
      fifo_packet pkt;
      forever begin
         @(posedge vif.r_clk);
         if (vif.r_en && !vif.r_empty) begin
            $display("%0dns: MON_RD_DBG: r_data=0x%0h r_en=%0b r_empty=%0b",
                     $time, vif.r_data, vif.r_en, vif.r_empty);
            pkt = fifo_packet::type_id::create("pkt");
            pkt.data = vif.r_data;
            item_collected_port.write(pkt);
            num_pkts++;
            `uvm_info("MON_RD", $sformatf("Captured read  data = 0x%0h", pkt.data), UVM_HIGH)
         end
      end
   endtask: collect_read_data

   virtual function void report_phase(uvm_phase phase);
      `uvm_info(get_type_name(),
         $sformatf("REPORT: %s monitor collected %0d packets", monitor_mode, num_pkts), UVM_LOW)
   endfunction: report_phase

endclass: fifo_monitor
