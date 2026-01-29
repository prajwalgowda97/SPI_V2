`uvm_analysis_imp_decl (_con1)


class scoreboard_tb extends uvm_scoreboard;
//factory registration
  `uvm_component_utils(scoreboard_tb)

//TLM analysis port :to receive transacton from monitor  
  static uvm_analysis_imp_con1 #(seq_item_tb,scoreboard_tb) sb_port_con1;
  
  //scoreboard outputs
    bit       sb_sclk;
    bit       sb_mosi;
    bit       sb_ss;
    bit  [7:0]sb_data_out;
    bit       sb_tx_done; 
    bit       sb_rx_done;

  //internal variables  
    bit i_clk;
    bit cpol,cpha;
    bit [2:0]tx_count;
    bit [3:0]rx_count;
    bit miso_d;
    bit mosi_q;
    bit [7:0]sr;  
    bit mclk;
    bit txr_del;
    bit tx_del;
    bit empty;
    bit load;

    parameter [1:0] mode= 2'b0;	
//constructor   
  function new (string name = "scoreboard", uvm_component parent = null);
    super.new (name, parent);
  endfunction

//build phase
  function void build_phase (uvm_phase phase);
    sb_port_con1	 = new("sb_port_con1", this);
  endfunction

//write function
virtual function void write_con1 (input seq_item_tb seq_item_inst);
      cpol=(mode==2'd2 || mode==2'd3);
      cpha=(mode==2'd1 || mode==2'd3);
      miso_d=seq_item_inst.miso;
      sb_mosi=mosi_q;
      sb_sclk=sb_ss?cpol:mclk;
      mclk=(cpha^cpol)?~i_clk:i_clk;
	  sb_ss=!empty?1'b0:1'b1;
		   
	  if( !seq_item_inst.rst)
	    i_clk <= cpol;
	  else 
		i_clk <= ~i_clk;

		   		 
      if(!seq_item_inst.rst)
	    empty <= 1'b1;
	  else
		begin
		  if(load || tx_del)
			empty<=1'b0;
		  else
			empty<=1'b1;
		end
		 		  
	 if(!seq_item_inst.rst) 
	   begin
		 sr=8'd0;
		 rx_count=4'd0;
		 load=1'b0;
	     sb_rx_done=1'b0;
	   end
	 else 
	   begin 
	     if(tx_del && empty) 
		   begin
		     sr<=seq_item_inst.data_in;
			 load<=1'b1;
		   end
		 else 
		   begin
			 if(!sb_ss) 
			   begin
			     sr<={sr[6:0],miso_d};
			   	 rx_count<=rx_count+4'd1;
				 if(rx_count==4'd7)
				   begin
				     sb_rx_done<=1'b1;
				     load<=1'b0;
				   end
				 else
			       begin
				     load<=load;
				     sb_rx_done<=1'b0;
				   end
			   end
			else 
			   begin
			     rx_count<=4'd0;
				 load<=1'b0;
				 sb_rx_done<=1'b0;
			   end
	      end
		end
		  
        if(!seq_item_inst.rst) 
		  begin
		    mosi_q<=1'b0;
			tx_count<=4'd0;
			sb_tx_done<=1'b0;
		  end
		else 
		  begin 
			if(!sb_ss) 
			  begin
			    mosi_q<=sr[7];
			   	tx_count<=tx_count+3'd1;
			    if(tx_count==3'd7)
				  sb_tx_done<=1'b1;
			    else
				  sb_tx_done<=1'b0;
			  end           
			else 
			  begin
			    mosi_q<=1'b0;
			  	tx_count<=3'd0;
			    sb_tx_done<=1'b0;
		      end
		  end
		  
		  
		if(!seq_item_inst.rst)
		  sb_data_out=8'd0;
		else
		  begin    
			if(rx_count==4'd8 && !seq_item_inst.rx_e)
			  sb_data_out=sr;
			else
			  sb_data_out=sb_data_out;
		  end
		  
	
		 if(!seq_item_inst.rst) 
		   begin
		     txr_del <= 1'b0;
		     tx_del <= 1'b0;
		   end
		 else   
		   begin
		     txr_del <= seq_item_inst.tx_ready;
			 tx_del <= seq_item_inst.tx_ready & ~txr_del;
		   end
   
        



// comparision of DUT value with scorebboard calculated data out 
	  if( sb_data_out === seq_item_inst.data_out) // scoreboard vs RTL signal
	   	    `uvm_info(get_name(),$sformatf("pass, sb_data_out=%d, rtl_data_out = %d",sb_data_out,seq_item_inst.data_out),UVM_MEDIUM)
	    else
	     	`uvm_error(get_name(),$sformatf("fail, sb_data_out=%d, rtl_data_out = %d",sb_data_out,seq_item_inst.data_out))
	
 
        	
  endfunction
  
endclass

