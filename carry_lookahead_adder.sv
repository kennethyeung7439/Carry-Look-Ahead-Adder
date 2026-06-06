`include "fulladder"
module carry_lookahead_adder#(parameter N=4)(
  input       [N-1:0] A, B,
  input               CIN,
  output logic[  N:0] result
);
  
  logic [N-1:0] l_sum;
  logic [N:0]   l_carry;
  logic [N-1:0] G, P;
  
 
  // Instantiate Full Adder for 'N' instances 
  genvar i;
  generate
    for (i = 0; i < N; i++) begin : FA_STAGE
      fulladder FA (
        .a   (A[i]),
        .b   (B[i]),
        .cin (l_carry[i]),
        .sum (l_sum[i]),
        .cout()   
      );
    end
  endgenerate
  
  // assign Carry in to first full adder carryin    
  assign l_carry[0] = CIN;      

  // generate carry : G(i)=A(i).B(i)
  // propogate carry : P(i)=A(i)+B(i)
  // Carry out: Cout(i+1)=G(i)+P(i).C(i)
  genvar j;
  generate
    for (j = 0; j < N; j++) begin
      assign G[j] = A[j] & B[j];
      assign P[j] = A[j] | B[j];
      assign l_carry[j+1] = G[j] | (P[j] & l_carry[j]);
    end
  endgenerate
   
  // final result of addition and carry 
  assign result = {l_carry[N], l_sum};  
endmodule: carry_lookahead_adder
