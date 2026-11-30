class c_70_1;
    rand integer adrch_wait_c; // rand_mode = ON 
    rand integer wrch_wait_c; // rand_mode = ON 

    constraint c_wr_wait_diff_this    // (constraint_mode = ON) (seq_item.sv:21)
    {
       (adrch_wait_c != wrch_wait_c);
    }
    constraint WITH_CONSTRAINT_this    // (constraint_mode = ON) (write_sequence.sv:492)
    {
       (adrch_wait_c == 0);
       (wrch_wait_c == 0);
    }
endclass

program p_70_1;
    c_70_1 obj;
    string randState;

    initial
        begin
            obj = new;
            randState = "x1xzx010110z1xzzx0xxx0x1xz0x110xxxxzzxxzzxzxzzzxzxxzzzzzxxxxzzzz";
            obj.set_randstate(randState);
            obj.randomize();
        end
endprogram
