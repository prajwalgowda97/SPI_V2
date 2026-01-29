class base_test extends uvm_test;
 
  `uvm_component_utils(base_test)
 
  env_tb env_inst;  // uvm environment handle
  seq_tb seq_inst;  // uvm sequence handle
  
 //constructor
  function new(string name = "base_test",uvm_component parent=null);
    super.new(name,parent);
  endfunction
  
 //build phase
  virtual function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    env_inst = env_tb::type_id::create("env_inst", this);
    seq_inst = seq_tb::type_id::create("seq_inst");
  endfunction
  
 //run phase
  task run_phase(uvm_phase phase);
    phase.raise_objection(this);
	
    `uvm_info(get_name(),$sformatf("step 1 : inside test"),UVM_MEDIUM)

    repeat(20)
    begin

    // scenario 1
	seq_inst.scenario = 1;
    seq_inst.rst_seq = 0;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);

   // scenario 2 
	seq_inst.scenario = 2;
    seq_inst.rst_seq = 1;
    seq_inst.tx_ready_seq = 0;
    seq_inst.rx_e_seq = 0;
    seq_inst.miso_seq = 0;
    seq_inst.data_in_seq = 0; 
	seq_inst.start(env_inst.agent_inst.sequencer_inst); 

   // scenario 3
    seq_inst.scenario = 3;
    seq_inst.rst_seq = 1;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);
   
   //scenario 4
  	seq_inst.scenario = 4;
    seq_inst.rst_seq = 1;
    seq_inst.data_in_seq = 8'b00001001;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);
   
   //scenario 5 
  	seq_inst.scenario = 5;
    seq_inst.rst_seq = 1;
    seq_inst.tx_ready_seq = 1;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);
    
   //scenario 5 
  	seq_inst.scenario = 5;
    seq_inst.rst_seq = 1;
    seq_inst.tx_ready_seq = 0;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);

   //scenario 6 
  	seq_inst.scenario = 6;
    seq_inst.rst_seq = 1;
    seq_inst.tx_ready_seq = 1;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);
    
    //scenario 6 
  	seq_inst.scenario = 6;
    seq_inst.rst_seq = 1;
    seq_inst.tx_ready_seq = 0;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);
    
   //scenario 7
  	seq_inst.scenario = 7;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);

   //scenario 8
  	seq_inst.scenario = 8;
    seq_inst.tx_ready_seq = 1;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);
   
   //scenario 8
  	seq_inst.scenario = 8;
    seq_inst.tx_ready_seq = 0;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);

   //scenario 9
  	seq_inst.scenario = 9;
    seq_inst.rst_seq = 1;
    seq_inst.rx_e_seq = 1;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);

   //scenario 10
  	seq_inst.scenario = 10;
    seq_inst.rst_seq = 1;
    seq_inst.rx_e_seq = 1;
    seq_inst.tx_ready_seq = 1;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);
  
    //scenario 10
  	seq_inst.scenario = 10;
    seq_inst.rst_seq = 1;
    seq_inst.rx_e_seq = 1;
    seq_inst.tx_ready_seq = 0;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);

   //scenario 11
  	seq_inst.scenario = 11;
    seq_inst.rst_seq = 1;
    seq_inst.rx_e_seq = 1;
    seq_inst.tx_ready_seq = 1;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);

   //scenario 11
  	seq_inst.scenario = 11;
    seq_inst.rst_seq = 1;
    seq_inst.rx_e_seq = 1;
    seq_inst.tx_ready_seq = 0;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);

   //scenario 12
  	seq_inst.scenario = 12;
    seq_inst.rst_seq = 1;
    seq_inst.rx_e_seq = 0;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);

   //scenario 13
  	seq_inst.scenario = 13;
    seq_inst.rst_seq = 1;
    seq_inst.rx_e_seq = 0;
    seq_inst.tx_ready_seq = 1;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);

   //scenario 13
  	seq_inst.scenario = 13;
    seq_inst.rst_seq = 1;
    seq_inst.rx_e_seq = 0;
    seq_inst.tx_ready_seq = 0;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);

   //scenario 14
  	seq_inst.scenario = 14;
    seq_inst.rst_seq = 1;
    seq_inst.rx_e_seq = 0;
    seq_inst.tx_ready_seq = 1;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);
  
  //scenario 14
  	seq_inst.scenario = 14;
    seq_inst.rst_seq = 1;
    seq_inst.rx_e_seq = 0;
    seq_inst.tx_ready_seq = 0;
    seq_inst.start(env_inst.agent_inst.sequencer_inst);


   end

    `uvm_info(get_name(),$sformatf("step 6 : inside test done "),UVM_MEDIUM)

    phase.drop_objection(this); 
   // uvm_test_done.set_drain_time(this,50000);
  endtask 
 
endclass
