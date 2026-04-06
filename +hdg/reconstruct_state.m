function state = reconstruct_state(solver, U, Ub)
%RECONSTRUCT_STATE Rebuild HDG traces and reconstructed variables.

N = solver.N;
J = solver.J;

uQ = U * solver.Vq.';
uL = U * solver.vL;
uR = U * solver.vR;

cellIntU = 2 * J * U(:, 1);
wTrace = zeros(N + 1, 1);
wTrace(2:end) = cumsum(cellIntU);

wQ = bsxfun(@plus, wTrace(1:end-1), J * (U * solver.AU.'));
utQ = wQ ./ solver.rQ;

betaQ = ((uQ - utQ).^2) ./ solver.rQ;
IcellBeta = J * (betaQ * solver.ATs);

gTrace = ones(N + 1, 1);
gTrace(end) = 1.0;
for i = N:-1:1
    gTrace(i) = gTrace(i+1) * exp(-IcellBeta(i));
end

Iright = J * (betaQ * solver.ARs.');
gQ = bsxfun(@times, gTrace(2:end), exp(-Iright));

IcellG = J * (gQ * solver.ATs);
zTrace = zeros(N + 1, 1);
zTrace(2:end) = cumsum(IcellG);

Ileft = J * (gQ * solver.ALs.');
zQ = bsxfun(@plus, zTrace(1:end-1), Ileft);

tgQ = zQ ./ solver.rQ;
tgrQ = (gQ - tgQ) ./ solver.rQ;

tgL = zeros(N, 1);
tgL(1) = gTrace(1);
if N > 1
    tgL(2:end) = zTrace(2:N) ./ solver.rEdges(2:N);
end
tgR = zTrace(2:end) ./ solver.rEdges(2:end);

uHatR = zeros(N, 1);
if N > 1
    uHatR(1:N-1) = uL(2:end);
end
uHatR(end) = Ub;

FL = 0.5 * tgL .* uL;
FR = 0.5 * tgR .* uHatR;

state = struct();
state.uQ = uQ;
state.uL = uL;
state.uR = uR;

state.wTrace = wTrace;
state.wQ = wQ;
state.utQ = utQ;

state.betaQ = betaQ;

state.gTrace = gTrace;
state.gQ = gQ;

state.zTrace = zTrace;
state.zQ = zQ;

state.tgQ = tgQ;
state.tgrQ = tgrQ;

state.tgL = tgL;
state.tgR = tgR;

state.uHatR = uHatR;
state.FL = FL;
state.FR = FR;
end
