`define  CLK_PRD           2.857  // 350 MHz , input clock frequency

module verif_top;

        // UVM package
        import uvm_pkg::*;
        
		// TB package
        import pkg::*;

        // random clock generation
        logic clk, mclk;                                    // clock declaration
        int timeperiod = $urandom_range(10,50);       //random timeperiod calculation
        int dutycycle  = $urandom_range (40,60);      //random dutycycle calculation
        int on_time    = (timeperiod*dutycycle)/100;  //ton calculation
        int off_time   = timeperiod - on_time;        //toff calculation

        initial
          begin
            clk = 0;
             forever
               begin
                #off_time clk = 1;  
                #on_time clk  = 0;
               end
              end
  
        initial
          begin
           mclk = 0;
            forever
              begin
               #(off_time*2) mclk = 1;  
               #(on_time*2)  mclk  = 0;
               end
             end

  

          // creatinng instance of interface, inorder to connect DUT and testcase
          interface_tb interface_inst(clk,mclk);
       

        // UVM_test ---------------------------------------------------------------------------------------
        initial begin
                uvm_config_db#(virtual interface_tb)::set(uvm_root::get(),"*","INTERFACE_INST_DB", interface_inst);
                
				//run_test();// start point - UVM   this is a task, coded inside UVM library
				 run_test("base_test");
        end

        // wave_dump ----------------------------------------------------------------------------------------
        initial begin 
                      $shm_open("wave.shm");
                      $shm_probe("ACTMF");
                       end

        

        //  RTL instance ---------------------------------------------------------------------------------------
        spi_master  DUT (
		                    // inputs
                            .clk		(interface_inst.clk),
							.rst		(interface_inst.rst),
							.data_in    (interface_inst.data_in),
                            .miso       (interface_inst.miso),
                            .tx_ready   (interface_inst.tx_ready),
                            .rx_e   	(interface_inst.rx_e),
                         
                           
  							// outputs
                            .ss  	    (interface_inst.ss),
                            .sclk    	(interface_inst.sclk),
							.data_out  	(interface_inst.data_out),
                            .mosi       (interface_inst.mosi),
                            .rx_done    (interface_inst.rx_done),
                            .tx_done  	(interface_inst.tx_done)
                     		        );  
        
endmodule

