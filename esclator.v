//automatic_escalator_system//
module escalator(input clk,rst,[3:0]object,output reg[4:0]up);

parameter max_steps=20;

reg escalator_on;

always @(posedge clk)begin
if(rst)begin
escalator_on<=1'b0;
end
else begin
if(object>0)
escalator_on<=1'b1;
else
escalator_on<=1'b0;
end
end

always @(posedge clk)
begin
if(rst)begin
up<=1'b0;
end
else if(escalator_on)begin
if(up<max_steps)
up<=up+1;
else
up<=up;
end
else begin
up<=up;
end
end
endmodule



