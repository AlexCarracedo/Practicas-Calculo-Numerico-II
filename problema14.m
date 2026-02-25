function problema14

for n=1:6
    [H] = Fhilbert(n);
    condH = cond(H);
    disp(['condH](',num2str(n),')=',num2str(condH)]);
end