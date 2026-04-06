function U = project_left_radau(solver, funHandle, varargin)
%PROJECT_LEFT_RADAU Left Gauss-Radau projection used in the draft.

parser = inputParser;
addParameter(parser, 'quadOrder', solver.projectionQuadOrder);
parse(parser, varargin{:});
quadOrder = parser.Results.quadOrder;

[xg, wg] = hdg.leggauss(quadOrder);
Vg = hdg.legendre_basis(solver.k, xg);

U = zeros(solver.N, solver.p);
Ainv = solver.projAinv;

for i = 1:solver.N
    rL = solver.rEdges(i);
    rR = solver.rEdges(i+1);

    rg = 0.5 * (rR - rL) * xg + 0.5 * (rR + rL);
    fg = funHandle(rg);

    rhs = zeros(solver.p, 1);

    for n = 0:(solver.k - 1)
        rhs(n+1) = wg.' * (fg .* Vg(:, n+1));
    end

    rhs(end) = funHandle(rL);

    U(i, :) = (Ainv * rhs).';
end
end
