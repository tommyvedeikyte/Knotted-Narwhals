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
poly = [];                                                   %This is to keep track of all the polynomials we calculate so we can simplify it to get the Kauffman bracket.

for k = 1:size(Y,1)
count = 0;                                                   %This is to track the number of circles we have after everything has been combined.
y1 = Y(k,:);
for i = 2:13                                                 %starts at 2 as the first element is A^(something).
    l = [];                                                  %creates a temporary list to check if a circle has been created.
    el = y1(i);                                              %selects first element of the paths
    if rem(i,2) == 0                                         %is this element in an even position - It will be the first element of the path
        l = [y1(i) y1(i+1)];                                 %the list now contains the path with the selected element
        for j = i+2:13                                       %checks if the selected element is anywhere else in the row
            if el == y1(j)
                if rem(j,2) == 0                             %if the second location of the element is even, the next element has to be placed at the front of the list l
                    l = [y1(j+1) l];
                else                                         %if the second location of the element is odd, the previous element has to be placed at the front of the list l
                    l = [y1(j-1) l];
                end
                if l(1) == l(end)                            %checks if a circle has been created
                    count = count + 1;
                end
            end
        end
    else                                                     %repeats the process for the case the first element is in an odd position with the orders reversed when necessary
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
factor = count/2 - 1;                                        %One circle is selected as the base so the power of (-A^2-A^(-1)) is one less than the number of circles

poly = [poly y1(1)*(-A^2-A^(-2))^factor];                    %Multiplies the bracket by the power of A already in the row and adds this to our polynomial list.

end

poly
