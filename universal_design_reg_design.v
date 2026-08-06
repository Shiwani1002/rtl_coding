
module dff(input d,clk,rst,output reg q);
  initial q=1'b1;
always@(posedge clk) 
    if(rst)q<=1'b0;
  else q<=d;
endmodule

module usr(input [1:0]s,input[3:0]i,rst,input sir,sil,clk,output reg[3:0]q);
  reg [3:0]w;
  parameter hold=2'b00,shiftright=2'b01,shiftleft=2'b10,parallel=2'b11;
  
  always@(*) begin
   
    case(s)
      hold: begin w[3]=q[3];w[2]=q[2];w[1]=q[1];w[0]=q[0];end
      shiftright:begin w[3]=sir;w[2]=q[3];w[1]=q[2];w[0]=q[1];
      end
      shiftleft:begin w[3]=q[2];w[2]=q[1];w[1]=q[0];w[0]=sil; end
      parallel: begin w[3]=i[3];w[2]=i[2];w[1]=i[1];w[0]=i[0];end
    endcase end
  dff dut3(.d(w[3]),.rst(rst[3]),.clk(clk),.q(q[3]));
  dff dut2(.d(w[2]),.rst(rst[2]),.clk(clk),.q(q[2]));
  dff dut1(.d(w[1]),.rst(rst[1]),.clk(clk),.q(q[1]));
  dff dut0(.d(w[0]),.rst(rst[0]),.clk(clk),.q(q[0]));                                                
  
  
endmodule
