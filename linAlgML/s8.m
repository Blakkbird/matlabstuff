clc; clear;
A = [3 2 1 -1; 1 3 1 -1; 4 1 3 1; -1 1 1 3];

[Q, R] = householder_qr(A);
tol = 1e-10;
disp(Q)
disp(R)
disp(norm(Q'*Q - eye(size(Q))) < tol)    % Q is m x m, so eye(size(Q))
disp(norm(Q*R - A) < tol)
disp(norm(tril(R, -1)) < tol)            % ! R upper triangular (catches bad reflectors)


function [Q, R] = householder_qr(A)
    [m, n] = size(A);
    R = A;
    Q = eye(m);

    for i = 1:min(m-1, n)
        v = R(i:end, i);
        if norm(v) < 1e-10, continue, end   % zero column: nothing to reflect
        len = length(v);
        e = zeros(len, 1);
        e(1)=1;

        s = sign(v(1));
        if s == 0, s = 1; end       % ! sign(0)=0 would make u = v (no zeroing)
        u = v + s*norm(v)*e;        % ! + not -: no cancellation, u never 0
        u = u/norm(u); % !!
        Hm = eye(len) - (2*u*u');
        H = eye(m);
        H(i:end, i:end) = Hm;

        R = H*R;
        Q = Q*H;
    end
    R = triu(R);    % clear roundoff below diagonal
end