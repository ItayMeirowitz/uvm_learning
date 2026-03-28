`include "uvm_macros.svh"
import uvm_pkg::*;

`include "avalon_st_if.sv"
`include "const_header_remover.sv"
`include "const_header_remover_item.sv"
`include "const_header_remover_base_test.sv"

module const_header_remover_tb;

    //////////////////////////////////////////////////////////////////////////////
    // Parameters.
    //////////////////////////////////////////////////////////////////////////////
    localparam int unsigned DATA_WIDTH_IN_BYTES = 4;

    // Time controls
    localparam int unsigned RST_TIME = 20;
    localparam int unsigned CLK_TOGGLE = 5;

    // Clock and reset.
    bit clk;
    bit rst_n;

    // Interface declaration.
    avalon_st_if#(.DATA_WIDTH_IN_BYTES(DATA_WIDTH_IN_BYTES)) in (.clk(clk));
    avalon_st_if#(.DATA_WIDTH_IN_BYTES(DATA_WIDTH_IN_BYTES)) out(.clk(clk));

    //////////////////////////////////////////////////////////////////////////////
    // DUT.
    //////////////////////////////////////////////////////////////////////////////
    const_header_remover dut(
        .in(in),
        .out(out)
    );

    //////////////////////////////////////////////////////////////////////////////
    // General processes.
    //////////////////////////////////////////////////////////////////////////////

    // Generate clock.
    initial begin
        clk = 0;
        forever #CLK_TOGGLE clk = ~clk; 
    end

    // Initialize reset signal.
    initial begin
        rst_n = 0;
        #RST_TIME;
        rst_n = 1;
    end

    // Timeout.
    initial begin
        #(10000) $finish;
    end

    // Waves dump.
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, const_header_remover_tb);
    end

    //////////////////////////////////////////////////////////////////////////////
    // TestBench Logic
    //////////////////////////////////////////////////////////////////////////////

    ////////////////////////////////////////////////////////////////////////////
    // UVM ENTRY POINT
    ////////////////////////////////////////////////////////////////////////////
    initial begin
        // item = const_header_remover_item::type_id::create("item");
        // item2 = const_header_remover_item::type_id::create("item");

        // // Randomize queue size and data
        // std::randomize(item.header) with {
        //     item.header.size() == 10;
        // };        // Randomize queue size and data
        // std::randomize(item.payload) with {
        //     item.payload.size() inside {[1:100]};
        // };

        // // Randomize queue size and data
        // std::randomize(item2.header) with {
        //     item2.header.size() == 10;
        // };        // Randomize queue size and data
        // std::randomize(item2.payload) with {
        //     item2.payload.size() inside {[1:100]};
        // };

        // $display("print:");
        // item.print();
        // item2.print();

        // $display(item.compare(item2));

        // item2.copy(item);
        // $display(item.compare(item2));

        run_test("base_test");
    end

endmodule