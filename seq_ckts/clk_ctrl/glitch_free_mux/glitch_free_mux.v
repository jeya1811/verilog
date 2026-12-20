module glitch_free_mux #(
  parameter Sel_Line= 1
)(
  input rst,
  input [Sel_Line-1:0] sel,
  input [(2**Sel_Line)-1:0] clk_in,
  output clk_out
);
  integer i, j;
  localparam Clk_N= 2** Sel_Line;
  reg [1:0] rst_sync [Clk_N-1:0];
  reg [1:0] sel_sync [Clk_N-1:0];
  reg [1:0] en_sync [Clk_N-1:0];  
  reg [Clk_N-1:0] en_reg;
  reg [Clk_N-1:0] en_n;
  wire [Clk_N-1:0] sel_n;
  assign sel_n= 1'b1<< sel;
  assign clk_out= |(clk_in& en_reg);
  always @(*) begin
    for(i= 0; i< Clk_N; i= i+ 1) begin
      en_n[i]= 1'b1;
      for(j= 0; j< Clk_N; j= j+ 1) begin
        if(j!= i) begin
          en_n[i]= en_n[i]& ~en_reg[j];
        end
      end
    end
  end
  genvar idx;
  generate
    for(idx= 0; idx< Clk_N; idx= idx+ 1) begin
      always @(posedge clk_in[idx] or posedge rst) begin
        if(rst!= 1'b0) begin
          rst_sync[idx]<= 2'b11;
        end
        else begin
          rst_sync[idx]<= {rst_sync[idx][0], 1'b0};
        end
      end
    end
    for(idx= 0; idx< Clk_N; idx= idx+ 1) begin
      always @(posedge clk_in[idx] or posedge rst_sync[idx][1]) begin
        if(rst_sync[idx][1]!= 1'b0) begin
          sel_sync[idx]<= 'b0;
          en_sync[idx]<= 'b0;
        end
        else begin
          sel_sync[idx]<= {sel_sync[idx][0], sel_n[idx]};
          en_sync[idx]<= {en_sync[idx][0], en_n[idx]};
        end
      end
      always @(negedge clk_in[idx] or posedge rst_sync[idx][1]) begin
        if(rst_sync[idx][1]!= 1'b0) begin
          en_reg[idx]<= 'b0;
        end
        else begin
          en_reg[idx]<= sel_sync[idx][1]& en_sync[idx][1];
        end
      end
    end
  endgenerate
endmodule
