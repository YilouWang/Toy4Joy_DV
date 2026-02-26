// Toy4Joy_DV — Educational verification example
// Simple wrapper module instantiating async FIFO for UVM testbenches
// Author: Yilou Wang
// License: MIT

module simple_demo_tb(
    input logic w_clk, w_rst, w_en,
    input logic r_clk, r_rst, r_en,
    input logic [7 : 0] w_data,
    output logic [7 : 0] r_data,
    output logic w_full, r_empty
);

    parameter DATA_SIZE = 8;
    parameter ADDR_SIZE = 4;

    async_fifo #(
        .DATA_SIZE(DATA_SIZE),
        .ADDR_SIZE(ADDR_SIZE)
    ) dut (
        .w_full(w_full),
        .w_en(w_en),
        .w_clk(w_clk),
        .w_rst(w_rst),
        .w_data(w_data),

        .r_empty(r_empty),
        .r_en(r_en),
        .r_clk(r_clk),
        .r_rst(r_rst),
        .r_data(r_data)
    );

endmodule
