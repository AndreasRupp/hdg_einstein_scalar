function [V, dV] = legendre_basis_and_derivative(k, x)
%LEGENDRE_BASIS_AND_DERIVATIVE Evaluate Legendre basis and derivatives.

x = x(:);
V = hdg.legendre_basis(k, x);
dV = zeros(size(V));

if k == 0
    return;
end

tol = 1.0e-13;

for n = 1:k
    denom = x.^2 - 1.0;
    mask = abs(denom) > tol;

    if any(mask)
        dV(mask, n+1) = n .* (x(mask) .* V(mask, n+1) - V(mask, n)) ./ denom(mask);
    end

    if any(~mask)
        idx = find(~mask);
        for m = 1:numel(idx)
            ii = idx(m);
            if x(ii) >= 0
                dV(ii, n+1) = 0.5 * n * (n + 1);
            else
                dV(ii, n+1) = ((-1)^(n+1)) * 0.5 * n * (n + 1);
            end
        end
    end
end
end
