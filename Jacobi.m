function [u,iter] = Jacobi(A,b,u0,Nmax,epsilon)

n=length(b);
u=zeros(n,1);
for iter=1:Nmax
    for i=1:n
        suma=0;
        for j=1:n
            suma=suma+A(i,j)*u0(j);
        end
        u(i)=u0(i)+(b(i)-suma)./A(i,i);
    end
    error=norm(u-u0);
    if(error<epsilon)
        return
    end
    u0=u;
end
warning('Nmax alcanzado');