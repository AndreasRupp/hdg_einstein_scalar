function out = reconstruct_targets(solver, U, Ub, mats)
%RECONSTRUCT_TARGETS Evaluate reconstructed quantities on target nodes.

if nargin < 4 || isempty(mats)
    mats = hdg.precompute_target_mats(solver, solver.xq);
end

state = hdg.reconstruct_state(solver, U, Ub);

uT = U * mats.Vt.';
wT = bsxfun(@plus, state.wTrace(1:end-1), solver.J * (U * mats.AUt.'));
rT = bsxfun(@plus, solver.rMid, solver.J * mats.xTargets.');

utT = zeros(size(wT));
mask = rT > solver.zeroTol;
utT(mask) = wT(mask) ./ rT(mask);
utT(~mask) = uT(~mask);

Iright = solver.J * (state.betaQ * mats.ARt.');
gT = bsxfun(@times, state.gTrace(2:end), exp(-Iright));

Ileft = solver.J * (state.gQ * mats.ALt.');
zT = bsxfun(@plus, state.zTrace(1:end-1), Ileft);

tgT = zeros(size(zT));
tgT(mask) = zT(mask) ./ rT(mask);
tgT(~mask) = state.gTrace(1);

out = struct();
out.r = rT;
out.u = uT;
out.w = wT;
out.tu = utT;
out.g = gT;
out.z = zT;
out.tg = tgT;
out.state = state;
end
