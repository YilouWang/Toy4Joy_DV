// Toy4Joy_DV — Educational verification example
// Source: "Getting Started with UVM" by Michael Thompson / Verilab
// Author: Yilou Wang
// License: MIT

// Single random write transaction
class random_sequence extends uvm_sequence #(fifo_packet);
   `uvm_object_utils(random_sequence)

   function new(string name = "random_sequence");
      super.new(name);
   endfunction: new

   virtual task body();
      fifo_packet pkt;
      pkt = fifo_packet::type_id::create("pkt");
      start_item(pkt);
      assert(pkt.randomize());
      finish_item(pkt);
   endtask: body

endclass: random_sequence


// Multiple random write transactions (randomized count)
class many_random_sequence extends uvm_sequence #(fifo_packet);
   rand int loop;
   constraint limit {loop inside {[10:30]};}

   `uvm_object_utils(many_random_sequence)

   function new(string name = "many_random_sequence");
      super.new(name);
   endfunction: new

   virtual task body();
      fifo_packet pkt;
      for (int i = 0; i < loop; i++) begin
         pkt = fifo_packet::type_id::create("pkt");
         start_item(pkt);
         assert(pkt.randomize());
         finish_item(pkt);
         `uvm_info("SEQ", $sformatf("Sent item %0d/%0d  data = 0x%0h", i+1, loop, pkt.data), UVM_HIGH)
      end
   endtask: body

endclass: many_random_sequence


// Write a single 0x00 byte
class write_zeros_sequence extends uvm_sequence #(fifo_packet);
   `uvm_object_utils(write_zeros_sequence)

   function new(string name = "write_zeros_sequence");
      super.new(name);
   endfunction: new

   virtual task body();
      fifo_packet pkt;
      pkt = fifo_packet::type_id::create("pkt");
      start_item(pkt);
      assert(pkt.randomize() with {data == 8'h00;});
      finish_item(pkt);
   endtask: body

endclass: write_zeros_sequence


// Write a single 0xFF byte
class write_ones_sequence extends uvm_sequence #(fifo_packet);
   `uvm_object_utils(write_ones_sequence)

   function new(string name = "write_ones_sequence");
      super.new(name);
   endfunction: new

   virtual task body();
      fifo_packet pkt;
      pkt = fifo_packet::type_id::create("pkt");
      start_item(pkt);
      assert(pkt.randomize() with {data == 8'hFF;});
      finish_item(pkt);
   endtask: body

endclass: write_ones_sequence


// Fill the FIFO completely (FIFO depth = 2^ADDR_SIZE = 16)
class fill_fifo_sequence extends uvm_sequence #(fifo_packet);
   `uvm_object_utils(fill_fifo_sequence)

   function new(string name = "fill_fifo_sequence");
      super.new(name);
   endfunction: new

   virtual task body();
      fifo_packet pkt;
      // Write 16 items to fill the FIFO
      for (int i = 0; i < 16; i++) begin
         pkt = fifo_packet::type_id::create("pkt");
         start_item(pkt);
         assert(pkt.randomize() with {delay == 0;});
         finish_item(pkt);
      end
   endtask: body

endclass: fill_fifo_sequence
