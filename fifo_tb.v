
`timescale 1ns/1ps

module fifo_tb;

    reg clk, rst;
    reg wr_en, rd_en;
    reg [7:0] data_in;

    wire [7:0] data_out;
    wire full, empty;

    integer errors = 0;

    fifo uut (
        .clk(clk),
        .rst(rst),
        .wr_en(wr_en),
        .rd_en(rd_en),
        .data_in(data_in),
        .data_out(data_out),
        .full(full),
        .empty(empty)
    );

    // Clock generation
    always #5 clk = ~clk;

    // Write task
    task write_data;
        input [7:0] value;
        begin
            @(negedge clk);
            wr_en = 1;
            data_in = value;

            @(posedge clk);
            #1;

            @(negedge clk);
            wr_en = 0;
        end
    endtask

    // Read and compare task
    task read_data;
        input [7:0] expected;
        begin
            @(negedge clk);
            rd_en = 1;

            @(posedge clk);
            #1;

            if (data_out === expected)
                $display("PASS: Expected=%h Actual=%h",
                         expected, data_out);
            else begin
                $display("FAIL: Expected=%h Actual=%h",
                         expected, data_out);
                errors = errors + 1;
            end

            @(negedge clk);
            rd_en = 0;
        end
    endtask

    initial begin

        clk = 0;
        rst = 1;
        wr_en = 0;
        rd_en = 0;
        data_in = 0;

        $dumpfile("simulation/fifo.vcd");
        $dumpvars(0, fifo_tb);

        // Reset
        repeat(2) @(posedge clk);
        #1 rst = 0;

        // Test empty status
        if (empty)
            $display("PASS: FIFO initially empty");
        else begin
            $display("FAIL: FIFO should be empty");
            errors = errors + 1;
        end

        // Write four values
        write_data(8'h10);
        write_data(8'h20);
        write_data(8'h30);
        write_data(8'h40);

        // Check full status
        if (full)
            $display("PASS: FIFO full status");
        else begin
            $display("FAIL: FIFO should be full");
            errors = errors + 1;
        end

        // Attempt writing while full
        write_data(8'h50);

        // Read values in FIFO order
        read_data(8'h10);
        read_data(8'h20);
        read_data(8'h30);
        read_data(8'h40);

        // Check empty status again
        if (empty)
            $display("PASS: FIFO empty after reading");
        else begin
            $display("FAIL: FIFO should be empty");
            errors = errors + 1;
        end

        // Final report
        if (errors == 0)
            $display("ALL TESTS PASSED");
        else
            $display("TESTS FAILED: %0d errors", errors);

        $finish;
    end

endmodule
