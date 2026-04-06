function prof = evaluate_profiles(solver, U, Ub, pointsPerCell, varargin)
%EVALUATE_PROFILES Dense profile evaluation for plotting.

parser = inputParser;
addParameter(parser, 'mats', []);
parse(parser, varargin{:});
mats = parser.Results.mats;

if isempty(mats)
    xDense = linspace(-1.0, 1.0, pointsPerCell).';
    mats = hdg.precompute_target_mats(solver, xDense, ...
        'sampleIntNq', max(200, solver.sampleIntNq));
end

out = hdg.reconstruct_targets(solver, U, Ub, mats);

r = reshape(out.r.', [], 1);
tu = reshape(out.tu.', [], 1);
tg = reshape(out.tg.', [], 1);
g = reshape(out.g.', [], 1);

tol = 100 * eps(max(1.0, max(abs(r))));
keep = [true; abs(diff(r)) > tol];

prof = struct();
prof.r = r(keep);
prof.tu = tu(keep);
prof.tg = tg(keep);
prof.g = g(keep);
end
