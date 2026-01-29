package pkg;

  import uvm_pkg::*;        
  `include "uvm_macros.svh"
         
  // agent
  `include"../agent/seq_item_tb.sv"
  `include"../agent/sequencer_tb.sv"
  `include"../agent/driver_tb.sv"
  `include"../agent/monitor_tb.sv"
  `include"../agent/agent_tb.sv"
  
  // Environment files: scoreboard, coverage, env
  `include "../env/scoreboard_tb.sv"
  `include "../env/coverage_tb.sv"
  `include "../env/env_tb.sv"
  
  // Sequence files
  `include "../sequences/seq_tb.sv"
  
  // Tests
  `include "../tests/base_test.sv"
  `include "../tests/data_in_test.sv"
  `include "../tests/random_test.sv"
  `include "../tests/reception_test.sv"
  `include "../tests/reset_test.sv"
  `include "../tests/transmission_test.sv"

endpackage
