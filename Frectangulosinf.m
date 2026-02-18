function [suma1] = Frectangulosinf(f,a,b,n)

x = linspace(a,b,n);

%suma = 0;
%for i=1:n-1
%    suma = suma+f(x(i))*(x(i+1)-x(i));
%end

%suma1=suma;
n1 = n-1;
h = (b-a)/n1;
xx = x(1:n1);
suma1=sum(h*f(xx));