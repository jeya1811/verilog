module handshake_sync #(
  parameter Width= 2,
  parameter Sync_Stage= 2
)(
  input clk_a, clk_b,
  input rst,
  input [Width-1:0] in,
  output reg [Width-1:0] out
);
  reg [Width-1:0] q;
  reg req, ack;
  reg [Sync_Stage-1:0] req_sync, ack_sync;
  always @(posedge clk_a or posedge rst) begin
    if(rst!= 1'b0) begin
      q<= {Width{1'b0}};
      req<= 1'b0;
      ack_sync<= {Sync_Stage{1'b0}};
    end
    else begin
      ack_sync<= {ack_sync[Sync_Stage-2:0], ack};
      if((ack_sync[Sync_Stage-1]== 1'b0)&& (req== 1'b0)) begin
        q<= in;
        req<= 1'b1;
      end
      else begin
        if(ack_sync[Sync_Stage-1]!= 1'b0) begin
          req<= 1'b0;
        end
      end
    end
  end
  always @(posedge clk_b or posedge rst) begin
    if(rst!= 1'b0) begin
      req_sync<= {Sync_Stage{1'b0}};
      ack<= 1'b0;
      out<= {Width{1'b0}};
    end
    else begin
      req_sync<= {req_sync[Sync_Stage-2:0], req};
      ack<= req_sync[Sync_Stage-1];
      if((ack!= 1'b0)&& (req_sync[Sync_Stage-1]!= 1'b0)) begin
        out<= q;
      end
    end
  end
endmodule
