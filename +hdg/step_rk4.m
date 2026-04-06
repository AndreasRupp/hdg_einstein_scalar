function Unew = step_rk4(t, U, dt, solver, UbFun)
%STEP_RK4 Classical explicit fourth-order Runge-Kutta step.

k1 = hdg.rhs(t, U, solver, UbFun);
k2 = hdg.rhs(t + 0.5 * dt, U + 0.5 * dt * k1, solver, UbFun);
k3 = hdg.rhs(t + 0.5 * dt, U + 0.5 * dt * k2, solver, UbFun);
k4 = hdg.rhs(t + dt, U + dt * k3, solver, UbFun);

Unew = U + (dt / 6.0) * (k1 + 2.0 * k2 + 2.0 * k3 + k4);
end
