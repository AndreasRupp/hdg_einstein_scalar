function [dU, state] = rhs(t, U, solver, UbFun)
%RHS Semidiscrete ODE right-hand side for the HDG method.

if isa(UbFun, 'function_handle')
    Ub = UbFun(t);
else
    Ub = UbFun;
end

state = hdg.reconstruct_state(solver, U, Ub);

fQ = 0.5 * state.tgQ .* state.uQ;
C = (fQ .* solver.wqRow) * solver.Dq;

sQ = 0.5 * state.tgrQ .* state.utQ;
S = solver.J * ((sQ .* solver.wqRow) * solver.Vq);

B = state.FR * solver.vR.' - state.FL * solver.vL.';

dU = bsxfun(@rdivide, B - C - S, solver.massRow);
end
