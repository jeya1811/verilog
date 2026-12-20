module graycode_sync #(
  parameter Width= 2,
  parameter Sync_Stage= 2
)(
  input clk_a, clk_b,
  input rst,
  input [Width-1:0] in_ptr,
  output reg [Width-1:0] out_ptr
);
  integer i;
  wire [Width-1:0] in_ptr_gray, out_ptr_bin;
  reg [Width-1:0] q;
  reg [Width-1:0] q_sync [Sync_Stage-1:0];
  bin_to_gray #(
    .Width(Width)
  ) u_bin2gray(
    .in(in_ptr),
    .out(in_ptr_gray)
  );
  gray_to_bin #(
    .Width(Width)
  ) u_gray2bin(
    .in(q_sync[Sync_Stage-1]),
    .out(out_ptr_bin)
  );
  always @(posedge clk_a or posedge rst) begin
    if(rst!= 1'b0) begin
      q<= {Width{1'b0}};
    end
    else begin
      q<= in_ptr_gray;
    end
  end
  always @(posedge clk_b or posedge rst) begin
    if(rst!= 1'b0) begin
      out_ptr<= {Width{1'b0}};
      for(i= 0; i< Sync_Stage; i= i+ 1) begin
        q_sync[i]<= {Width{1'b0}};
      end
    end
    else begin
      out_ptr<= out_ptr_bin;
      for(i= 0; i< Sync_Stage; i= i+ 1) begin
        if(i== 0) begin
          q_sync[i]<= q;
        end
        else begin
          q_sync[i]<= q_sync[i-1];
        end
      end
    end
  end
endmodule

module bin_to_gray #(
  parameter Width= 2
)(
  input [Width-1:0] in,
  output [Width-1:0] out
);
  genvar i;
  generate
    for(i= 0; i< Width; i= i+ 1) begin
      if(i== Width-1) begin
        assign out[i]= in[i];
      end
      else begin
        assign out[i]= in[i]^ in[i+1];
      end
    end
  endgenerate
endmodule

module gray_to_bin #(
  parameter Width= 2
)(
  input [Width-1:0] in,
  output [Width-1:0] out
);
  genvar i;
  generate
    for(i= 0; i< Width; i= i+ 1) begin
      if(i== Width-1) begin
        assign out[i]= in[i];
      end
      else begin
        assign out[i]= in[i]^ out[i+1];
      end
    end
  endgenerate
endmodule
