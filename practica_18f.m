%% Puntos

x = [ 0, 2, 3, 5, 6, 8, 9, 11, 12, 14, 15];
y = [10, 20, 30, -10, 10, 10, 10.5, 15, 50, 60, 85];
a = min(x);
b = max(x);
xx = linspace(a, b); %Número de puntos desde min(x) hasta max(x). Por defecto son 100

n = length(x);
n1 = n-1;

%% Polinomio Lagrange global de grado n1
c = polyfit(x,y,n1);
pl = @(z) polyval(c,z);

%% Ajuste de grado 1 o recta de regresión
c2 = polyfit(x,y,1);
ajuste1 = @(z) polyval(c2,z);

%% Ajuste de grado 2
c3 = polyfit(x,y,2);
ajuste2 = @(z) polyval(c3,z);


%% Spline
sp = @(z) spline(x,y,z);

%Otra forma de crearlo:
%c1 = spline(x,y);
%sp = @(z) ppval(c1,z);

%% Gráficas
hold on;
plot(x,y,'ro');
plot(x,y,'b');
plot(xx,pl(xx),'m');
plot(xx,sp(xx),'g');
plot(xx,ajuste1(xx),'y');
plot(xx,ajuste2(xx),'k');
axis([a b -100 100]);

legend('Nube', 'Pol. Int. Local Lineal', 'Pol. Lagrange',... %Salto de línea
    'Spline', 'Ajuste lineal', 'Ajuste Cuadrático',...
    'Location', 'Best'); %Se ponen las gráficas en el orden de creación
title('Ejercicio 2');
xlabel('x');
ylabel('y');

hold off;
shg;