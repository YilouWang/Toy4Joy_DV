// Toy4Joy_DV — Educational verification example
// Source: "Getting Started with UVM" by Michael Thompson / Verilab
// Author: Yilou Wang
// License: MIT

interface fifo_if(input logic w_clk, input logic r_clk);
   localparam DATA_SIZE = 8;

   // TB-driven signals
   logic                  w_rst;
   logic                  r_rst;
   logic                  w_en;
   logic                  r_en;
   logic [DATA_SIZE-1:0]  w_data;

   // DUT-driven signals
   `ifdef VERILATOR
   logic [DATA_SIZE-1:0]  r_data;
   logic                  w_full;
   logic                  r_empty;
   `else
   wire [DATA_SIZE-1:0]   r_data;
   wire                   w_full;
   wire                   r_empty;
   `endif

endinterface: fifo_if
