syms A t

%crossings
c1 = [2;5;3;6];
c2 = [4;1;5;2];
c3 = [6;3;1;4];

Pd = [c1 c2 c3]; %pd code for the trefoil
[numRows, numCols] = size(Pd);

sp = []; %the matrix of the crossings all split up

for i = 1:numCols
    sp1 = [A [Pd(1,i) Pd(2,i)] [Pd(3,i) Pd(4,i)]];
    sp2 = [A^(-1) [Pd(1,i) Pd(4,i)] [Pd(2,i) Pd(3,i)]];
    sp = [sp;[sp1 sp2]];
end

% The smooth crossings
x1 = sp(1,1:5);
x2 = sp(1,6:10);
x3 = sp(2,1:5);
x4 = sp(2,6:10);
x5 = sp(3,1:5);
x6 = sp(3,6:10);

% Combinations
y1 = [x1(1)*x3(1)*x5(1) x1(1,2:5) x3(1,2:5) x5(1,2:5)]
y2 = [x1(1)*x3(1)*x6(1) x1(1,2:5) x3(1,2:5) x6(1,2:5)];
y3 = [x1(1)*x4(1)*x5(1) x1(1,2:5) x4(1,2:5) x5(1,2:5)];
y4 = [x1(1)*x4(1)*x6(1) x1(1,2:5) x4(1,2:5) x6(1,2:5)];
y5 = [x2(1)*x3(1)*x5(1) x2(1,2:5) x3(1,2:5) x5(1,2:5)];
y6 = [x2(1)*x3(1)*x6(1) x2(1,2:5) x3(1,2:5) x6(1,2:5)];
y7 = [x2(1)*x4(1)*x5(1) x2(1,2:5) x4(1,2:5) x5(1,2:5)];
y8 = [x2(1)*x4(1)*x6(1) x2(1,2:5) x4(1,2:5) x6(1,2:5)];

Y = [y1;y2;y3;y4;y5;y6;y7;y8];
poly = [];

for k = 1:size(Y,1)
count = 0;
y1 = Y(k,:);
for i = 2:13
    l = [];
    el = y1(i);
    if rem(i,2) == 0
        l = [y1(i) y1(i+1)];
        for j = i+2:13
            if el == y1(j)
                if rem(j,2) == 0
                    l = [y1(j+1) l];
                else
                    l = [y1(j-1) l];
                end
                if l(1) == l(end)
                    count = count + 1;
                end
            end
        end
    else
        l = [y1(i-1) y1(i)];
        for j = i+1:13
            if el == y1(j)
                if rem(j,2) == 0
                    l = [l y1(j+1)];
                else
                    l = [l y1(j-1)];
                end
                if l(1) == l(end)
                    count = count + 1;
                end
            end
        end
    end
end
factor = count/2 - 1;

poly = [poly y1(1)*(-A^2-A^(-2))^factor];

end

poly