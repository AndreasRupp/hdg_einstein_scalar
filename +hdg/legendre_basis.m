function V = legendre_basis(k, x)
%LEGENDRE_BASIS Evaluate P_0,...,P_k at points x.

x = x(:);
nq = numel(x);

V = zeros(nq, k + 1);
V(:, 1) = 1.0;

if k >= 1
    V(:, 2) = x;
    for n = 1:(k-1)
        V(:, n+2) = ((2*n + 1) .* x .* V(:, n+1) - n .* V(:, n)) ./ (n + 1);
    end
end
end
