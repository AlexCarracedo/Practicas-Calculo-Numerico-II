function [A,b] = PbContornoD(p,q,r,x1,xN,N, alpha, beta)

%% cargo la [A,b] estándar
[A,b] = PbContorno(p,q,r,x1,xN,N);

%% modifico las filas 1,N
A(1,1) = 1;
A(1,2) = 0;
b(1) = alpha;

A(N,N) = 1;
A(N,N-1) = 0;
b(N) = beta;