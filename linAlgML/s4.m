clc; clear;
% q1
T = @(x) [x(1)+2*x(2), 2*x(1) - x(2), 3*x(1) - x(2)]';
B1 = eye(2);
A = zeros(3,2);
for i= 1:2
    A(:, i) = T(B1(:,i));
end
A*[2;-1]
T([2; -1])

%% q3
clc; clear;

u = [1 2 -1]';
v = [2 -1 0]';
w = [1 1 3]';

A = [u v w];

for i=1:3
    for j=i+1:3     % angle(i,j) == angle(j,i) since ip is symmetric
        v1 = A(:, i);
        v2 = A(:, j);
        n1 = (v1' * v1)^.5;
        n2 = (v2' * v2)^.5;
        ip = v1' * v2;
        theta = acosd(ip/(n1*n2));
        fprintf('angle(%d,%d) = %.2f deg\n', i, j, theta)
    end
end