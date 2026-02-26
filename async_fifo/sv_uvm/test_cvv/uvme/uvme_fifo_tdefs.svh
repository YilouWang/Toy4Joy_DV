// Toy4Joy_DV — Educational verification example
// Source: Core-V-Verif TB architecture (adapted for async FIFO)
// Author: Yilou Wang
// License: MIT


`ifndef __UVME_FIFO_TDEFS_SVH__
`define __UVME_FIFO_TDEFS_SVH__

typedef uvma_wr_rd_agent_c #(uvma_wr_seq_item_c) write_agent_t;
typedef uvma_wr_rd_agent_c #(uvma_rd_seq_item_c) read_agent_t;

`endif  // __UVME_FIFO_TDEFS_SVH__
