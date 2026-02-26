// Toy4Joy_DV — Educational verification example
// Source: "The UVM Primer" by Ray Salami (adapted for Verilator)
// Author: Yilou Wang
// License: MIT

module dut_wrapper #(
    parameter DATA_SIZE = 8,
    parameter ADDR_SIZE = 4
) (
    input logic                  w_clk,
    input logic                  w_rst,
    input logic                  w_en,
    input logic [DATA_SIZE-1:0]  w_data,
    output logic                 w_full,

    input logic                  r_clk,
    input logic                  r_rst,
    input logic                  r_en,
    output logic [DATA_SIZE-1:0] r_data,
    output logic                 r_empty
);

    async_fifo #(
        .DATA_SIZE(DATA_SIZE),
        .ADDR_SIZE(ADDR_SIZE)
    ) dut (
        .w_clk(w_clk),
        .w_rst(w_rst),
        .w_en(w_en),
        .w_data(w_data),
        .w_full(w_full),

        .r_clk(r_clk),
        .r_rst(r_rst),
        .r_en(r_en),
        .r_data(r_data),
        .r_empty(r_empty)
    );

endmodule
