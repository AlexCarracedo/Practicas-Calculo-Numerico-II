function [A,b] = PbContorno(p,q,r,x1,xN,N)

%% datos
x = linspace(x1,xN,N);
xx = x';
N0 = N-1;
h = (xN-x1)/N0;
h2 = h^2;
hm = h/2;
b = -h2*r(xx);

% montaje de A
v1 = 2+h2*q(xx);
v2 = -1+hm*p(xx(1:N-1));
vs = [0;v2];
v3 = -1-hm*p(xx(2:N));
vi = [v3;0];
A = spdiags([vi,v1,vs],[-1,0,1],N,N);