`timescale 1ns/1ps
module if_id(
    input if_valid,
    input [31:0]if_pc,
    input [31:0]if_pc_plus4,
    input [31:0]if_inst,
    input clk,
    input rst,//synchronous reset
    input flush,
    input stall,
    output reg [31:0]if_id_pc,
    output reg [31:0]if_id_pc_plus4,
    output [31:0]if_id_inst,
    output reg if_id_valid

);
assign if_id_inst=if_inst;
always@(posedge clk)begin
    if(rst)begin
        if_id_valid<=1'b0;
        if_id_pc<=32'b0;
        if_id_pc_plus4<=32'b0;
    end else begin
        if(flush) begin//when flush,clear valid and data
        if_id_valid<=1'b0;
        if_id_pc<=32'b0;
        if_id_pc_plus4<=32'b0;
        end else if(!stall)begin// when stall,keep the data;else pass the data
        if_id_valid<=if_valid;
        if_id_pc<=if_pc;
        if_id_pc_plus4<=if_pc_plus4;
    end
end
end
endmodule
