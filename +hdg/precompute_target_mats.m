function mats = precompute_target_mats(solver, xTargets, varargin)
%PRECOMPUTE_TARGET_MATS Precompute evaluation/integration data on target nodes.

parser = inputParser;
addParameter(parser, 'sampleIntNq', solver.sampleIntNq);
parse(parser, varargin{:});
sampleIntNq = parser.Results.sampleIntNq;

xTargets = xTargets(:);

mats = struct();
mats.xTargets = xTargets;
mats.Vt = hdg.legendre_basis(solver.k, xTargets);
mats.AUt = hdg.legendre_antiderivative_matrix(solver.k, xTargets);
[mats.ALt, mats.ARt] = hdg.sample_integration_matrices(solver.xq, xTargets, sampleIntNq);
end
