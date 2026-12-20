module ff_sync #(
  parameter Width= 1,
  parameter Sync_Stage= 2
)(
  input clk, rst,
  input [Width-1:0] in,
  output [Width-1:0] out
);
  integer i;
  reg [Width-1:0] sync [Sync_Stage-1:0];
  assign out= sync[Sync_Stage-1];
  always @(posedge clk or posedge rst) begin
    if(rst!= 1'b0) begin
      for(i= 0; i< Sync_Stage; i= i+ 1) begin
        sync[i]<= 1'b0;
      end
    end
    else begin
      for(i= 0; i< Sync_Stage; i= i+ 1) begin
        if(i== 0) begin
          sync[i]<= in;
        end
        else begin
          sync[i]<= sync[i-1];
        end
      end
    end
  end
endmodule
