`include "APB_COVERAGE.sv"
class apb_sb extends uvm_scoreboard;
		`uvm_component_utils(apb_sb)

		apb_seq_item pkt1,pkt2;
		coverage covg;

		uvm_tlm_analysis_fifo #(apb_seq_item)ip_fifo;
		uvm_tlm_analysis_fifo #(apb_seq_item)op_fifo;

		function new(string name="apb_sb",uvm_component parent);
				super.new(name,parent);
				ip_fifo=new("ip_fifo",this);//creating memory for the ip_fifo
				op_fifo=new("op_fifo",this);
		endfunction

		virtual function void build_phase(uvm_phase phase);
				super.build_phase(phase);
				pkt1=apb_seq_item::type_id::create("pkt1",this);
				pkt2=apb_seq_item::type_id::create("pkt2",this);
				covg=coverage::type_id::create("covg",this);
		endfunction

		task run_phase(uvm_phase phase);
				forever
				begin
						fork
								ip_fifo.get(pkt1);
								op_fifo.get(pkt2);
						join
						if(pkt2.prdata==pkt1.prdata)
						begin
								`uvm_info("SB MATCHED",$sformatf("pkt1.prdata=%p,pkt2.prdata=%p",pkt1.prdata,pkt2.prdata),UVM_NONE);
						end
						else
						begin
								`uvm_info("SB MISMATCHED",$sformatf("pkt1.prdata=%p,pkt2.prdata=%p",pkt1.prdata,pkt2.prdata),UVM_NONE);
						end

						covg.p1=pkt1;
						covg.cvg.sample();
				end
		endtask
endclass
/*
class apb_sb extends uvm_scoreboard;
    `uvm_component_utils(apb_sb)

    apb_seq_item exp_pkt, act_pkt;
    bit [7:0] reference_model; // Mirror array to track ideal hardware states
    
    uvm_tlm_analysis_fifo #(apb_seq_item) ip_fifo;
    uvm_tlm_analysis_fifo #(apb_seq_item) op_fifo;

    function new(string name="apb_sb", uvm_component parent);
        super.new(name, parent);
        ip_fifo = new("ip_fifo", this);
        box_fifo = new("op_fifo", this);
    endfunction

    virtual task run_phase(uvm_phase phase);
        forever begin
            // Fetch inputs and outputs concurrently
            fork
                ip_fifo.get(exp_pkt);
                op_fifo.get(act_pkt);
            join
            
            if (exp_pkt.pwrite) begin
                // Update local Golden Reference memory structure on master write loops
                reference_model[exp_pkt.paddr] = exp_pkt.pwdata;
                `uvm_info("SB_WRITE", $sformatf("Ref Store [0x%0h] <= Data 0x%0h", exp_pkt.paddr, exp_pkt.pwdata), UVM_MEDIUM);
            end else begin
                // Verify slave outputs against the Golden Reference model on master read loops
                if (act_pkt.prdata === reference_model[exp_pkt.paddr]) begin
                    `uvm_info("SB_PASS", $sformatf("Match! Addr: 0x%0h | Expected: 0x%0h | Got: 0x%0h", exp_pkt.paddr, reference_model[exp_pkt.paddr], act_pkt.prdata), UVM_NONE);
                end else begin
                    `uvm_error("SB_FAIL", $sformatf("Mismatch! Addr: 0x%0h | Expected: 0x%0h | Got: 0x%0h", exp_pkt.paddr, reference_model[exp_pkt.paddr], act_pkt.prdata));
                end
            end
        end
    endtask
endclass
The Problem: The testbench relies on dynamic sequence execution loops, but the scoreboard's run_phase 
does not use UVM Objections (phase.raise_objection, phase.drop_objection), nor do the sequences handle 
them. This causes the testbench manager to assume no active components require processing time, 
ending simulation time at t=0ns.The Fix: Implement explicit objection handles inside your top-level 
sequences or test components to prevent premature shutdown.

*/


