// Toy4Joy_DV — Educational verification example
// Source: "Getting Started with UVM" by Michael Thompson / Verilab
// Author: Yilou Wang
// License: MIT
//
// FIFO is a pass-through: data read out must equal data written in, in order.
// Write monitor feeds wr_packets_collected; read monitor feeds rd_packets_collected.

class fifo_scoreboard extends uvm_scoreboard;
   uvm_tlm_analysis_fifo #(fifo_packet) wr_packets_collected;
   uvm_tlm_analysis_fifo #(fifo_packet) rd_packets_collected;

   fifo_packet wr_packet;
   fifo_packet rd_packet;

   int match_count;
   int mismatch_count;

   `uvm_component_utils(fifo_scoreboard)

   function new(string name, uvm_component parent);
      super.new(name, parent);
   endfunction: new

   function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      wr_packets_collected = new("wr_packets_collected", this);
      rd_packets_collected = new("rd_packets_collected", this);
      `uvm_info(get_full_name(), "Build stage complete.", UVM_LOW)
   endfunction: build_phase

   virtual task run_phase(uvm_phase phase);
      super.run_phase(phase);
      watcher();
   endtask: run_phase

   virtual task watcher();
      forever begin
         wr_packets_collected.get(wr_packet);
         rd_packets_collected.get(rd_packet);
         compare_data();
      end
   endtask: watcher

   virtual task compare_data();
      if (wr_packet.data !== rd_packet.data) begin
         `uvm_error(get_type_name(),
            $sformatf("MISMATCH: wrote 0x%0h, read 0x%0h", wr_packet.data, rd_packet.data))
         mismatch_count++;
      end else begin
         `uvm_info(get_type_name(),
            $sformatf("MATCH: data = 0x%0h", wr_packet.data), UVM_HIGH)
         match_count++;
      end
   endtask: compare_data

   virtual function void report_phase(uvm_phase phase);
      `uvm_info(get_type_name(),
         $sformatf("SCOREBOARD: matches = %0d, mismatches = %0d", match_count, mismatch_count),
         UVM_LOW)
   endfunction: report_phase

endclass: fifo_scoreboard
