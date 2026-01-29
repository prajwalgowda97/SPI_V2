class monitor_tb extends uvm_monitor;
  `uvm_component_utils(monitor_tb)//factory registration
 
  virtual interface_tb interface_inst; // for sampling DUT data
  
  seq_item_tb seq_item_con1; // transaction to scoreboard and coverage

  
  uvm_analysis_port #(seq_item_tb) port_con1; // TLM ports

 //constructor
  function new (string name, uvm_component parent);
    super.new(name, parent);
  endfunction
  
 //build phase
  function void build_phase(uvm_phase phase);
    super.build_phase(phase);
    port_con1     = new("port_con1", this); 
   

 // Interface : to sample all the signal values of the DUT	
    if(!uvm_config_db#(virtual interface_tb)::get(this,"","INTERFACE_INST_DB",interface_inst))
    `uvm_fatal(get_name(),$sformatf("monitor: uvm_config_db get failed: INTERFACE_INST_DB\n")) 
  endfunction
  
 //run phase
  virtual task run_phase(uvm_phase phase);
    fork
     begin
      forever
      begin
        seq_item_con1 = seq_item_tb::type_id::create("seq_item_con1");
		
        @(posedge interface_inst.mclk); // sampling of data should always be at posedge of clock
		
        seq_item_con1.rst		   = interface_inst.rst  ;           
        seq_item_con1.miso         = interface_inst.miso ;          
  		seq_item_con1.rx_e         = interface_inst.rx_e ;
        seq_item_con1.tx_ready     = interface_inst.tx_ready ;
        seq_item_con1.data_in      = interface_inst.data_in      ;

        seq_item_con1.sclk         = interface_inst.sclk   ; 
        seq_item_con1.ss           = interface_inst.ss   ; 
        seq_item_con1.data_out     = interface_inst.data_out     ;
        seq_item_con1.rx_done      = interface_inst.rx_done      ;
        seq_item_con1.tx_done      = interface_inst.tx_done      ;
        seq_item_con1.mosi         = interface_inst.mosi         ;

        port_con1.write(seq_item_con1);
       // seq_item_con1.print();
      end
    end
    join
  endtask
 
endclass
