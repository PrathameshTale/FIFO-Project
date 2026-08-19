// ---------------------------------------------------
// Program: 16x8 FIFO Memory
// Description: A simple synchronous FIFO using a counter
//              to keep track of full/empty condition.
// ---------------------------------------------------

module fifo(
    input clk,
    input reset,          // active high reset (simple to understand)
    input wr_en,           // write enable
    input rd_en,           // read enable
    input [7:0] data_in,   // data to write
    output reg [7:0] data_out, // data read out
    output full,
    output empty
);

    // memory array : 16 locations, 8 bits each
    reg [7:0] mem [0:15];

    // write pointer and read pointer (4 bits since 2^4 = 16)
    reg [3:0] wr_ptr;
    reg [3:0] rd_ptr;

    // counter to track number of elements stored in FIFO
    reg [4:0] count;   // 5 bits so it can count up to 16

    // full when count = 16, empty when count = 0
    assign full  = (count == 16);
    assign empty = (count == 0);

    always @(posedge clk) begin
        if (reset) begin
            wr_ptr   <= 0;
            rd_ptr   <= 0;
            count    <= 0;
            data_out <= 0;
        end
        else begin

            // ---------------- WRITE OPERATION ----------------
            if (wr_en && !full) begin
                mem[wr_ptr] <= data_in;   // store data
                wr_ptr <= wr_ptr + 1;      // move write pointer

                // only increase count if we are not reading at same time
                if (!(rd_en && !empty))
                    count <= count + 1;
            end

            // ---------------- READ OPERATION ----------------
            if (rd_en && !empty) begin
                data_out <= mem[rd_ptr];   // read data
                rd_ptr <= rd_ptr + 1;       // move read pointer

                // only decrease count if we are not writing at same time
                if (!(wr_en && !full))
                    count <= count - 1;
            end

        end
    end

endmodule
