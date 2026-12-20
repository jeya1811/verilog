module mux_sync_without_recirculation #(
  parameter Width= 2,
  parameter Sync_Stage= 2
)(
  input clk_a, clk_b,
  input rst, en,
  input [Width-1:0] in,
  output reg [Width-1:0] out
);
  reg [Width-1:0] q;
  reg [Sync_Stage-1:0] en_sync;
  always @(posedge clk_a or posedge rst) begin
    if(rst!= 1'b0) begin
      q<= {Width{1'b0}};
    end
    else begin
      q<= in;
    end
  end
  always @(posedge clk_b or posedge rst) begin
    if(rst!= 1'b0) begin
      en_sync<= {Sync_Stage{1'b0}};
      out<= {Width{1'b0}};
    end
    else begin
      en_sync<= {en_sync[Sync_Stage-2:0], en};
      out<= (en_sync[Sync_Stage-1]!= 1'b0)? q: {Width{1'b0}};
    end
  end
endmodule

module mux_sync_with_recirculation #(
  parameter Width= 2,
  parameter Sync_Stage= 2
)(
  input clk_a, clk_b,
  input rst, en,
  input [Width-1:0] in,
  output reg [Width-1:0] out
);
  reg [Width-1:0] q;
  reg [Sync_Stage-1:0] en_sync;
  always @(posedge clk_a or posedge rst) begin
    if(rst!= 1'b0) begin
      q<= {Width{1'b0}};
    end
    else begin
      q<= in;
    end
  end
  always @(posedge clk_b or posedge rst) begin
    if(rst!= 1'b0) begin
      en_sync<= {Sync_Stage{1'b0}};
      out<= {Width{1'b0}};
    end
    else begin
      en_sync<= {en_sync[Sync_Stage-2:0], en};
      out<= (en_sync[Sync_Stage-1]!= 1'b0)? q: out;
    end
  end
endmodule
