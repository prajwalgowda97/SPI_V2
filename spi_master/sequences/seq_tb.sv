class seq_tb extends uvm_sequence#(seq_item_tb);
  //factory registration 
 `uvm_object_utils(seq_tb)
 //seq_item handle
  seq_item_tb seq_item_inst;

 //variable declartions for scenarios
  int scenario;
  bit rst_seq;
  bit tx_ready_seq;
  bit [7:0]data_in_seq;
  bit miso_seq;
  bit rx_e_seq;
             
//constructor
  function new(string name = "base_seq");
    super.new(name);
    seq_item_inst = seq_item_tb::type_id::create("seq_item_inst");
  endfunction
//task body   
  virtual task body();
    `uvm_info(get_name(),$sformatf("step 2 : inside sequence"),UVM_MEDIUM)

//scenario 1  -reset is zero	
	if(scenario == 1) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 1 "),UVM_MEDIUM)
	  repeat(5) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
                });  
	  end
	end 
	 
// scenario 2 resetis high and  all inputs are zero
    if(scenario == 2) 
    begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 2 "),UVM_MEDIUM)
	  repeat(10)
      begin
        `uvm_do_with(seq_item_inst,
		             {seq_item_inst.rst == rst_seq;
                      seq_item_inst.rx_e == rx_e_seq;
                      seq_item_inst.miso == miso_seq;
                      seq_item_inst.data_in == data_in_seq;
                      seq_item_inst.tx_ready == tx_ready_seq;
                     });
      end
	end

//scenario 3  -reset is high
    if(scenario == 3) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 3 "),UVM_MEDIUM)
	  repeat(10) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
                });  
	  end
	end 
	 
//scenario 4  -datain
    if(scenario == 4) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 4 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
         seq_item_inst.data_in == data_in_seq;
                });  
	  end
	end 
//scenario 5  loading data_in
    if(scenario == 5) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 5 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
         seq_item_inst.tx_ready == tx_ready_seq;
         seq_item_inst.data_in == data_in_seq;

                });        
	  end
    end
//scenario 6  alternating the data
    if(scenario == 6) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 6 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
         seq_item_inst.tx_ready == tx_ready_seq;
                });  
	  end
    end

//scenario 7  -randomization
    if(scenario == 7) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 7 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do(seq_item_inst);  
	  end
    end
    
//scenario 8 - random reset to data_in
    if(scenario == 8) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 8 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.data_in == data_in_seq;
         seq_item_inst.tx_ready == tx_ready_seq;
                });  
	  end
    end
//scenario 9 -random tx_ready
     if(scenario == 9) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 9 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
         seq_item_inst.rx_e == rx_e_seq;
                });  
	  end
    end
//scenario 10 transmission of data_in load
     if(scenario == 10) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 10 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
         seq_item_inst.data_in == data_in_seq;
         seq_item_inst.tx_ready == tx_ready_seq;
         seq_item_inst.rx_e == rx_e_seq;
                });  
	  end
    end

//scenario 11 transmission of alternate  to data_in 
     if(scenario == 11) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 11 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
         seq_item_inst.tx_ready == tx_ready_seq;
         seq_item_inst.rx_e == rx_e_seq;
                });  
	  end
    end
    
//scenario 12 reception of data for random tx_ready signal    
if(scenario == 12) 
    begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 12 "),UVM_MEDIUM)
	  repeat(10)
      begin
        `uvm_do_with(seq_item_inst,
		             {seq_item_inst.rst == rst_seq;
                      seq_item_inst.rx_e == rx_e_seq;
                      });
      end
	end

//scenario 13 reception of data_in load
     if(scenario == 13) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 13 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
         seq_item_inst.data_in == data_in_seq;
         seq_item_inst.tx_ready == tx_ready_seq;
         seq_item_inst.rx_e == rx_e_seq;
                });  
	  end
    end

//scenario 14 reception of alternate  to data_in 
     if(scenario == 14) begin
      `uvm_info(get_name(),$sformatf("\n step 2 : inside sequence scenario 14 "),UVM_MEDIUM)
	  repeat(20) begin
        `uvm_do_with(seq_item_inst,
        {seq_item_inst.rst == rst_seq;
         seq_item_inst.tx_ready == tx_ready_seq;
         seq_item_inst.rx_e == rx_e_seq;
                });  
	  end
    end
 	
    `uvm_info(get_name(),$sformatf("step 5 : inside sequence done"),UVM_MEDIUM)

  endtask
   
endclass
