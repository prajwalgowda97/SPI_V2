class sequencer_tb extends uvm_sequencer#(seq_item_tb);
//factory registration
  `uvm_component_utils(sequencer_tb) 
  
//constructor
  function new(string name = "sequencer_tb", uvm_component parent);
    super.new(name,parent);     
  endfunction 
  
endclass
