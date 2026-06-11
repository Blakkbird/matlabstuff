A = [1 1; 1 0; 0 1];   
[m, n] = size(A);

Q = zeros(m, n);

for j = 1:n
    v = A(:, j);    % start with column j
    
    for i = 1:j-1
        v = v - (Q(:, i)' * A(:, j)) * Q(:, i);     % subtract projection
    end
    
    Q(:, j) = v / norm(v);      % normalize
end