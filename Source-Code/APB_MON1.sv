class apb_mon1 extends uvm_monitor;
		`uvm_component_utils(apb_mon1)
		apb_seq_item pkt;
		virtual apb_if intf;
		bit[7:0] q[$];
		uvm_analysis_port #(apb_seq_item)item_collected_port;//item_collected_port is user defined handle name of uvm_analysis_port

		function new(string name="apb_mon1",uvm_component parent);
				super.new(name,parent);
				item_collected_port=new("item_collected_port",this);
		endfunction 

		virtual function void build_phase(uvm_phase phase);
				super.build_phase(phase);
				uvm_config_db#(virtual apb_if)::get(this,"","intf",intf);// get
		endfunction

		task run_phase(uvm_phase phase);
				pkt=apb_seq_item::type_id::create("pkt");
				forever
				begin

						pkt.pwdata<=intf.pwdata;
						pkt.paddr<=intf.paddr;
						pkt.pwrite<=intf.pwrite;
						@(posedge intf.pclk)
						pkt.psel<=intf.psel;
						pkt.pen<=intf.pen;

						begin
								#10
								q.push_front(pkt.pwdata);
								#20
								if(pkt.pwrite==0)
								begin
										pkt.prdata=q.pop_front();
								end
						end
						`uvm_info("MON1",$sformatf("pwdata=%p,paddr=%p,pwrite=%p",pkt.pwdata,pkt.paddr,pkt.pwrite),UVM_NONE);
						item_collected_port.write(pkt);
						//end
				end
		endtask
endclass
/*
class apb_mon1 extends uvm_monitor;
    `uvm_component_utils(apb_mon1)
    
    apb_seq_item pkt;
    virtual apb_if intf;
    uvm_analysis_port #(apb_seq_item) item_collected_port;

    function new(string name="apb_mon1", uvm_component parent);
        super.new(name, parent);
        item_collected_port = new("item_collected_port", this);
    endfunction 

    virtual function void build_phase(uvm_phase phase);
        super.build_phase(phase);
        if(!uvm_config_db#(virtual apb_if)::get(this, "", "intf", intf)) begin
            `uvm_fatal("MON1_CFG_ERR", "Interface connection handle not found!")
        end
    endfunction

    virtual task run_phase(uvm_phase phase);
        forever begin
            // Synchronize with the clock and sample signals when the transaction completes
            @(posedge intf.pclk);
            if (intf.psel && intf.pen && intf.pready) begin
                pkt = apb_seq_item::type_id::create("pkt");
                
                // Use safe blocking assignments inside software components
                pkt.paddr  = intf.paddr;
                pkt.pwrite = intf.pwrite;
                pkt.psel   = intf.psel;
                pkt.pen    = intf.pen;
                
                if (intf.pwrite) begin
                    pkt.pwdata = intf.pwdata;
                end
                
                `uvm_info("MON1_CAPTURED", $sformatf("Addr: 0x%0h | Write: %0b | Data: 0x%0h", pkt.paddr, pkt.pwrite, pkt.pwdata), UVM_HIGH);
                item_collected_port.write(pkt);
            end
        end
    endtask
endclass
Monitors are structural software objects, not hardware blocks. Using non-blocking structural 
assignments (<=) inside a verification component class is an invalid design choice.The arbitrary 
hardcoded delay statements (#10, #20) bypass clock-driven synchronization. This introduces severe
 simulation race conditions and breaks data tracking when clock frequencies shift.The local queue
 buffer manipulation code (q.push_front) forces the monitor to predict the expected read data 
 internally. This bypasses the scoreboard, which breaks proper verification separation of concerns.
 The Fix: Use standard assignments (=) inside the monitor, sample signals exclusively inside 
 clock-driven events using a clocking block, and let the scoreboard handle data tracking and 
 predictions.

*/
