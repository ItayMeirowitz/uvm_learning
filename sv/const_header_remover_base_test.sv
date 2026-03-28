`ifndef BASE_TEST_SV
`define BASE_TEST_SV

`include "uvm_macros.svh"
import uvm_pkg::*;

class base_test extends uvm_test;

    `uvm_component_utils(base_test)

    // Constructor
    function new(string name = "base_test", uvm_component parent = null);
        super.new(name, parent);
    endfunction

    // Build phase
    function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        `uvm_info("BASE_TEST", "Build phase executed", UVM_LOW)
    endfunction

    // Run phase
    task run_phase(uvm_phase phase);
        bit packed_bits[];
        byte unsigned packed_bytes[];
        int unsigned packed_ints[];
        
        // Variables to hold return value from pack function
        int m_val1;
        int m_val2;
        int m_val3;

        // Create items
        const_header_remover_item item1 = const_header_remover_item::type_id::create("item1");
        const_header_remover_item item2 = const_header_remover_item::type_id::create("item2");
        const_header_remover_item item3 = const_header_remover_item::type_id::create("item3");

        phase.raise_objection(this);


        // Initialize item1
        item1.header  = '{8'hAA, 8'hBB};
        item1.payload = '{8'h01, 8'h02, 8'h03};

        `uvm_info("TEST", "===== PRINT TEST =====", UVM_LOW)
        item1.print();

        `uvm_info("TEST", "===== SPRINT TEST =====", UVM_LOW)
        `uvm_info("SPRINT", item1.sprint(), UVM_LOW)

        //////////////////////////////////////////////////////////////////////////////
        // COPY TEST
        //////////////////////////////////////////////////////////////////////////////
        `uvm_info("TEST", "===== COPY TEST =====", UVM_LOW)

        item2.copy(item1);

        if (!item2.compare(item1))
            `uvm_error("COPY", "Copy failed!")
        else
            `uvm_info("COPY", "Copy successful", UVM_LOW)

        //////////////////////////////////////////////////////////////////////////////
        // COMPARE TEST (negative case)
        //////////////////////////////////////////////////////////////////////////////
        `uvm_info("TEST", "===== COMPARE TEST =====", UVM_LOW)

        item2.payload[0] = 8'hFF;

        if (item2.compare(item1))
            `uvm_error("COMPARE", "Compare should have failed!")
        else
            `uvm_info("COMPARE", "Compare correctly detected mismatch", UVM_LOW)

        //////////////////////////////////////////////////////////////////////////////
        // PACK / UNPACK TEST
        //////////////////////////////////////////////////////////////////////////////
        `uvm_info("TEST", "===== PACK/UNPACK TEST =====", UVM_LOW)

        item1.pack(packed_bits);
        $display(packed_bits);

        m_val1 = item3.unpack(packed_bits);
        `uvm_info(get_type_name(), $sformatf("unpacked m_val1=0x%0h", m_val1), UVM_LOW)

        if (!item3.compare(item1)) begin
            `uvm_error("PACK", "Pack/Unpack failed!")
            item1.print();
            item3.print();
        end else
            `uvm_info("PACK", "Pack/Unpack successful", UVM_LOW)

        //////////////////////////////////////////////////////////////////////////////
        // PACK_BYTES / UNPACK_BYTES
        //////////////////////////////////////////////////////////////////////////////
        `uvm_info("TEST", "===== PACK_BYTES TEST =====", UVM_LOW)

        item1.pack_bytes(packed_bytes);

        item3 = const_header_remover_item::type_id::create("item3_bytes");
        m_val2 = item3.unpack_bytes(packed_bytes);
        `uvm_info(get_type_name(), $sformatf("unpacked m_val2=0x%0h", m_val2), UVM_LOW)

        if (!item3.compare(item1)) begin
            `uvm_error("PACK_BYTES", "Pack_bytes failed!")
            item1.print();
            item3.print();
        end else
            `uvm_info("PACK_BYTES", "Pack_bytes successful", UVM_LOW)

        //////////////////////////////////////////////////////////////////////////////
        // PACK_INTS / UNPACK_INTS
        //////////////////////////////////////////////////////////////////////////////
        `uvm_info("TEST", "===== PACK_INTS TEST =====", UVM_LOW)

        item1.pack_ints(packed_ints);

        item3 = const_header_remover_item::type_id::create("item3_ints");
        m_val3 = item3.unpack_ints(packed_ints);
        
        `uvm_info(get_type_name(), $sformatf("unpacked m_val3=0x%0h", m_val3), UVM_LOW)

        if (!item3.compare(item1)) begin
            `uvm_error("PACK_INTS", "Pack_ints failed!")
            item1.print();
            item3.print();
        end else
            `uvm_info("PACK_INTS", "Pack_ints successful", UVM_LOW)

        phase.drop_objection(this);
    endtask
endclass

`endif