module top_module ( 
    input p1a, p1b, p1c, p1d, p1e, p1f,
    output p1y,
    input p2a, p2b, p2c, p2d,
    output p2y );

    //Declaring wires : For all output
    wire p2;
    wire p2_b;
    wire p1;
    wire p1_b;
    
    //Starting from the left hand side of the chip
    //First AND Gate : p2 = p2a & p2b;
    assign p2 = p2a & p2b;
    //Second AND Gate: p2_b = p2c & p2d;
    assign p2_b = p2c & p2d;
    
    //Going to the right hand side
    //First AND Gate with 3 inputs: p1 = p1a & p1b & p1c;
    assign p1 = p1a & p1b & p1c;
    //Second AND Gate with 3 inputs : p1_b = p1f & p1e & p1d;
    assign p1_b = p1f & p1e & p1d;
    
    //Combining Inputs
    //OR Gate 1 
    assign p2y = p2 | p2_b;
	//OR Gate 2
    assign p1y = p1 | p1_b;
endmodule
