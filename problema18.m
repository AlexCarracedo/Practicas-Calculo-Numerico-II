function problema18

n=20;
A=rand(n);
A=tril(A);
b=rand(n,1);

[u]=Bajada(A,b);
disp('Solución:');
disp(u);

residuo = A*u-b;
disp('Residuo:');
disp(residuo);