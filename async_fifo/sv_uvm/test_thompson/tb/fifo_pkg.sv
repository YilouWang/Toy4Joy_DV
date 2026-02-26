// Toy4Joy_DV — Educational verification example
// Source: "Getting Started with UVM" by Michael Thompson / Verilab
// Author: Yilou Wang
// License: MIT

package fifo_pkg;
   import uvm_pkg::*;
   `include "uvm_macros.svh"

   // FIFO parameters (match DUT defaults)
   parameter FIFO_DATA_SIZE = 8;
   parameter FIFO_ADDR_SIZE = 4;

   `include "fifo_packet.svh"
   `include "fifo_driver.svh"
   `include "fifo_monitor.svh"
   `include "fifo_sequencer.svh"
   `include "fifo_agent.svh"
   `include "fifo_scoreboard.svh"
   `include "fifo_env.svh"
   `include "fifo_sequence_lib.svh"
   `include "fifo_test_lib.svh"

endpackage: fifo_pkg
