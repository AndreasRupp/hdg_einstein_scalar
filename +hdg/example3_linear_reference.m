function ref = example3_linear_reference(ex, t, r)


r = r(:);
if isempty(r)
    error('The evaluation grid r must be nonempty.');
end

[rSorted, perm] = sort(r);
invPerm = zeros(size(perm));
invPerm(perm) = 1:numel(perm);

shift = 0.5 * t;
W0 = @(x) x .* ex.tildeU0(x);

uSorted = ex.u0(rSorted + shift);

tuSorted = zeros(size(rSorted));
mask = rSorted > 1.0e-13;
if any(mask)
    tuSorted(mask) = (W0(rSorted(mask) + shift) - W0(shift)) ./ rSorted(mask);
end
if any(~mask)
    tuSorted(~mask) = ex.u0(shift);
end

alpha = uSorted - tuSorted;
q = zeros(size(rSorted));
q(mask) = (alpha(mask).^2) ./ rSorted(mask);
q(~mask) = 0.0;

ISorted = local_reverse_cumtrapz(rSorted, q);
gSorted = exp(-ISorted);

zSorted = cumtrapz(rSorted, gSorted);
tgSorted = zeros(size(rSorted));
if any(mask)
    tgSorted(mask) = zSorted(mask) ./ rSorted(mask);
end
if any(~mask)
    tgSorted(~mask) = gSorted(~mask);
end

u = uSorted(invPerm);
tu = tuSorted(invPerm);
g = gSorted(invPerm);
tg = tgSorted(invPerm);

ref = struct();
ref.r = r;
ref.u = u;
ref.tu = tu;
ref.g = g;
ref.tg = tg;

% Boundary Bondi-mass proxy.
[~, idxB] = min(abs(rSorted - ex.b));
if abs(rSorted(idxB) - ex.b) <= 100 * eps(max(1.0, ex.b))
    tgB = tgSorted(idxB);
else
    tgB = interp1(rSorted, tgSorted, ex.b, 'linear', 'extrap');
end
ref.massProxy = 0.5 * ex.b * (1.0 - tgB);
end

function I = local_reverse_cumtrapz(x, f)
I = zeros(size(x));
for j = numel(x)-1:-1:1
    dx = x(j+1) - x(j);
    I(j) = I(j+1) + 0.5 * dx * (f(j+1) + f(j));
end
end
