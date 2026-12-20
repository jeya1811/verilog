module rst_sync #(
  parameter Sync_Stage= 2
)(
  input rst_in,
  input clk,
  output rst_out
);
  reg [Sync_Stage-1:0] rst_sync;
  assign rst_out= rst_sync[Sync_Stage-1];
  always @(posedge clk or posedge rst_in) begin
    if(rst_in!= 1'b0) begin
      rst_sync<= {Sync_Stage{1'b1}};
    end
    else begin
      rst_sync<= {rst_sync[Sync_Stage-2:0], rst_in};
    end
  end
endmodule
