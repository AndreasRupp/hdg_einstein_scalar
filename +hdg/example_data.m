function ex = example_data(name)
%EXAMPLE_DATA Example definitions used in the paper.

switch lower(name)
    case {'example1', 'ex1'}
        ex = struct();
        ex.name = 'Example 1';
        ex.b = 10.0;
        ex.tildeU0 = @(r) 0.45 .* tanh(3.0 .* (r - 5.0));
        ex.u0 = @(r) 0.45 .* tanh(3.0 .* (r - 5.0)) + 1.35 .* r .* sech(3.0 .* (r - 5.0)).^2;
        ex.Ub = @(t) ex.u0(ex.b) + 0.*t;
        ex.profileTimes = [0.11819, 9.9044, 293.1149];
        ex.description = ['Rapid black-hole formation benchmark adapted from the ', ...
            'Chen--Shu--Yau DG paper.'];

    case {'example2', 'ex2'}
        m = 1.0 / 5.1;
        rc = 6.0;

        ex = struct();
        ex.name = 'Example 2';
        ex.b = 10.0;
        ex.tildeU0 = @(r) tanh(m .* (r - rc));
        ex.u0 = @(r) tanh(m .* (r - rc)) + m .* r .* sech(m .* (r - rc)).^2;
        ex.Ub = @(t) ex.u0(ex.b) + 0.*t;
        ex.profileTimes = [0.1, 80.005, 5000.05];
        ex.description = ['Lower-energy large-data benchmark with a slower transient ', ...
            'towards black-hole formation.'];

    case {'example3', 'ex3', 'gaussian', 'gaussianpulse'}
        % Literature-inspired smooth localized pulse on a larger Bondi domain.
        A = 8.0e-3;
        r0 = 8.0;
        sigma = 1.5;

        ex = struct();
        ex.name = 'Example 3';
        ex.b = 20.0;
        ex.A = A;
        ex.r0 = r0;
        ex.sigma = sigma;
        ex.tildeU0 = @(r) A .* r.^2 .* exp(-((r - r0) ./ sigma).^2);
        ex.u0 = @(r) A .* exp(-((r - r0) ./ sigma).^2) .* ...
            (3.0 .* r.^2 - 2.0 .* r.^3 .* (r - r0) ./ sigma.^2);
        ex.Ub = @(t) 0.0 .* t;
        ex.profileTimes = [0.0, 20.0, 60.0];
        ex.description = ['Literature-inspired smooth Gaussian pulse meant to probe ', ...
            'transport, focusing, and long-time relaxation on a larger outer domain. ', ...
            'The pulse center is chosen slightly to the right so that the late-time ', ...
            'peak remains well inside the plotting window.'];
        ex.referenceText = ['Inspired by Gaussian Bondi-coordinate pulse studies in ', ...
            'the critical-collapse literature.'];

    otherwise
        error('Unknown example name: %s', name);
end
end
