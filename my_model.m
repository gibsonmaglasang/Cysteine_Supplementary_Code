# Define the custom function
function y = my_model(b, x)
  y = b(1)-b(3).*exp(-b(2).*x);
endfunction

