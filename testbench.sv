
class packet;
  int address;
  int data;
  int command;
  
  
  function new (int address = 0, int data = 0, int command = 0);
   this.address = address;
   this.data = data;
   this.command = command;
  endfunction
  
  function display();
    $display("address: %d | data: %d | command: %d ", this.address, this.data, this.command);
  endfunction

function bit isvalid();
  if(this.address >= 0 && this.data >= 0)
    return 1;
  else
    return 0;
endfunction

  endclass

module tb;
  packet packet1, packet2, packet3;
  
  initial begin
    packet1 = new ();
    packet1.display();
    $display(packet1.isvalid()); 
    
    packet2 = new(32'd45,32'd23,32'd98);
    packet2.display();
    $display(packet2.isvalid());
    
    packet3 = new(-32'd45,32'd23,32'd98);
    packet3.display();
    $display(packet3.isvalid());
  end  
endmodule
