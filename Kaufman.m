syms A t                                                     % A is the polynomial and t will be used for the substitution to get the Jones polynomial

% the crossings of the trefoil
c1 = [2;5;3;6];
c2 = [4;1;5;2];
c3 = [6;3;1;4];

Pd = [c1 c2 c3];                                             %pd code for the trefoil as a matrix with each crossing as a column
[numRows, numCols] = size(Pd);

sp = [];                                                     %the matrix of the crossings after they have been smoothed vertically and horizontally. 

for i = 1:numCols
    sp1 = [A [Pd(1,i) Pd(2,i)] [Pd(3,i) Pd(4,i)]];   
    sp2 = [A^(-1) [Pd(1,i) Pd(4,i)] [Pd(2,i) Pd(3,i)]];
    sp = [sp;[sp1 sp2]];                                     %this adds each smoothed crossing to the matrix as a new row in the format (A, path 1, path 2, A^(-1), path 3, path 4)
end

% The smooth crossings
x1 = sp(1,1:5);
x2 = sp(1,6:10);
x3 = sp(2,1:5);
x4 = sp(2,6:10);
x5 = sp(3,1:5);
x6 = sp(3,6:10);

% All possible combinations of the crossings - The powers of A are multiplied and made into the first element of each y, and the paths of each crossing follow.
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
loop = 1;
counts = [];

function [l,in] = add(l, p)
a = l(1);
b = l(end);
in = 1;

if p(1) == a
    l = [p(2) , l];
elseif p(1) == b
    l = [l, p(2)];
elseif p(2) == a
    l = [p(1),l];
elseif p(2) == b
    l = [l, p(1)];
else
    in = 0;
end

end

for k = 1:size(Y,1)
    count = 0;
    y = Y(k,2:end);
    while size(y,2) ~= 0
        loop = 1;
        l =[];
        in = 0;
        while loop
            if in == 0
                l = [y(1),y(2)];
                y(1)=[];
                y(1)=[];
            end
            n = (size(y,2)/2);
            for i = 1:n
                [l,in] = add(l,[y(2*i-1),y(2*i)]);
                if in == 1
                    y(2*i-1) = [];
                    y(2*i-1) = [];
                end
                if l(1) == l(end)
                    loop = 0;
                    break
                end
                if in == 1
                    break
                end
            end
        end
        count = count + 1;
    end
    factor = count - 1;
    y = Y(k,:);
    poly = [poly, y(1)*(-A^2-A^(-2))^factor];
end

poly
