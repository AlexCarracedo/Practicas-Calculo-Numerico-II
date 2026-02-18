function [suma2] = Frectangulossup(f,a,b,n)

x = linspace(a,b,n);

%suma = 0;
%for i=1:n-1
%    suma = suma+f(x(i))*(x(i+1)-x(i));
%end

%suma1=suma;
n1 = n-1;
h = (b-a)/n1;
xx = x(2:n);
suma2=sum(h*f(xx));