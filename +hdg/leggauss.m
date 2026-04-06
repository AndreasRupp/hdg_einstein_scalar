function [x, w] = leggauss(n)
%LEGGAUSS Gauss-Legendre quadrature nodes and weights on [-1,1].

if n <= 0
    error('n must be positive.');
end

if n == 1
    x = 0;
    w = 2;
    return;
end

beta = 0.5 ./ sqrt(1 - (2*(1:n-1)).^(-2));
T = diag(beta, 1) + diag(beta, -1);

[V, D] = eig(T);
x = diag(D);
[x, idx] = sort(x);
w = 2 * (V(1, idx)'.^2);

x = x(:);
w = w(:);
end
