function [u,iter] = Relajacion(A,b,u0,w,Nmax,epsilon)

n=length(b);
u=zeros(n,1);
for iter=1:Nmax
    for i=1:n
        suma1=0;
        suma2=0;
        for j=1:i-1
            suma1=suma1+A(i,j)*u(j);
        end
        for j=i:n
            suma2=suma2+A(i,j)*u0(j);
        end
        u(i)=u0(i)+w*(b(i)-suma1-suma2)./A(i,i);
    end
    error=norm(u-u0);
    if(error<epsilon)
        return
    end
    u0=u;
end
warning('Nmax alcanzado');