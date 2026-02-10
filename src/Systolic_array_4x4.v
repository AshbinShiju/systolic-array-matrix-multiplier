`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: Ashbin Shiju
// 
// Create Date: 16.01.2026 00:57:40
// Design Name: 
// Module Name: Systolic_array_4x4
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


module Systolic_array_4x4#(parameter W =8,parameter DIM =4)(
input clk,rst,start,
input signed [DIM*DIM*W-1:0]MatrixA, // A[0,0] :LSB , A[3,3] : MSB
input signed[DIM*DIM*W-1:0]MatrixB,
output reg signed [2*DIM*DIM*W-1:0]MatrixC,
output reg done
    );
    
localparam integer TOTAL_CYCLE = 3*DIM-2;
reg signed [W-1:0]mat_a [DIM-1:0][DIM-1:0];
reg  signed [W-1:0]mat_b [DIM-1:0][DIM-1:0]; 
reg [$clog2(TOTAL_CYCLE+1)-1:0]cycle_count; //Ceiling Logarithm
reg Active;

wire signed [W-1:0]   mat_a_bus[DIM-1:0][DIM:0];   // declared the wires to be slightly larger to catch the output of the last PE
wire signed [W-1:0]   mat_b_bus[DIM:0][DIM-1:0];
wire signed [2*W-1:0] mat_c_bus[DIM-1:0][DIM-1:0]; 
wire           valid_in_bus[DIM-1:0][DIM-1:0];
wire           valid_out_bus[DIM-1:0][DIM-1:0];

// =========================================================================
// PE Array Instantiation
// =========================================================================

genvar r_idx,c_idx;
    generate
        for(r_idx =0;r_idx<DIM;r_idx=r_idx+1)
            begin :row
            for(c_idx =0;c_idx<DIM;c_idx=c_idx+1)
                begin:column
                          Processing_Element #(.W(W)) PE (
                            .clk(clk),
                            .rst(rst),
                            .valid_in (valid_in_bus [r_idx][c_idx]),
                            .Ain      (mat_a_bus   [r_idx][c_idx]),
                            .Bin      (mat_b_bus   [r_idx][c_idx]),
                            .Aout     (mat_a_bus   [r_idx][c_idx+1]),
                            .Bout     (mat_b_bus   [r_idx+1][c_idx]),
                            .Cout     (mat_c_bus   [r_idx][c_idx]),
                            .valid_out(valid_out_bus[r_idx][c_idx])
                          );
                end
            end
    endgenerate
    
// =========================================================================
// Data Feeder Logic
// =========================================================================
    
 genvar i; // injection logic 
    generate
        for(i=0;i<DIM;i=i+1)
        begin:injection_logic
            assign mat_a_bus[i][0] = (Active && cycle_count>=i&&cycle_count<(DIM+i))? mat_a[i][cycle_count-i]:{W{1'b0}};
            assign mat_b_bus[0][i] = (Active && cycle_count>=i&&cycle_count<(DIM+i))? mat_b[cycle_count-i][i]:{W{1'b0}};
        end
    endgenerate
    
// =========================================================================
// Valid Signal Propagation
// =========================================================================
    
 genvar vr,vc;
    generate
        for(vr=0;vr<DIM;vr=vr+1)
            begin:row_valid_prop
                for(vc=0;vc<DIM;vc=vc+1)
                    begin:column_valid_prop
                        if(vr==0&&vc==0)
                            assign valid_in_bus[0][0]= (Active && cycle_count<DIM);
                        else if(vr==0)
                            assign valid_in_bus[vr][vc] = valid_out_bus[vr][vc-1];
                        else if(vc==0)
                            assign valid_in_bus[vr][vc] = valid_out_bus[vr-1][vc];
                        else //inner PE
                            assign valid_in_bus[vr][vc] = valid_out_bus[vr-1][vc] | valid_out_bus[vr][vc-1];
                    end
             end
    endgenerate


// =========================================================================
// Control Logic: Input Loading
// =========================================================================

integer r,c;
     always@(posedge clk or posedge rst)
     begin
     if(rst)
       begin
         for(r=0;r<DIM;r=r+1) 
        begin
            for(c=0;c<DIM;c=c+1)
            begin
                mat_a[r][c]<= 0; 
                mat_b[r][c]<= 0;
            end
        end
       end
      else if(start)
      begin
            for(r=0;r<DIM;r=r+1) 
            begin
                for(c=0;c<DIM;c=c+1)
                begin
                    mat_a[r][c]<= MatrixA[(r*DIM+c)*W+:W]; // using part select operator
                    mat_b[r][c]<= MatrixB[(r*DIM+c)*W+:W]; // Take W bits starting from start_index, going upwards     
                end
            end
        end
    end //always@(posedge clk or posedge rst)
    
    always@(posedge clk or posedge rst)
        begin
        if(rst)
            Active <= 0;
        else if(start)
            Active <= 1;
        else if(done)
            Active <= 0;
        end
    
    always@(posedge clk or posedge rst)
    begin
        if(rst)
            cycle_count<=0;
        else if(Active)
            if(cycle_count < TOTAL_CYCLE )
                cycle_count<=cycle_count+1;
        else 
            cycle_count<= 0;
    end
    
// =========================================================================
// Result Packing
// =========================================================================
    
    integer k,l;
    always@(posedge clk or posedge rst)
    begin
        if(rst)
        begin
            MatrixC <=0;
            done <=0;
        end
        else if(Active&& cycle_count==TOTAL_CYCLE)
        begin
            done <=1;
            for(k=0;k<DIM;k=k+1)
                begin
                    for(l=0;l<DIM;l=l+1)
                    begin
                       MatrixC[(k*DIM+l)*(2*W) +: (2*W)] <= mat_c_bus[k][l]; 
                    end
                end          
         end
    end

endmodule
