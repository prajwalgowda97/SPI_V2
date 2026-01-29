class env_tb extends uvm_env;
  `uvm_component_utils(env_tb)//factory registration

  agent_tb agent_inst;//agent handle
  scoreboard_tb sb_inst;//scoreboard handle
  coverage_tb coverage_func_inst;//coverage handle

 //constructor
  function new(string name, uvm_component parent);
    super.new(name, parent);
  endfunction
  
//build phase
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    agent_inst 			= agent_tb::type_id::create("agent_inst", this);
    sb_inst 			= scoreboard_tb::type_id::create("sb_inst", this);
    coverage_func_inst 	= coverage_tb::type_id::create("coverage_func_inst", this);
  endfunction : build_phase
  
//connect phase
  virtual function void connect_phase(uvm_phase phase);
    super.connect_phase(phase);

      agent_inst.monitor_inst.port_con1.connect(sb_inst.sb_port_con1);
  
	
    agent_inst.monitor_inst.port_con1.connect(coverage_func_inst.analysis_export); // monitor to coverage

	
  endfunction

endclass
