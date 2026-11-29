clc; clear; close all;
% sheet 7 - PCA
% recipe: centre -> covariance -> eig -> sort big-first -> project

%% Q1: covariance three ways
A = [2 1; 3 2; 4 3; 5 4; 6 5; 7 6; 8 7; 9 8];
[m, n] = size(A);
tol = 1e-10;

xbar = mean(A(:, 1));
ybar = mean(A(:, 2));
xvar = var(A(:, 1));                % var/cov divide by (m-1) (sample)
yvar = var(A(:, 2));
covar = 0;
for i = 1:m
    covar = covar + (A(i,1) - xbar)*(A(i,2) - ybar);
end
covar = covar / (m-1); % brackets!!

C1 = [xvar covar; covar yvar];      % by hand
Ac = A - [xbar ybar];               % centre (implicit expansion)
C2 = Ac'*Ac / (m-1);                % matrix form
C  = cov(A);                        % built-in
disp(C)
disp(norm(C1 - C) < tol && norm(C2 - C) < tol)

%% Q1: PCA 2D -> 1D
[W, lam, Z, explained, mu] = my_pca(A, 1);
disp(lam')          % eigenvalues = variance along each PC
disp(W)             % columns = principal directions (sign may flip, both correct)
disp(Z')            % PC1 scores
disp(explained')    % share of total variance per PC

Xr = Z*W(:, 1)' + mu;               % reconstruct from PC1 only
disp(norm(A - Xr) < tol)            % exact here: data lies on a line

figure
plot(A(:,1), A(:,2), 'bo'), hold on
plot(Xr(:,1), Xr(:,2), 'rx')
t = [-6 6];                                         % PC1 axis through the mean
plot(mu(1) + t*W(1,1), mu(2) + t*W(2,1), 'k--')
hold off, grid on, axis equal
xlabel('x_1'), ylabel('x_2')
legend('original', 'projection on PC1', 'PC1 axis')
title('Q1: data and first principal component')

figure
plot(Z, zeros(m,1), 'ro'), grid on
xlabel('PC1 score')
title('Q1: 1D representation')

%% Q1: eigen by hand (characteristic polynomial) - practice
syms lambda
v = double(solve(det(C1 - lambda*eye(n)) == 0, lambda));
v = sort(uniquetol(v), 'descend');  % syntax!  uniquetol: drop repeated roots
evecs = [];
for i = 1:length(v)
    evecs = [evecs null(C1 - v(i)*eye(n))];     % null() gives unit vectors
end
disp(v')
disp(evecs)         % same as W up to sign

%% Q2: 4D -> 3D
B = [A, (3:10)', (0:7)'];
[W2, lam2, Z2, explained2] = my_pca(B, 3);
disp(lam2')
disp(W2)
Z2(abs(Z2) < tol) = 0;              % clean float noise
disp('PC scores (first three components):')
disp(Z2)
disp(explained2')                   % 1 0 0 0: every column is x + const

figure
plot3(Z2(:,1), Z2(:,2), Z2(:,3), 'ro', 'MarkerFaceColor', 'r')
grid on
xlabel('PC1'), ylabel('PC2'), zlabel('PC3')
title('Q2: data reduced to 3D (PC scores)')

figure
bar(100*explained2)
xlabel('principal component'), ylabel('% variance explained')
title('Q2: scree plot')

%% Local functions
function [W, lam, Z, explained, mu] = my_pca(X, k)
    m = size(X, 1);
    mu = mean(X);                           % 1 x n column means
    Xc = X - mu;                            % ! centre first
    C = Xc'*Xc / (m-1);                     % covariance, n x n
    [W, L] = eig(C);                        % C symmetric -> W orthonormal
    [lam, idx] = sort(diag(L), 'descend');  % ! eig sorts small-first
    W = W(:, idx);                          % ! reorder vectors to match
    lam(lam < 1e-10) = 0;                   % cov eigenvalues are >= 0: clear noise
    Z = Xc * W(:, 1:k);                     % scores: project onto top k PCs
    explained = lam / sum(lam);
end
