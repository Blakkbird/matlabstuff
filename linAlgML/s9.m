clc; clear;
% sheet 9 - page rank and spectral clustering
% page rank
A = [
    0 0 1 0;
    1 0 1 1;
    1 1 0 1;
    0 0 0 0;
    ];
[m,n] = size(A);
A = A./sum(A,1);

%m1
v = ones(m, 1);
v = v ./ m;

for i=1:1000
    vn = A*v;
    if norm(vn - v) < 1e-12, break, end     % stop once converged
    v = vn;
end
disp(v)
[~, ord] = sort(v, 'descend');
disp(ord)

ev = null(A - eye(m));
ev = ev/sum(ev); % sum!
disp(ev)
[~, o] = sort(ev, 'descend');
disp(o)

%% spectral clustering
clc; clear;
E = [1 2; 1 3; 1 6; 1 7; 2 4; 2 5; 3 5; 4 5; 5 7;
    5 9; 6 7; 6 8; 7 8; 7 9; 7 10; 8 9; 8 10; 9 10];
n = 10;
A = zeros(n);
for i = 1 : size(E,1)
    A(E(i, 1), E(i, 2)) = 1;
    A(E(i, 2), E(i, 1)) = 1;
end

disp(A)

D = diag(sum(A, 2));

L = D-A;

[V, Lam] = eig(L);      % Lam, not D: D is the degree matrix

[~, order] = sort(diag(Lam));

v = V(:, order(2));

C1 = find(v > 0);
C2 = find(v <= 0);      % <= so a 0 entry isn't dropped
disp(C1')
disp(C2')

G = graph(A);
p = plot(G);

highlight(p, C2, 'NodeColor', 'r');
highlight(p, C1, 'NodeColor', 'b');
