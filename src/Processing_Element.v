`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Ashbin Shiju
// 
// Create Date: 15.01.2026 23:43:07
// Design Name: 
// Module Name: Processing_Element
// Project Name: 
// Target Devices: 
// Tool Versions: 
// Description: 
// 
// Dependencies: 
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
//////////////////////////////////////////////////////////////////////////////////


module Processing_Element #(parameter W =8)(
input signed [W-1:0]Ain,Bin,
input clk,rst,valid_in,
output reg valid_out,
output reg signed [W-1:0]Aout,Bout,
output reg signed[2*W-1:0] Cout
    );
    always@(posedge clk or posedge rst)
    begin
    if(rst) 
       begin
        Cout <=0; 
        Aout <=0;
        Bout <=0;
        valid_out <=0;
        end
    else
         begin
         Aout <= Ain;
         Bout <= Bin;
         valid_out <= valid_in;   
    if(valid_in)
        Cout <= Cout + Ain*Bin;
        end
    end
endmodule