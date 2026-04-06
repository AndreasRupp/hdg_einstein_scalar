function err = compute_nested_errors(coarseSolver, Uc, refSolver, Uref, Ub)
%COMPUTE_NESTED_ERRORS
% L2 errors using the fine reference mesh as the integration mesh.
%
% Requirement: refSolver.N must be an integer multiple of coarseSolver.N.

if mod(refSolver.N, coarseSolver.N) ~= 0
    error('Reference mesh must be an integer refinement of the coarse mesh.');
end

refineRatio = refSolver.N / coarseSolver.N;
xTargets = hdg.generate_nested_target_nodes(refineRatio, refSolver.xq);
targetMats = hdg.precompute_target_mats(coarseSolver, xTargets);

coarseEval = hdg.reconstruct_targets(coarseSolver, Uc, Ub, targetMats);
refState = hdg.reconstruct_state(refSolver, Uref, Ub);

nq = refSolver.nq;
Nc = coarseSolver.N;
m = refineRatio;

uRef = zeros(Nc, m, nq);
gRef = zeros(Nc, m, nq);
tuRef = zeros(Nc, m, nq);
tgRef = zeros(Nc, m, nq);

uCoarse = zeros(Nc, m, nq);
gCoarse = zeros(Nc, m, nq);
tuCoarse = zeros(Nc, m, nq);
tgCoarse = zeros(Nc, m, nq);

for ic = 1:Nc
    idxFine = (ic - 1) * m + (1:m);

    uRef(ic, :, :) = refState.uQ(idxFine, :);
    gRef(ic, :, :) = refState.gQ(idxFine, :);
    tuRef(ic, :, :) = refState.utQ(idxFine, :);
    tgRef(ic, :, :) = refState.tgQ(idxFine, :);

    rowU  = coarseEval.u(ic, :);
    rowG  = coarseEval.g(ic, :);
    rowTu = coarseEval.tu(ic, :);
    rowTg = coarseEval.tg(ic, :);

    for s = 1:m
        cols = (s - 1) * nq + (1:nq);
        uCoarse(ic, s, :) = rowU(cols);
        gCoarse(ic, s, :) = rowG(cols);
        tuCoarse(ic, s, :) = rowTu(cols);
        tgCoarse(ic, s, :) = rowTg(cols);
    end
end

w3 = reshape(refSolver.wq, 1, 1, []);

tmp = bsxfun(@times, (uCoarse - uRef).^2, w3);
err.u = sqrt(refSolver.J * sum(tmp(:)));

tmp = bsxfun(@times, (gCoarse - gRef).^2, w3);
err.g = sqrt(refSolver.J * sum(tmp(:)));

tmp = bsxfun(@times, (tuCoarse - tuRef).^2, w3);
err.tu = sqrt(refSolver.J * sum(tmp(:)));

tmp = bsxfun(@times, (tgCoarse - tgRef).^2, w3);
err.tg = sqrt(refSolver.J * sum(tmp(:)));

err.refineRatio = refineRatio;
end
