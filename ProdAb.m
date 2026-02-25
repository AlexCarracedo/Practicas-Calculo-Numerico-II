function [u] = ProdAb(A,b,n)
u = zeros(n,1); %Fija el tamaño e indica que es vertical
for i=1:n
    suma = 0;
    for j=1:n
        suma=suma+A(i,j)*b(j);
    end
    u(i) = suma;
end