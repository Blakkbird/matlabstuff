% IVT algorithm to find subintervals [a, b] where f(x) = 0 has a root
clear; clc;

f = @(x) x^2 -1;

N = 10;     % Search from -N to N
h = 0.05;    % Step size

fprintf("Intervals containing roots:\n");

% IVT Scan
for i = -N : h : (N - h) % note N - h
    if f(i) * f(i + h) < 0
        a = i;
        b = i + h;
        fprintf('[%.3f , %.3f]\n', a, b);
    end
end
