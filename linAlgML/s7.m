clc; clear; close all;
A = [
    2 1;
    3 2;
    4 3;
    5 4;
    6 5;
    7 6;
    8 7;
    9 8;
    ];
m = size(A, 1);
mu = mean(A);
Xc = A - mu;
C = (Xc' * Xc)/(m-1);
disp('Covariance:'); disp(C);
[V, D] = eig(C);
[lam, idx] = sort(diag(D), 'descend');
V = V(:, idx);
disp('Eigenvalues:'); disp(lam');
disp('Eigenvectors:'); disp(V);
pc1 = V(:, 1);
Z = Xc * pc1;
disp('Projected data:'); disp(Z');
Arec = Z*pc1' + mu;

plot(A(:,1), A(:,2), 'ro')
hold on
plot(Arec(:,1), Arec(:,2), 'bx')
title('original and recons')
grid on
legend('og', 'rec')

figure
plot(Z, zeros(m,1), 'ro')
title('reduced to 1d')
grid on
legend('PC1 scores')

% reduce from 4D to 3D
B = [A, (3:10)', (0:7)'];
mn = mean(B);
Yc = B - mn;
Cv = (Yc' * Yc)/(m-1);
disp('Covariance (4D):'); disp(Cv);
[W, S] = eig(Cv);
[lm, ord] = sort(diag(S), 'descend');
W = W(:, ord);
disp('Eigenvalues (4D):'); disp(lm');
T = Yc * W(:, 1:3);
disp('Reduced to 3D:'); disp(T);
Brec = T*W(:, 1:3)' + mn;   % back to 4D
disp('Recon error:'); disp(norm(B - Brec));

figure
plot3(T(:,1), T(:,2), T(:,3), 'ro')
grid on
xlabel('PC1'); ylabel('PC2'); zlabel('PC3');
title('reduced to 3d')