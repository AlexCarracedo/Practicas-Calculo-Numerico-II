f=@(x) sin(x);
a = 0;
b = pi;

for n=10:10:50
    disp('Valores para fórmula rectángulos a izquierda');
    [suma1]=Frectangulosinf(f,a,b,n);
    disp(['n=',num2str(n),' el valor es ',num2str(suma1)]);
    disp('Valores para fórmula rectángulos a derecha');
    [suma2]=Frectangulossup(f,a,b,n);
    disp(['n=',num2str(n),' el valor es ',num2str(suma2)]);

end