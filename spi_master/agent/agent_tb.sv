class agent_tb extends uvm_agent;
   `uvm_component_utils(agent_tb) // factory registration
 
   sequencer_tb sequencer_inst;//sequencer handle
   driver_tb    driver_inst;   //driver handle
   monitor_tb   monitor_inst;  //monitor handle

   //constructor
   function new (string name, uvm_component parent);
     super.new(name, parent);
   endfunction

   //build phase
   function void build_phase(uvm_phase phase);
     super.build_phase(phase);
     sequencer_inst = sequencer_tb::type_id::create("sequencer_inst", this);
     driver_inst    = driver_tb::type_id::create("driver_inst", this);
     monitor_inst   = monitor_tb::type_id::create("monitor_inst", this);
   endfunction
   
   //connect phase
   function void connect_phase(uvm_phase phase);
     driver_inst.seq_item_port.connect(sequencer_inst.seq_item_export);
   endfunction
 
endclass

