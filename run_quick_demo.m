function run_quick_demo()
%RUN_QUICK_DEMO Fast validation run.

rootDir = fileparts(mfilename('fullpath'));
addpath(rootDir);

fprintf('Running quick validation mode...\n');
hdg.default_plot_style();

example1_convergence(struct('mode', 'quick'));
example1_profiles(struct('mode', 'quick'));
example2_profiles(struct('mode', 'quick'));

fprintf('Quick validation mode finished.\n');
end
