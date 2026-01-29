interface interface_tb (input logic clk ,mclk);

  //inputs--------------------------
   logic  		       rst		 ;
   logic   [7:0]       data_in   ;
   logic         	   miso 	 ;
   logic   	           tx_ready  ;
   logic   	           rx_e 	 ; 
  
 //outputs................................
   logic  [7:0]       data_out   ;
   logic              mosi       ;
   logic        	  rx_done    ;
   logic  	          tx_done    ;
   logic  	          ss         ;
   logic  	          sclk       ;
endinterface

