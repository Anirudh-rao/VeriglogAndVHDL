`default_nettype none
module top_module(
    input a,
    input b,
    input c,
    input d,
    output out,
    output out_n   ); 
    //Declaring three wires
    wire and_1;
    wire and_2;
    wire or_1;
    
    //Assigning And gates wire output
    assign and_1 = a & b;
    assign and_2 = c & d;
    
    //Assigning OR gate Output
    assign or_1 = and_1 | and_2;
    
    //final Output
    assign out = or_1;
    assign out_n = ~or_1;
    

endmodule
