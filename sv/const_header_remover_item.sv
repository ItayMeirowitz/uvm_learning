`ifndef CONST_HEADER_REMOVER_ITEM_SV
`define CONST_HEADER_REMOVER_ITEM_SV

`include "uvm_macros.svh"
import uvm_pkg::*;

class const_header_remover_item extends uvm_object;
    `uvm_object_utils_begin(const_header_remover_item)
        `uvm_field_queue_int(header, UVM_ALL_ON)
        `uvm_field_queue_int(payload, UVM_ALL_ON)
    `uvm_object_utils_end  

    //////////////////////////////////////////////////////////////////////////////
    // Data Members
    //////////////////////////////////////////////////////////////////////////////
    // byte queue representation for header and payload
    byte unsigned header[$];
    byte unsigned payload[$];

    //////////////////////////////////////////////////////////////////////////////
    // Constructor
    //////////////////////////////////////////////////////////////////////////////
    function new(string name = "const_header_remover_item");
        super.new(name);
    endfunction


    //--------------------------------------------------------------------------
    // do_copy — called by copy()
    //--------------------------------------------------------------------------
    function void do_copy(uvm_object rhs);
        const_header_remover_item rhs_cast;
        super.do_copy(rhs);
        if (!$cast(rhs_cast, rhs))
            `uvm_fatal(get_type_name(), "do_copy: cast failed")
        this.header  = rhs_cast.header;
        this.payload = rhs_cast.payload;
    endfunction

    //--------------------------------------------------------------------------
    // do_compare — called by compare()
    //--------------------------------------------------------------------------
    function bit do_compare(uvm_object rhs, uvm_comparer comparer);
        const_header_remover_item rhs_cast;
        do_compare = super.do_compare(rhs, comparer);
        if (!$cast(rhs_cast, rhs)) begin
            `uvm_error(get_type_name(), "do_compare: cast failed")
            return 0;
        end
        do_compare &= comparer.compare_field("header_size", header.size(), rhs_cast.header.size(), 32);
        foreach (header[i])
            do_compare &= comparer.compare_field($sformatf("header[%0d]", i), header[i], rhs_cast.header[i], 8);
        do_compare &= comparer.compare_field("payload_size", payload.size(), rhs_cast.payload.size(), 32);
        foreach (payload[i])
            do_compare &= comparer.compare_field($sformatf("payload[%0d]", i),payload[i], rhs_cast.payload[i], 8);
    endfunction

    //--------------------------------------------------------------------------
    // do_pack — called by pack(), pack_bytes(), pack_ints()
    //--------------------------------------------------------------------------
    function void do_pack(uvm_packer packer);
        super.do_pack(packer);
        packer.pack_field_int(header.size(), 32);
        foreach (header[i])
            packer.pack_field_int(header[i], 8);
        packer.pack_field_int(payload.size(), 32);
        foreach (payload[i])
            packer.pack_field_int(payload[i], 8);
    endfunction

    //--------------------------------------------------------------------------
    // do_unpack — called by unpack(), unpack_bytes(), unpack_ints()
    //--------------------------------------------------------------------------
    function void do_unpack(uvm_packer packer);
        int unsigned hdr_size, pay_size;
        super.do_unpack(packer);
        hdr_size = packer.unpack_field_int(32);
        header = {};
        repeat (hdr_size)
            header.push_back(packer.unpack_field_int(8));
        pay_size = packer.unpack_field_int(32);
        payload = {};
        repeat (pay_size)
            payload.push_back(packer.unpack_field_int(8));
    endfunction

    //--------------------------------------------------------------------------
    // do_print — called by print() and sprint()
    //--------------------------------------------------------------------------
    function void do_print(uvm_printer printer);
        super.do_print(printer);
        printer.print_field("header_size", header.size(), 32, UVM_DEC);
        foreach (header[i])
            printer.print_field($sformatf("header[%0d]", i), header[i], 8, UVM_HEX);
        printer.print_field("payload_size", payload.size(), 32, UVM_DEC);
        foreach (payload[i])
            printer.print_field($sformatf("payload[%0d]", i), payload[i], 8, UVM_HEX);
    endfunction

    //--------------------------------------------------------------------------
    // convert2string — used by sprint() for inline string formatting
    //--------------------------------------------------------------------------
    function string convert2string();
        string s;
        s = $sformatf("header(%0d): ", header.size());
        foreach (header[i])
            s = {s, $sformatf("0x%02h ", header[i])};
        s = {s, $sformatf("| payload(%0d): ", payload.size())};
        foreach (payload[i])
            s = {s, $sformatf("0x%02h ", payload[i])};
        return s;
    endfunction
endclass

`endif