clc; clear;
A = zeros(5, 6);
B = zeros(3, 6);
v = [9:-1:1];
for i=1:5
    A(i, :) = [0:5]+i;
end
for i=1:3
    B(i, :) = [2:2:12] + (i-1)*4;
end

A([1 3 4 5], end-3:end) = [B(1:2, 1:4) ; v(5:8); B(3, 3:6)];
disp(A)