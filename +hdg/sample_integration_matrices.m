function [AL, AR, AT] = sample_integration_matrices(xSamples, xTargets, nquad)
%SAMPLE_INTEGRATION_MATRICES
% Build matrices that integrate the Lagrange interpolant on xSamples.

if nargin < 3 || isempty(nquad)
    nquad = 160;
end

xSamples = xSamples(:);
xTargets = xTargets(:);

ns = numel(xSamples);
nt = numel(xTargets);

baryW = hdg.barycentric_weights(xSamples);
[xi, wi] = hdg.leggauss(nquad);

AL = zeros(nt, ns);
AR = zeros(nt, ns);

for j = 1:nt
    xt = xTargets(j);

    % Left interval [-1, xt]
    a = -1.0;
    b = xt;
    xLeft = 0.5 * (b - a) * xi + 0.5 * (a + b);
    wLeft = 0.5 * (b - a) * wi;
    LLeft = hdg.barycentric_eval_basis(xSamples, baryW, xLeft);
    AL(j, :) = (wLeft.' * LLeft);

    % Right interval [xt, 1]
    a = xt;
    b = 1.0;
    xRight = 0.5 * (b - a) * xi + 0.5 * (a + b);
    wRight = 0.5 * (b - a) * wi;
    LRight = hdg.barycentric_eval_basis(xSamples, baryW, xRight);
    AR(j, :) = (wRight.' * LRight);
end

LAll = hdg.barycentric_eval_basis(xSamples, baryW, xi);
AT = (LAll.' * wi);
end
