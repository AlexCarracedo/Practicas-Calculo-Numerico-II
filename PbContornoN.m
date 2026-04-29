function [A,b] = PbContornoN(p,q,r,x1,xN,N, alpha, beta, h)

h = (xN-x1)/(N-1);

%% cargo la [A,b] estándar
[A,b] = PbContorno(p,q,r,x1,xN,N);

%% modifico las filas 1,N
A(1,1) = 1;
A(1,2) = -1;
b(1) = -h*alpha;

A(N,N) = 1;
A(N,N-1) = -1;
b(N) = h*beta;