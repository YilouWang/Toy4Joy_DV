// Toy4Joy_DV — Educational verification example
// Source: Core-V-Verif TB architecture (adapted for async FIFO)
// Author: Yilou Wang
// License: MIT


`ifndef __UVMA_WR_RD_IF_SV__
`define __UVMA_WR_RD_IF_SV__


interface uvma_wr_if (input logic clk, reset_n);

    import uvm_pkg::*;

    // Signals
    logic [7:0] data;
    logic en;
    logic full;

    // Control fields

    // procedural blocks

endinterface : uvma_wr_if


interface uvma_rd_if (input logic clk, reset_n);

    import uvm_pkg::*;

    // Signals
    logic [7:0] data;
    logic en;
    logic empty;

    // Control fields

    // procedural blocks

endinterface : uvma_rd_if


`endif // __UVMA_WR_RD_IF_SV__
