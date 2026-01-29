
class coverage_tb extends uvm_subscriber #(seq_item_tb);
    
  `uvm_component_utils(coverage_tb) //factory registration
  
  seq_item_tb pkt;
  //inputs
      bit     clk;
      bit     rst;
      bit     tx_ready;
      bit     miso;
      bit [7:0]data_in;
      bit     rx_e;
 //outputs
      bit     sclk;
      bit     mosi;
      bit     ss;
      bit [7:0]data_out;
      bit    tx_done; 
      bit    rx_done; 
  
    
  // Covergroup 
  covergroup covgroup_spi_master;
        
     RST : coverpoint rst  //1 bit
    { bins bin_value_0 = {0};
      bins bin_value_1 = {1};
    } 
       
     TX_READY : coverpoint tx_ready  //1 bit
    { bins bin_value_0 = {0};
      bins bin_value_1 = {1};
    } 

     RX_E : coverpoint rx_e  //1 bit
    { bins bin_value_0 = {0};
      bins bin_value_1 = {1};
    } 

     MISO : coverpoint miso  //1 bit
    { bins bin_value_0 = {0};
      bins bin_value_1 = {1};
    } 

     DATA_IN : coverpoint data_in  //8 bit
    { bins bin_0 = {[0:15]};
      bins bin_1 = {[16:31]};
      bins bin_2 = {[32:47]};
      bins bin_3 = {[48:63]};
      bins bin_4 = {[64:112]};
      bins bin_5 = {[113:127],[128:181]};
      bins bin_6 = {[182:220],[221:225]};
    } 

     CROSS_COVERAGE: cross MISO,DATA_IN;
  endgroup

  //constructor
  function new(string name, uvm_component parent);
    super.new(name,parent);
    covgroup_spi_master = new();
  endfunction 

    
  virtual function void write(input seq_item_tb t);
       rst = t.rst;
       tx_ready = t.tx_ready;
       rx_e = t.rx_e;
       miso = t.miso;
       data_in = t.data_in;


      covgroup_spi_master.sample(); 
      
  endfunction 
endclass

