module comparator(
input [3:0] a,
input [3:0] b,
output reg A_equal_B,
output reg A_lessthan_B,
output reg A_greaterthan_B
);

always@ (*)  begin 
 A_equal_B = 0;
 A_lessthan_B = 0;
 A_greaterthan_B = 0;

if(a[3] > b[3]) 
  A_greaterthan_B = 1;      
    else if(a[3] < b[3])
        A_lessthan_B = 1;

        else begin 
           if(a[2] > b[2])
            A_greaterthan_B = 1;
              else if(a[2] < b[2])
                A_lessthan_B = 1;

               else begin
                 if(a[1] > b[1])
                   A_greaterthan_B = 1;  
                    else if(a[1] < b[1])
                       A_lessthan_B = 1;

                  else begin 
                     if(a[0] > b[0])
                       A_greaterthan_B = 1;                   
                       else if(a[0] < b[0])
                         A_lessthan_B = 1;

                else 
                  A_equal_B = 1;
                      end
               end
          end     

     end

endmodule 




                    


           






