function problema13

A = [2,-2,-1;-2,10,0;-1,0,4];
b = [6,0,2]'; % ' traspone el vector
n = length(b);

[u] = ProdAb(A,b,n);
v = A*b;
disp(u);
disp(v);