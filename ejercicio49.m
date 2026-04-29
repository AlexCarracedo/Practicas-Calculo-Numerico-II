function ejercicio49

%% datos
p=@(x) x+1;
q=@(x) -3*ones(size(x));
r=@(x) x.^2+4*x+5;
x1 = -2;
xN = -1;
N = 500;
x = linspace(x1,xN,N);
xx = x';
alpha = -1;
beta = 1;
[A,b] = PbContornoN(p,q,r,x1,xN,N, alpha, beta);
y = A\b;

%% gráfica
solex = @(x) x.^2+3*x+2;
z = linspace(x1,xN);

close all
figure(1)
hold on
plot(xx,y,'m-')
plot(z,solex(z),'b')
legend('sol aprox','sol exacta','Location','Best')
shg
hold off