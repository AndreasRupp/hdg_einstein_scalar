function A = legendre_antiderivative_matrix(k, x)
%LEGENDRE_ANTIDERIVATIVE_MATRIX
% A(q,n+1) = integral_{-1}^{x_q} P_n(s) ds.

x = x(:);
V = hdg.legendre_basis(k + 1, x);

A = zeros(numel(x), k + 1);
A(:, 1) = x + 1.0;

for n = 1:k
    A(:, n+1) = (V(:, n+2) - V(:, n)) ./ (2*n + 1);
end
end
