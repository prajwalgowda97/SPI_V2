class driver_tb extends uvm_driver #(seq_item_tb);
  `uvm_component_utils(driver_tb)//factory registration

  virtual interface_tb interface_inst;//virtual interface handle
          seq_item_tb seq_item_inst;//seq item handle

//constructor
  function new (string name = "driver_tb", uvm_component parent);
    super.new(name, parent);
  endfunction
  
//build phase
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);

    
	
// Interface : to sample all the signal values of the DUT	
    if(!uvm_config_db#(virtual interface_tb)::get(this,"","INTERFACE_INST_DB",interface_inst))
    `uvm_fatal(get_name(),$sformatf("driver: uvm_config_db get failed: INTERFACE_INST_DB\n")) 	   
  endfunction

//run phase
  virtual task run_phase(uvm_phase phase);
    super.run_phase(phase);
    interface_inst.rst  = 1'b0;
      repeat(2)
      begin
      @(negedge interface_inst.mclk);
      interface_inst.rst  = 1'b1;
      end

	// taking seq_item from sequence and driving on interface -----------------
	forever
	begin
	
      seq_item_port.get_next_item(seq_item_inst);
	  
	  `uvm_info(get_name(),$sformatf("step 3 : inside driver - run phase "),UVM_MEDIUM)
      @(negedge interface_inst.mclk);
	  // sequence item to interface -> this will reach RTL
      interface_inst.miso = seq_item_inst.miso;
      interface_inst.tx_ready   = seq_item_inst.tx_ready;
      interface_inst.rst  = seq_item_inst.rst;
      interface_inst.rx_e = seq_item_inst.rx_e;
      interface_inst.data_in  = seq_item_inst.data_in;
     
      `uvm_info(get_name(),$sformatf("step 4 : inside driver - run phase - done"),UVM_MEDIUM)
      
      seq_item_port.item_done();
	
	end
	
  endtask

endclass

