`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date: 07/21/2026 11:11:40 PM
// Design Name: 
// Module Name: call_system_dataflow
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

`timescale 1ns/1ps
module call_system_dataflow(
input wire clk,
input wire call_button,
input wire cancel_button,
output reg light_state
);

wire next_state;


assign next_state = call_button | (!(cancel_button)& light_state);//CHANGE

always @(posedge clk) begin
light_state <= next_state;
end

endmodule
