# code for assertion
  ...
  class transaction;

  rand bit [7:0] data;
  rand bit [3:0] addr;
  rand bit       enable;

  // Constraints
  constraint data_c {
    data inside {[1:100]};
  }

  constraint addr_c {
    addr inside {[0:10]};
  }

  constraint enable_c {
    enable == 1;
  }

  // Coverage model
  covergroup constraint_cg;

    cp_data: coverpoint data {
      bins min_value = {1};
      bins mid_value = {[2:99]};
      bins max_value = {100};
    }

    cp_addr: coverpoint addr {
      bins valid_addr[] = {[0:10]};
    }

    cp_enable: coverpoint enable {
      bins enabled = {1};
    }

    // Cross coverage
    data_addr_cross: cross cp_data, cp_addr;

  endgroup

   function new();
    constraint_cg = new();
  endfunction

  constraint_cg constraint_cg1;

endclass


module tb;

  transaction tr;

  initial begin
    tr = new();

    repeat (100) begin
      if (tr.randomize()) begin
        tr.constraint_cg1.sample();

        $display("Data=%0d Addr=%0d Enable=%0b",
                  tr.data, tr.addr, tr.enable);
      end
    end

    $display("Coverage = %0.2f%%",
              tr.constraint_cg1.get_coverage());

    $finish;
  end

endmodule
...

