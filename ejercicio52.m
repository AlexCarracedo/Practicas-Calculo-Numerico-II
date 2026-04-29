function ejercicio52

%% datos
p = @(x) -2./x;
q = @(x) 2./(x.^2);
r = @(x) zeros(size(x));
x1 = 0.5;
xN = 1;
N = 100;
x = linspace(x1,xN,N);
h = (xN-x1)/(N-1);
xx = x';
beta = 0;
close all
i = 0;
zz = linspace(-2,2,20);
for alpha = linspace(-2,2,20)
    i = i+1;
    [A,b] = PbContornoN(p,q,r,x1,xN,N, alpha, beta);
    y = A\b;
    yy(i) = y(N);

    %% gráfica
    figure(1)
    subplot(1,2,1)
    hold on
    plot(xx,y,'m--')
    hold off
   
shg
end

subplot(1,2,2)
plot(zz,yy)