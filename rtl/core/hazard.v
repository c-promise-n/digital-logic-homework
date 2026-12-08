`timescale 1ns/1ps

module hazard(
input wire          clk,
input wire          id_ex_ctrl_mem_read,
input wire [4:0]    id_ex_rd,
input wire [4:0]    if_id_rs1_addr,
input wire [4:0]    if_id_rs2_addr,
input wire          redirect,
input wire          halt,


output reg          stall_if_id,
output reg          stall_id_ex,
output reg          stall_ex_mem,
output wire         flush_if_id,
output wire         flush_id_ex,
output wire         pc_write
);

    reg lwstall;
    always@(*)begin
    if(id_ex_ctrl_mem_read &&
    ((id_ex_rd==if_id_rs1_addr)||(id_ex_rd==if_id_rs2_addr)))begin
        lwstall      =   1'b1;
        stall_if_id  =   1'b1;
        stall_id_ex  =   1'b1;
        stall_ex_mem =   1'b1;
    end
    end
    assign flush_if_id = redirect;
    assign flush_id_ex = redirect |halt| lwstall;
    assign pc_write    =~(stall | halt);
endmodule
