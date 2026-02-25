function [u] = Subida(A,b)
%[m,n] = size(A);
n = length(b);
u=zeros(n,1);
for i=n:-1:1
    suma=0;
    for j=i+1:n
        suma=suma+A(i,j)*u(j);
    end
    u(i)=(b(i)-suma)./A(i,i);
end