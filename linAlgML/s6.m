clc; clear;
A = zeros(4, 3);
for i=1:4
    A(i, :) = [1 2 3] + [3 3 3]*(i-1);
end

[m, n] = size(A);
tol = 1e-10;

X = A*A' ;
[U, D] = eig(X);
[ev, ord] = sort(diag(D), 'descend');
S = zeros(m, n);
r=0;
for i=1:min(m, n)
    if abs(ev(i)) > tol
        S(i,i)=ev(i)^.5;
        r=r+1;
    else
        break
    end
end
U = U(:, ord);

V = zeros(n);
for i=1:r
    V(:, i) = A' * U(:, i) / S(i,i);
end
V(:, r+1:n) = null(A);      % N(A'A) = N(A); null(A) avoids squaring cond number

Ar = U*S*V';
disp(A)
disp(norm(A - Ar))

Ar1 = U(:, 1)*S(1,1)*V(:, 1)';      % ! rank-1 approx (was left as zeros)
Ar2 = zeros(m, n);

for i = 1:2
    Ar2 = Ar2 + U(:, i)*S(i,i)*V(:,i)';
end

disp(norm(A - Ar1))     % = sigma2 (Eckart-Young)
disp(norm(A - Ar2))     % ~0 since rank(A) = 2

% check against built-in
sv = svd(A);
disp(norm(diag(S(1:r,1:r)) - sv(1:r)) < tol)