function [u] = Bajada(A,b)
%[m,n] = size(A);
n = length(b);
u=zeros(n,1);
for i=1:n
    suma=0;
    for j=1:i-1
        suma=suma+A(i,j)*u(j);
    end
    u(i)=(b(i)-suma)./A(i,i);
end