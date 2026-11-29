clc; clear;
% matrix multiplication
A=[1 2 1; -1 0 1; 1 1 -1];
B=[1:4 ; 0 1 0 1 ; 0 1 0 -1];

[m,n]=size(A);
[p,q]=size(B);
if n ~= p, error('inner dimensions must agree'), end

X = A*B;
Y = zeros(m, q);
for i=1:m
    for j = 1:q
        s = 0;
        for k = 1:n
            s = s + A(i,k)*B(k, j);
        end
        Y(i,j) = s;
    end
end  
Z = zeros(m, q);
for i=1:q
    v = zeros(m,1);
    for j = 1:n
        v = v + A(:, j) * B(j, i);
    end
    Z(:, i) = v;
end  

disp(X)
disp(Y)
disp(Z)

%% span
clc; clear;
S = [ [1 2 1]', [1 1 -1]', [4 5 2]' ];
v = [1 -3 5]';

if rank(S) == rank([S v])     % S*c = v solvable  <=>  v in span
    disp('in span')
else
    disp('not in span')
end

syms k
T = [ [1 2 3]' , [1 0 -1]' ];
w = [2 1 k]';

soln = solve(det([T w]) == 0, k);
disp(soln)

%% plot span
figure
u = [1 1 1]';
v = [1 2 3]';

plotspan(u,v)

function plotspan(u, v)
    [s, t] = meshgrid(-1:0.1:1);
    x = s*u(1) + t*v(1); 
    y = s*u(2) + t*v(2);
    z = s*u(3) + t*v(3);

    surf(x, y, z, 'FaceAlpha', 0.5);
    hold on
    quiver3(0,0,0, u(1), u(2), u(3), 0, 'r', 'LineWidth', 2);
    quiver3(0,0,0, v(1), v(2), v(3), 0, 'b', 'LineWidth', 1);
    hold off
    grid on
    xlabel('x'), ylabel('y'), zlabel('z')
    legend('span', 'u', 'v')
    title('span of \{u, v\}')
end

%% plot vectors
clc; clear;
figure
u = [1 1 1]';
v = [1 0 1]';
w = [2 2 2]';

tol = 1e-10;
if abs(det([u v w])) < tol      % alternative: if rank([u v w]) < 3
    disp('not l.i.')
else
    disp('l.i.')
end

quiver3(0,0,0, u(1), u(2), u(3), 0, 'r', 'LineWidth', 2);
hold on
quiver3(0,0,0, v(1), v(2), v(3), 0, 'b', 'LineWidth', 1);
quiver3(0,0,0, w(1), w(2), w(3), 0, 'g', 'LineWidth', 1.5);
hold off
legend('u', 'v', 'w')
xlabel('x'), ylabel('y'), zlabel('z')
grid on

%% l.i. q2 and q3
clc; clear;

u = [1 2 0]';
v = [0 3 1]';
w = [-1 0 1]';

if rank([u'; v'; w']) == 3
    disp('l.i.')
else
    disp('not l.i.')
end

syms k
A = [1 1 0; 0 k 1; k 0 k];
sol = solve(det(A)==0, k);
len = length(sol);
disp('L.I. for all real nums except k = ')
for i=1:len
    disp(double(sol(i)))
end
