// Toy4Joy_DV — Educational verification example
// Source: Core-V-Verif TB architecture (adapted for async FIFO)
// Author: Yilou Wang
// License: MIT

`ifndef __UVMA_WR_RD_BASE_SEQ_SVH__
`define __UVMA_WR_RD_BASE_SEQ_SVH__

class uvma_wr_rd_base_seq_c #(type SEQ_ITEM = uvm_sequence_item) extends uvm_sequence#(
    .REQ(SEQ_ITEM),
    .RSP(SEQ_ITEM)
);

    `uvm_object_utils(uvma_wr_rd_base_seq_c)
    `uvm_declare_p_sequencer(uvma_wr_rd_base_sqr_c #(SEQ_ITEM))

    extern function new(string name="uvma_wr_rd_base_seq");

endclass : uvma_wr_rd_base_seq_c


function uvma_wr_rd_base_seq_c::new(string name="uvma_wr_rd_base_seq");

    super.new(name);

endfunction : new


`endif // __UVMA_WR_RD_BASE_SEQ_SVH__
