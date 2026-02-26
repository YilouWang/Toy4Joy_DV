// Toy4Joy_DV — Educational verification example
// Source: "Getting Started with UVM" by Michael Thompson / Verilab
// Author: Yilou Wang
// License: MIT

// Base test: creates env, prints topology, provides pass/fail reporting.
//
// Objection strategy for Verilator --timing compatibility:
//   base_test::run_phase raises a temporary objection, sets a 3000ns drain
//   time on the run-phase objection, then drops immediately.  Derived tests
//   call super.run_phase(phase) FIRST (before their own raise_objection) so
//   the drain time is registered.  After the derived test's drop_objection,
//   the drain timer fires and the run phase ends cleanly.
class base_test extends uvm_test;
   `uvm_component_utils(base_test)

   fifo_env         env;
   uvm_table_printer printer;

   function new(string name, uvm_component parent);
      super.new(name, parent);
   endfunction: new

   function void build_phase(uvm_phase phase);
      super.build_phase(phase);
      env     = fifo_env::type_id::create("env", this);
      printer = new("my_printer");
   endfunction: build_phase

   virtual function void end_of_elaboration_phase(uvm_phase phase);
      `uvm_info(get_type_name(),
         $sformatf("Printing the test topology:\n%s", this.sprint(printer)), UVM_LOW)
   endfunction: end_of_elaboration_phase

   // Raise a temporary objection with a drain time so that after all derived-test
   // objections drop, the run phase waits long enough for monitors/scoreboard to
   // process any in-flight transactions before the phase ends.
   // Derived tests MUST call super.run_phase(phase) FIRST (before their own
   // raise_objection) so the drain time is registered before the real work starts.
   virtual task run_phase(uvm_phase phase);
      uvm_objection objection = phase.get_objection();
      phase.raise_objection(this);
      objection.set_drain_time(this, 3000ns);
      phase.drop_objection(this);
   endtask: run_phase

   function void report_phase(uvm_phase phase);
      uvm_report_server svr;
      super.report_phase(phase);
      svr = uvm_report_server::get_server();
      if (svr.get_severity_count(UVM_FATAL) + svr.get_severity_count(UVM_ERROR) > 0) begin
         `uvm_info(get_type_name(), "---------------------------", UVM_NONE)
         `uvm_info(get_type_name(), "-----    TEST FAIL    -----", UVM_NONE)
         `uvm_info(get_type_name(), "---------------------------", UVM_NONE)
      end else begin
         `uvm_info(get_type_name(), "---------------------------", UVM_NONE)
         `uvm_info(get_type_name(), "-----    TEST PASS    -----", UVM_NONE)
         `uvm_info(get_type_name(), "---------------------------", UVM_NONE)
      end
   endfunction: report_phase

endclass: base_test


// Single random transaction
class random_test extends base_test;
   `uvm_component_utils(random_test)

   function new(string name, uvm_component parent);
      super.new(name, parent);
   endfunction: new

   virtual task run_phase(uvm_phase phase);
      random_sequence seq;
      super.run_phase(phase);   // register drain time in base_test
      phase.raise_objection(this);
      seq = random_sequence::type_id::create("seq");
      seq.start(env.agent.sequencer);
      #3000ns;
      phase.drop_objection(this);
   endtask: run_phase

endclass: random_test


// Many random transactions (randomized count 10-30)
class many_random_test extends base_test;
   `uvm_component_utils(many_random_test)

   function new(string name, uvm_component parent);
      super.new(name, parent);
   endfunction: new

   virtual task run_phase(uvm_phase phase);
      many_random_sequence seq;
      super.run_phase(phase);   // register drain time in base_test
      phase.raise_objection(this);
      seq = many_random_sequence::type_id::create("seq");
      assert(seq.randomize());
      seq.start(env.agent.sequencer);
      #3000ns;
      phase.drop_objection(this);
   endtask: run_phase

endclass: many_random_test


// Write all-zeros then all-ones (boundary values)
class boundary_test extends base_test;
   `uvm_component_utils(boundary_test)

   function new(string name, uvm_component parent);
      super.new(name, parent);
   endfunction: new

   virtual task run_phase(uvm_phase phase);
      write_zeros_sequence zeros_seq;
      write_ones_sequence  ones_seq;
      super.run_phase(phase);   // register drain time in base_test
      phase.raise_objection(this);
      zeros_seq = write_zeros_sequence::type_id::create("zeros_seq");
      ones_seq  = write_ones_sequence::type_id::create("ones_seq");
      zeros_seq.start(env.agent.sequencer);
      ones_seq.start(env.agent.sequencer);
      #3000ns;
      phase.drop_objection(this);
   endtask: run_phase

endclass: boundary_test


// Fill FIFO completely, then let it drain
class fill_drain_test extends base_test;
   `uvm_component_utils(fill_drain_test)

   function new(string name, uvm_component parent);
      super.new(name, parent);
   endfunction: new

   virtual task run_phase(uvm_phase phase);
      fill_fifo_sequence fill_seq;
      super.run_phase(phase);   // register drain time in base_test
      phase.raise_objection(this);
      fill_seq = fill_fifo_sequence::type_id::create("fill_seq");
      fill_seq.start(env.agent.sequencer);
      #3000ns;
      phase.drop_objection(this);
   endtask: run_phase

endclass: fill_drain_test
