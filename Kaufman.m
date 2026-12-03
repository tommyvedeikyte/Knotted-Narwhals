syms A t                                                     % A is the polynomial and t will be used for the substitution to get the Jones polynomial

% the crossings of the trefoil
c1 = [2;5;3;6];
c2 = [4;1;5;2];
c3 = [6;3;1;4];

Pd = [2,3;4,1;1,4;3,2];                                             %pd code for the trefoil as a matrix with each crossing as a column
[numRows, numCols] = size(Pd);

sp = [];                                                     %the matrix of the crossings after they have been smoothed vertically and horizontally. 

for i = 1:numCols
    sp1 = [A [Pd(1,i) Pd(2,i)] [Pd(3,i) Pd(4,i)]];   
    sp2 = [A^(-1) [Pd(1,i) Pd(4,i)] [Pd(2,i) Pd(3,i)]];
    sp = [sp;[sp1,sp2]];                                     %this adds each smoothed crossing to the matrix as a new row in the format (A, path 1, path 2, A^(-1), path 3, path 4)
end


n = size(sp,1);
%This finds all the possible combinations of the crossings in the form of a
%logical array where a zero represents the A part and a 1 the A^-1 part
choices = dec2bin(0:2^n-1)' - '0';
choices = choices';
combos = [];

for i = 1:size(choices,1)
    choice = choices(i,:);
    %This takes the correct elements from sp that we will be combining for
    %each combination
    elements = [];
    for j = 1:size(choice,2)
        elements = [elements;sp(j,5*choice(j)+1:5*choice(j)+5)];
    end
    %This combines them by multiplying the variables and then concatenating
    %all the smoothed crossings
    var = elements(1,1);
    for j = 2:size(elements,1)
        var = elements(j,1)*var;
    end
    elements(:,1) = [];
    elements = reshape(elements.',1,[]);  %Makes the array of smoothed crossings one long vector
    combos = [combos;var,elements];
end


poly = [];
loop = 1;
counts = [];

%This function checks that a pair can be added to the loop (i.e. if either element
%matches the last element in the loop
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

%iterates through each combination in combos
for k = 1:size(combos,1)
    count = 0;
    y = combos(k,2:end);
    %checks to see if the combination is empty yet
    while size(y,2) ~= 0
        %Stops the loop if there is just one pair
        if size(y,2) == 2
            break
        end
        %sets up variables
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
            %Goes through the combination and checks each pair against our
            %loop
            for i = 1:n
                %If the pair is added to our loop in is updated and the
                %pair is removed from the combination list
                [l,in] = add(l,[y(2*i-1),y(2*i)]);
                if in == 1
                    y(2*i-1) = [];
                    y(2*i-1) = [];
                end
                %If the loop is finished we exit the for loop
                if l(1) == l(end)
                    loop = 0;
                    break
                end
                %If a pair is added the for loop is exited
                if in == 1
                    break
                end
            end
        end
        %Count is updated when a loop is finished
        count = count + 1;
    end
    %Once a combination is finished it is added to an array for the
    %polynomials
    factor = count - 1;
    y = combos(k,:);
    poly = [poly, y(1)*(-A^2-A^(-2))^factor];
end

poly = simplify(sum(poly),'IgnoreAnalyticConstraints', true)
