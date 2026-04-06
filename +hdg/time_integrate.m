function out = time_integrate(solver, U0, T, UbFun, varargin)
%TIME_INTEGRATE Advance the HDG semidiscrete system with RK4.

parser = inputParser;
addParameter(parser, 'cfl', 0.25);
addParameter(parser, 'outputTimes', []);
addParameter(parser, 'verbose', true);
addParameter(parser, 'printEvery', 1000);
parse(parser, varargin{:});
opts = parser.Results;

if nargin < 4 || isempty(UbFun)
    UbFun = @(t) 0.0 .* t;
elseif ~isa(UbFun, 'function_handle')
    UbConst = UbFun;
    UbFun = @(t) UbConst + 0.*t;
end

outputTimes = sort(unique(opts.outputTimes(:)));
savedU = cell(numel(outputTimes), 1);

t = 0.0;
U = U0;
step = 0;

tolTime = 100 * eps(max(1.0, T));
maxSpeed = 0.5;
dtBase = opts.cfl * solver.h / ((2 * solver.k + 1) * maxSpeed);

nextOut = 1;
if ~isempty(outputTimes) && abs(outputTimes(1)) <= tolTime
    savedU{1} = U0;
    nextOut = 2;
end

timerId = tic;

while t < T - tolTime
    nextTarget = T;
    if nextOut <= numel(outputTimes)
        nextTarget = min(nextTarget, outputTimes(nextOut));
    end

    dt = min(dtBase, nextTarget - t);

    U = hdg.step_rk4(t, U, dt, solver, UbFun);
    t = t + dt;
    step = step + 1;

    if nextOut <= numel(outputTimes) && abs(t - outputTimes(nextOut)) <= tolTime
        savedU{nextOut} = U;
        nextOut = nextOut + 1;
    end

    if opts.verbose && (mod(step, opts.printEvery) == 0 || t >= T - tolTime)
        fprintf('  t = %.6f / %.6f, step = %d, dt = %.3e\n', t, T, step, dt);
    end
end

out = struct();
out.T = T;
out.UFinal = U;
out.outputTimes = outputTimes;
out.savedU = savedU;
out.tFinal = t;
out.nSteps = step;
out.dtBase = dtBase;
out.cpuTime = toc(timerId);
end
