function w = barycentric_weights(x)
%BARYCENTRIC_WEIGHTS Barycentric weights for interpolation nodes x.

x = x(:);
n = numel(x);
w = ones(n, 1);

for j = 1:n
    idx = [1:(j-1), (j+1):n];
    w(j) = 1.0 / prod(x(j) - x(idx));
end
end
