`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 03.02.2026 20:59:01
// Design Name: 
// Module Name: Systollic_array_TB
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


module Systollic_array_TB;
    localparam W   = 8;
    localparam DIM = 4;
    reg clk;
    reg rst;
    reg start;

    reg signed  [DIM*DIM*W-1:0] MatrixA;
    reg signed  [DIM*DIM*W-1:0] MatrixB;
    wire [2*DIM*DIM*W-1:0] MatrixC;
    wire done;

    Systolic_array_4x4 #(
        .W(W),
        .DIM(DIM)
    ) dut (
        .clk(clk),
        .rst(rst),
        .start(start),
        .MatrixA(MatrixA),
        .MatrixB(MatrixB),
        .MatrixC(MatrixC),
        .done(done)
    );
    
    always #5 clk = ~clk; //100Mhz
    
    integer i,j;
    initial
        begin
        clk   = 0;
        rst   = 1;
        start = 0;
        MatrixA = 0;
        MatrixB = 0;
        
        #20 rst =0;
 //TESTCASE 1            
          // A matrix
            MatrixA[(0*DIM+0)*W +: W] = 1;
            MatrixA[(0*DIM+1)*W +: W] = 2;
            MatrixA[(0*DIM+2)*W +: W] = 0;
            MatrixA[(0*DIM+3)*W +: W] = 1;
            
            MatrixA[(1*DIM+0)*W +: W] = 3;
            MatrixA[(1*DIM+1)*W +: W] = 1;
            MatrixA[(1*DIM+2)*W +: W] = 2;
            MatrixA[(1*DIM+3)*W +: W] = 2;
            
            MatrixA[(2*DIM+0)*W +: W] = 0;
            MatrixA[(2*DIM+1)*W +: W] = 1;
            MatrixA[(2*DIM+2)*W +: W] = 1;
            MatrixA[(2*DIM+3)*W +: W] = 0;
            
            MatrixA[(3*DIM+0)*W +: W] = 2;
            MatrixA[(3*DIM+1)*W +: W] = 0;
            MatrixA[(3*DIM+2)*W +: W] = 1;
            MatrixA[(3*DIM+3)*W +: W] = 3;
            
            // B matrix
            MatrixB[(0*DIM+0)*W +: W] = 1;
            MatrixB[(0*DIM+1)*W +: W] = 0;
            MatrixB[(0*DIM+2)*W +: W] = 2;
            MatrixB[(0*DIM+3)*W +: W] = 1;
            
            MatrixB[(1*DIM+0)*W +: W] = 0;
            MatrixB[(1*DIM+1)*W +: W] = 1;
            MatrixB[(1*DIM+2)*W +: W] = 1;
            MatrixB[(1*DIM+3)*W +: W] = 0;
            
            MatrixB[(2*DIM+0)*W +: W] = 1;
            MatrixB[(2*DIM+1)*W +: W] = 1;
            MatrixB[(2*DIM+2)*W +: W] = 0;
            MatrixB[(2*DIM+3)*W +: W] = 2;
            
            MatrixB[(3*DIM+0)*W +: W] = 2;
            MatrixB[(3*DIM+1)*W +: W] = 0;
            MatrixB[(3*DIM+2)*W +: W] = 1;
            MatrixB[(3*DIM+3)*W +: W] = 1;   
            
            start = 1;
            #10;
            start = 0;
            wait(done);
        // -------------------------------------------------
        // Display result
        // -------------------------------------------------
        $display("\n===== RESULT MATRIX C (TESTCASE 1) =====");
        for (i = 0; i < DIM; i = i + 1) begin
            for (j = 0; j < DIM; j = j + 1) begin
                $write("%4d ",
                  $signed(MatrixC[(i*DIM + j)*(2*W) +: (2*W)])
                );
            end
            $write("\n");
        end
        $display("===========================\n");
 
            #10 rst =1;
            #10 rst =0;

   //TESTCASE 2
        
       // -------- Matrix A --------
            MatrixA[(0*DIM+0)*W +: W] = 12;
            MatrixA[(0*DIM+1)*W +: W] = 45;
            MatrixA[(0*DIM+2)*W +: W] = 78;
            MatrixA[(0*DIM+3)*W +: W] = 23;
            
            MatrixA[(1*DIM+0)*W +: W] = 67;
            MatrixA[(1*DIM+1)*W +: W] = 34;
            MatrixA[(1*DIM+2)*W +: W] = 90;
            MatrixA[(1*DIM+3)*W +: W] = 11;
            
            MatrixA[(2*DIM+0)*W +: W] = 25;
            MatrixA[(2*DIM+1)*W +: W] = 88;
            MatrixA[(2*DIM+2)*W +: W] = 14;
            MatrixA[(2*DIM+3)*W +: W] = 56;
            
            MatrixA[(3*DIM+0)*W +: W] = 91;
            MatrixA[(3*DIM+1)*W +: W] = 17;
            MatrixA[(3*DIM+2)*W +: W] = 63;
            MatrixA[(3*DIM+3)*W +: W] = 29;
            
            // -------- Matrix B --------
            MatrixB[(0*DIM+0)*W +: W] = 54;
            MatrixB[(0*DIM+1)*W +: W] = 21;
            MatrixB[(0*DIM+2)*W +: W] = 87;
            MatrixB[(0*DIM+3)*W +: W] = 32;
            
            MatrixB[(1*DIM+0)*W +: W] = 19;
            MatrixB[(1*DIM+1)*W +: W] = 76;
            MatrixB[(1*DIM+2)*W +: W] = 44;
            MatrixB[(1*DIM+3)*W +: W] = 95;
            
            MatrixB[(2*DIM+0)*W +: W] = 68;
            MatrixB[(2*DIM+1)*W +: W] = 13;
            MatrixB[(2*DIM+2)*W +: W] = 59;
            MatrixB[(2*DIM+3)*W +: W] = 27;
            
            MatrixB[(3*DIM+0)*W +: W] = 41;
            MatrixB[(3*DIM+1)*W +: W] = 92;
            MatrixB[(3*DIM+2)*W +: W] = 18;
            MatrixB[(3*DIM+3)*W +: W] = 64;
            
            start = 1;
            #10;
            start = 0;
            wait(done);
            
        // -------------------------------------------------
        // Display result
        // -------------------------------------------------
        $display("\n===== RESULT MATRIX C (TESTCASE 2) =====");
        for (i = 0; i < DIM; i = i + 1) begin
            for (j = 0; j < DIM; j = j + 1) begin
                $write("%6d ",
                  $signed(MatrixC[(i*DIM + j)*(2*W) +: (2*W)])
                );
            end
            $write("\n");
        end
        $display("===========================\n");
 
            #10 rst =1;
            #10 rst =0;
  
 //TESTCASE 3      
        // -------- Matrix A --------
            MatrixA[(0*DIM+0)*W +: W] =  12;
            MatrixA[(0*DIM+1)*W +: W] =  -7;
            MatrixA[(0*DIM+2)*W +: W] =  25;
            MatrixA[(0*DIM+3)*W +: W] =  -3;
            
            MatrixA[(1*DIM+0)*W +: W] =  -4;
            MatrixA[(1*DIM+1)*W +: W] =  18;
            MatrixA[(1*DIM+2)*W +: W] =  -9;
            MatrixA[(1*DIM+3)*W +: W] =  11;
            
            MatrixA[(2*DIM+0)*W +: W] =  20;
            MatrixA[(2*DIM+1)*W +: W] =  -6;
            MatrixA[(2*DIM+2)*W +: W] = -14;
            MatrixA[(2*DIM+3)*W +: W] =   8;
            
            MatrixA[(3*DIM+0)*W +: W] =  -5;
            MatrixA[(3*DIM+1)*W +: W] =  13;
            MatrixA[(3*DIM+2)*W +: W] =   7;
            MatrixA[(3*DIM+3)*W +: W] = -10;
            
            // -------- Matrix B --------
            MatrixB[(0*DIM+0)*W +: W] =   6;
            MatrixB[(0*DIM+1)*W +: W] =  -3;
            MatrixB[(0*DIM+2)*W +: W] =  12;
            MatrixB[(0*DIM+3)*W +: W] =  -4;
            
            MatrixB[(1*DIM+0)*W +: W] =  -8;
            MatrixB[(1*DIM+1)*W +: W] =  15;
            MatrixB[(1*DIM+2)*W +: W] =  -5;
            MatrixB[(1*DIM+3)*W +: W] =   9;
            
            MatrixB[(2*DIM+0)*W +: W] =  10;
            MatrixB[(2*DIM+1)*W +: W] =  -6;
            MatrixB[(2*DIM+2)*W +: W] =   4;
            MatrixB[(2*DIM+3)*W +: W] =  -7;
            
            MatrixB[(3*DIM+0)*W +: W] =  -2;
            MatrixB[(3*DIM+1)*W +: W] =  11;
            MatrixB[(3*DIM+2)*W +: W] =  -9;
            MatrixB[(3*DIM+3)*W +: W] =   5;
      //  #10;
        start = 1;
        #10;
        start = 0;
        wait(done);

        // -------------------------------------------------
        // Display result
        // -------------------------------------------------
        $display("\n===== RESULT MATRIX C (TESTCASE 3)=====");
        for (i = 0; i < DIM; i = i + 1) begin
            for (j = 0; j < DIM; j = j + 1) begin
                $write("%6d ",
                  $signed(MatrixC[(i*DIM + j)*(2*W) +: (2*W)])
                );
            end
            $write("\n");
        end
        $display("===========================\n");

        #20;
        $finish;
    end

endmodule
