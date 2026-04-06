function solver = make_solver(N, k, b, varargin)
%MAKE_SOLVER Precompute all element-local data for the HDG solver.

parser = inputParser;
addParameter(parser, 'nq', max(2*k + 6, 12));
addParameter(parser, 'sampleIntNq', 160);
addParameter(parser, 'projectionQuadOrder', max(80, 4*k + 8));
parse(parser, varargin{:});

nq = parser.Results.nq;
sampleIntNq = parser.Results.sampleIntNq;
projectionQuadOrder = parser.Results.projectionQuadOrder;

h = b / N;
J = 0.5 * h;
p = k + 1;

[xq, wq] = hdg.leggauss(nq);
[Vq, Dq] = hdg.legendre_basis_and_derivative(k, xq);
AU = hdg.legendre_antiderivative_matrix(k, xq);

vL = ((-1) .^ (0:k)).';
vR = ones(p, 1);

mass = J * 2 ./ (2*(0:k) + 1);
mass = mass(:).';

[ALs, ARs, ATs] = hdg.sample_integration_matrices(xq, xq, sampleIntNq);

rEdges = linspace(0, b, N + 1).';
rMid = 0.5 * (rEdges(1:end-1) + rEdges(2:end));
rQ = bsxfun(@plus, rMid, J * xq.');

projA = zeros(p, p);
for n = 0:(k-1)
    projA(n+1, n+1) = 2 / (2*n + 1);
end
projA(end, :) = vL.';
projAinv = inv(projA);

solver = struct();
solver.N = N;
solver.k = k;
solver.p = p;
solver.b = b;
solver.h = h;
solver.J = J;

solver.nq = nq;
solver.xq = xq;
solver.wq = wq;
solver.wqRow = wq(:).';

solver.Vq = Vq;
solver.Dq = Dq;
solver.AU = AU;

solver.vL = vL;
solver.vR = vR;

solver.mass = mass(:);
solver.massRow = mass(:).';

solver.ALs = ALs;
solver.ARs = ARs;
solver.ATs = ATs(:);

solver.rEdges = rEdges;
solver.rMid = rMid;
solver.rQ = rQ;

solver.sampleIntNq = sampleIntNq;
solver.projectionQuadOrder = projectionQuadOrder;
solver.projAinv = projAinv;
solver.zeroTol = 1.0e-14;
end
