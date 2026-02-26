// Toy4Joy_DV — Educational verification example
// Source: "The UVM Primer" by Ray Salami (adapted for Verilator)
// Author: Yilou Wang
// License: MIT

module top;
    import uvm_pkg::*;
    import af_pkg::*;
    `include "uvm_macros.svh"

    af_bfm bfm();

    `ifdef VERILATOR
    dut_wrapper #(
        .DATA_SIZE(FIFO_DATA_WIDTH),
        .ADDR_SIZE(FIFO_MEM_ADDR_WIDTH)
    ) dut_w (
        .w_data(bfm.w_data),
        .w_clk(bfm.w_clk),
        .w_rst(bfm.w_rst),
        .w_en(bfm.w_en),
        .w_full(bfm.w_full),

        .r_data(bfm.r_data),
        .r_clk(bfm.r_clk),
        .r_en(bfm.r_en),
        .r_empty(bfm.r_empty),
        .r_rst(bfm.r_rst)
    );
    `else
    async_fifo #(FIFO_DATA_WIDTH, FIFO_MEM_ADDR_WIDTH) dut(
        .w_data(bfm.w_data),
        .w_clk(bfm.w_clk),
        .w_rst(bfm.w_rst),
        .w_en(bfm.w_en),
        .w_full(bfm.w_full),

        .r_data(bfm.r_data),
        .r_clk(bfm.r_clk),
        .r_en(bfm.r_en),
        .r_empty(bfm.r_empty),
        .r_rst(bfm.r_rst)
    );
    `endif

    initial begin
        uvm_config_db #(virtual af_bfm)::set(null, "*", "bfm", bfm);
        run_test("u_case1_test");
    end

    `ifndef VERILATOR
    initial begin
        $dumpfile("af.vcd");
        $dumpvars();
    end
    `endif
endmodule
