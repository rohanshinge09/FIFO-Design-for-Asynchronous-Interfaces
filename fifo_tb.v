module fifo_tb;

reg wr_clk = 0, rd_clk = 0;
reg wr_rst = 1, rd_rst = 1;
reg wr_en = 0, rd_en = 0;
reg [7:0] wr_data = 0;

wire [7:0] rd_data;
wire wr_full, rd_empty;

// Clock generation
always #5 wr_clk = ~wr_clk;   // 100 MHz
always #7 rd_clk = ~rd_clk;   // ~71 MHz

fifo uut (
    .wr_clk(wr_clk),
    .rd_clk(rd_clk),
    .wr_rst(wr_rst),
    .rd_rst(rd_rst),
    .wr_en(wr_en),
    .rd_en(rd_en),
    .wr_data(wr_data),
    .rd_data(rd_data),
    .wr_full(wr_full),
    .rd_empty(rd_empty)
);

initial begin
    $dumpfile("dump.vcd");
    $dumpvars(0, fifo_tb);

    // Reset
    #20;
    wr_rst = 0;
    rd_rst = 0;

    // Write 4 values
    repeat (4) begin
        @(posedge wr_clk);
        wr_en = 1;
        wr_data = wr_data + 1;

        @(posedge wr_clk);
        wr_en = 0;
    end

    // Wait before reading
    #30;

    // Read 4 values
    repeat (4) begin
        @(posedge rd_clk);
        rd_en = 1;

        @(posedge rd_clk);
        rd_en = 0;
    end

    #50;
    $finish;
end

// Monitor
initial begin
    $monitor("T=%0t WR_EN=%b WR_DATA=%d RD_EN=%b RD_DATA=%d FULL=%b EMPTY=%b",
             $time, wr_en, wr_data, rd_en, rd_data, wr_full, rd_empty);
end

endmodule
