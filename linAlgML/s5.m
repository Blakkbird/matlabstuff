clc; clear;

A = [
    1 2 1;
    2 -1 1;
    -1 0 3;
];
tol = 1e-10;
[Q, R] = gs(A);
disp(Q)
disp(R)
disp(norm(Q'*Q - eye(size(A, 2))) < tol)
disp(norm(Q*R - A) < tol)

function [Q, R] = gs(A)
    [m, n] = size(A);

    for col = 1:n
        v= A(:, col);
        s = zeros(m, 1);
        for j = 1:col-1
            s = s + (v' * Q(:, j))*Q(:, j);
        end
        v = v - s;
        if norm(v) < 1e-10, error('columns are linearly dependent'), end
        v = v / norm(v);
        Q(:, col) = v;
    end

    R = triu(Q' * A);
end