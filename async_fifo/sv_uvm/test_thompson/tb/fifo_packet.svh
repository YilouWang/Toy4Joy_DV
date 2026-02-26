// Toy4Joy_DV — Educational verification example
// Source: "Getting Started with UVM" by Michael Thompson / Verilab
// Author: Yilou Wang
// License: MIT

class fifo_packet extends uvm_sequence_item;
   rand bit [7:0] data;
   rand int       delay;

   constraint timing {delay inside {[0:3]};}

   `uvm_object_utils_begin(fifo_packet)
      `uvm_field_int(data,  UVM_DEFAULT)
      `uvm_field_int(delay, UVM_DEFAULT)
   `uvm_object_utils_end

   function new(string name = "fifo_packet");
      super.new(name);
   endfunction: new

   virtual task displayAll();
      `uvm_info("FP", $sformatf("data = 0x%0h  delay = %0d", data, delay), UVM_LOW)
   endtask: displayAll

endclass: fifo_packet
