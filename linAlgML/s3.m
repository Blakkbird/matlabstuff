clc; clear; close all;

%% Q1
B = [1 2 1;
     1 1 -1;
     4 5 2];

[m, n] = size(B');

if m==3 && n==3 && rank(B)==3
    disp('forms basis of R3')
else
    disp('no')
end

% or indep by all B*v==0 - v soln is all 0s


%% Q2
B = [1 2 1;
     1 1 -1;
     4 5 2];
v = [1 -3 5];

disp(B'\v')

%% Q3
clc ; clear;
A = [1 3 1 -2 -3;
     1 4 3 -1 -4;
     2 3 -4 -7 -3;
     3 8 1 -7 -8];

[R, E, r] = my_rref(A);
disp(r)
disp(E)
disp(norm(R - rref(A)))

function [R, E, r] = my_rref(A)
    row = 1;
    [m, n] = size(A);
    piv = [];
    tol = 1e-10;
    E = A;

    for col = 1:n
        if row > m
            break
        end
        p = 0;
        for i=row:m
            if abs(E(i, col)) > tol 
                p = i;
                break
            end
        end
        if p == 0
            continue
        end
        E([row p], :) = E([p row], :);
        E(row, :) = E(row, :) / E(row, col);
        for i = row + 1 : m
            E(i, :) = E(i, :) - (E(row, :)*E(i, col));
        end
        piv = [piv col];
        row = row + 1;
    end
    E(abs(E) < tol) = 0;
    r = length(piv);
    R = E;
    for i = r:-1:1
        col = piv(i);
        for j = 1:i-1
            R(j, :) = R(j, :) - (R(i, :)*R(j, col));
        end
    end
    R(abs(R) < tol) = 0;
end

%% Q4
% a + 5b - c = 0
% a + c      = 4
% 3a + 5b    = 6
clc; clear;

A = [1 5 -1;
     1 0 1;
     3 5 0];
b = [0; 4; 6];

s1 = ge(A,b);
s2 = gj(A,b);
disp(A\b)
disp(s1)
disp(s2)

function [v] = ge(A, b)
    [m, n] = size(A);
    E = [A b];

    row = 1;
    piv = [];
    tol = 1e-10;

    for col = 1:n
        if row > m
            break
        end
        [val, p] = max(abs(E(row:end, col)));
        if val < tol
            continue
        end
        p = p + row - 1;
        E([row p], :) = E([p row], :);
        for i=row+1:m
            E(i, :) = E(i, :) - ((E(i, col)/E(row, col))*E(row, :));
        end
        row = row + 1;
        piv = [piv col];
    end
    r = length(piv);
    disp('upper triangular before backsub')
    disp(E)
    if any(abs(E(r+1:end, n+1)) > tol) % !
        error('inconsistent')
    end
    v = zeros(n, 1);
    for i = r:-1:1
        col = piv(i);
        s = 0;
        for j = col+1:n
            s = s + v(j)*E(i, j);
        end
        v(col) = (E(i, n+1) - s)/E(i, col);
    end
end

function [v] = gj(A, b)
    [m, n] = size(A);
    row = 1;
    piv = [];
    E = [A b];
    tol = 1e-10;
    v = zeros(n, 1);

    for col = 1:n
        if row > m
            break
        end
        [val, p] = max(abs(E(row:end, col)));
        if val < tol
            continue
        end
        p = p + row -1;
        E([row p], :) = E([p row], :);
        E(row, :) = E(row, :)/E(row, col);
        for i = 1 : m
            if i ~= row
                E(i, :) = E(i, :) - (E(row, :)*E(i, col));
            end
        end
        row = row + 1;
        piv = [piv col];
    end
    r = length(piv);
    if any(abs(E(r+1:end, n+1)) > tol)
        error('inconsistent')
    end
    v(piv) = E(1:r, n+1); % !
end

%% Q5
A = [1 2 -2 2 -1;
     0 0 1 2 4;
     0 0 0 1 -2;
     0 0 0 0 0];

[m, n] = size(A);
[R, piv] = rref(A);
rnk = length(piv);
free = setdiff(1:n, piv);
nlty = length(free);
disp(rnk + nlty == n)

% basis of col and null space

colBasis = A(:, piv);
nullBasis = zeros(n, nlty);
for i = 1:nlty
    nullBasis(free(i), i) = 1;
    nullBasis(piv, i) = -R(1:rnk, free(i));
end
disp(colBasis)
disp(nullBasis)
disp(norm(A*nullBasis) < 1e-10)       % null basis really solves A*x = 0