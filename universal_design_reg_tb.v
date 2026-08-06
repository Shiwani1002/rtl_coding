module ex;
  reg [1:0]s;
  reg[3:0]i,rst;
  reg sir,sil,clk;
  wire b;
  wire[3:0]q;
  usr duv(.s(s),.i(i),.sir(sir),.sil(sil),.clk(clk),.q(q),.rst(rst));
  initial begin i=4'b0101;clk=1; end
  always #1 clk=~clk;
  initial begin
   rst=4'b0000;
     s=2'b11;
    @(posedge clk)#0.5$display("%b",q);
     s=2'b00;
    @(posedge clk) #0.5$display("%b", q);
    @(posedge clk);
   s=2'b01;sir=1'b1;
    repeat(4) begin
      #0.5$display("%b %b",q, q[0]);
      @(posedge clk);end
    s=2'b10;sil=1'b1;
    repeat(4) begin
      #0.5$display("%b %b",q,q[3]);
      @(posedge clk); end
    $finish; end
  initial begin
    $dumpfile("vending_machine.vcd");
    $dumpvars(0, ex);
end
     endmodule
