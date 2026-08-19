// ---------------------------------------------------
// Testbench for 16x8 FIFO
// Checks: reset, write, read, FIFO order, full, empty
// ---------------------------------------------------
`timescale 1ns/1ps

module fifo_tb;

    reg clk;
    reg reset;
    reg wr_en;
    reg rd_en;
    reg [7:0] data_in;
    wire [7:0] data_out;
    wire full;
    wire empty;

    integer i;

    // instantiate the FIFO
    fifo uut (
        .clk(clk),
        .reset(reset),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    // clock generation, 10ns period
    initial clk = 0;
    always #5 clk = ~clk;

    initial begin
        $display("---------- FIFO TEST START ----------");

        // initial values
        reset = 1;
        wr_en = 0;
        rd_en = 0;
        data_in = 0;

        // ---------------- TEST 1: RESET ----------------
        @(posedge clk);
        @(posedge clk);
        $display("TEST 1: After reset -> empty = %b (expect 1), full = %b (expect 0)", empty, full);
        reset = 0;

        // ---------------- TEST 2: WRITE 5 VALUES ----------------
        $display("\nTEST 2: Writing 5 values into FIFO");
        for (i = 1; i <= 5; i = i + 1) begin
            @(negedge clk);
            wr_en = 1;
            data_in = i * 10;     // 10, 20, 30, 40, 50
            $display("  wrote data = %d", data_in);
        end
        @(negedge clk);
        wr_en = 0;

        // ---------------- TEST 3: READ 5 VALUES BACK ----------------
        $display("\nTEST 3: Reading back values (should come out in same order - FIFO)");
        for (i = 1; i <= 5; i = i + 1) begin
            @(negedge clk);
            rd_en = 1;
            @(posedge clk);
            #1;
            $display("  read data = %d (expected %d)", data_out, i * 10);
        end
        @(negedge clk);
        rd_en = 0;
        $display("  empty flag = %b (expect 1)", empty);

        // ---------------- TEST 4: FILL FIFO COMPLETELY (FULL CHECK) ----------------
        $display("\nTEST 4: Filling FIFO with 16 values to check FULL condition");
        for (i = 0; i < 16; i = i + 1) begin
            @(negedge clk);
            wr_en = 1;
            data_in = i;
        end
        @(negedge clk);
        wr_en = 0;
        $display("  full flag = %b (expect 1)", full);

        // try writing one more time while full (should not be stored)
        @(negedge clk);
        wr_en = 1;
        data_in = 8'hFF;
        @(negedge clk);
        wr_en = 0;
        $display("  tried extra write while full (0xFF should be ignored)");

        // ---------------- TEST 5: EMPTY FIFO COMPLETELY ----------------
        $display("\nTEST 5: Reading all 16 values to check EMPTY condition");
        for (i = 0; i < 16; i = i + 1) begin
            @(negedge clk);
            rd_en = 1;
            @(posedge clk);
            #1;
            $display("  read data = %d (expected %d)", data_out, i);
        end
        @(negedge clk);
        rd_en = 0;
        $display("  empty flag = %b (expect 1)", empty);

        $display("\n---------- FIFO TEST DONE ----------");
        #20;
        $finish;
    end

endmodule
