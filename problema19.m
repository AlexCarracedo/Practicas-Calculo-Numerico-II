function problema19

A=[2,-2,-1;-2,10,0;-1,0,4];
b=[10,-12,2];
n=length(b);
u0=zeros(n,1);
Nmax=100;
epsilon=1.e-12;
[u,iter] = Jacobi(A,b,u0,Nmax,epsilon);

disp('u:');
disp(u);
disp('iter:')
disp(iter);