// Toy4Joy_DV — Educational verification example
// Source: "Getting Started with UVM" by Michael Thompson / Verilab
// Author: Yilou Wang
// License: MIT

module top;
   import uvm_pkg::*;
   import fifo_pkg::*;

   // Dual-clock generation (different frequencies for async FIFO testing)
   bit w_clk;
   bit r_clk;

   always #5ns  w_clk = ~w_clk;   // 100 MHz write clock
   always #7ns  r_clk = ~r_clk;   //  ~71 MHz read clock (intentionally different)

   // Interface instantiation - passes clocks in
   fifo_if vif(.w_clk(w_clk), .r_clk(r_clk));

   // DUT instantiation
   async_fifo #(
      .DATA_SIZE(FIFO_DATA_SIZE),
      .ADDR_SIZE(FIFO_ADDR_SIZE)
   ) dut (
      .w_clk  (w_clk),
      .w_rst  (vif.w_rst),
      .w_en   (vif.w_en),
      .w_data (vif.w_data),
      .w_full (vif.w_full),

      .r_clk  (r_clk),
      .r_rst  (vif.r_rst),
      .r_en   (vif.r_en),
      .r_data (vif.r_data),
      .r_empty(vif.r_empty)
   );

   // Reset sequence: assert both resets, release write first, then read
   initial begin
      vif.w_rst = 1'b0;
      vif.r_rst = 1'b0;
      vif.w_en  = 1'b0;
      vif.r_en  = 1'b0;
      #30ns;
      vif.w_rst = 1'b1;
      #14ns;
      vif.r_rst = 1'b1;
   end

   // UVM kickoff
   initial begin
      uvm_config_db#(virtual fifo_if)::set(uvm_root::get(), "*", "vif", vif);
      run_test();
   end

endmodule: top
